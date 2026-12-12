"""Statistical analysis of the Olist dataset. Run from the folder holding the CSVs."""
import numpy as np
import pandas as pd
from scipy import stats

orders = pd.read_csv(r"C:\Users\Riz\Downloads\olist_orders_dataset.csv",
                     parse_dates=["order_delivered_customer_date", "order_estimated_delivery_date"])
reviews = pd.read_csv(r"C:\Users\Riz\Downloads\olist_order_reviews_dataset.csv", parse_dates=["review_answer_timestamp"])
pay = pd.read_csv(r"C:\Users\Riz\Downloads\olist_order_payments_dataset.csv")
cust = pd.read_csv(r"C:\Users\Riz\Downloads\olist_customers_dataset.csv")

# one review per order (latest answer)
reviews = reviews.sort_values("review_answer_timestamp").drop_duplicates("order_id", keep="last")

d = orders[(orders.order_status == "delivered") & orders.order_delivered_customer_date.notna()].copy()
# compare calendar days: the estimate is stored as midnight
d["days_late"] = (d.order_delivered_customer_date.dt.normalize()
                  - d.order_estimated_delivery_date.dt.normalize()).dt.days
d["late"] = d.days_late > 0
print(f"Delivered orders: {len(d):,} | late: {d.late.sum():,} ({d.late.mean():.2%})")

def prop_diff(a, b):
    """Difference in proportions, 95% CI, two-sided z-test p-value."""
    p1, p2, n1, n2 = a.mean(), b.mean(), len(a), len(b)
    diff = p1 - p2
    se = np.sqrt(p1*(1-p1)/n1 + p2*(1-p2)/n2)
    pool = (a.sum() + b.sum()) / (n1 + n2)
    z = diff / np.sqrt(pool*(1-pool)*(1/n1 + 1/n2))
    return p1, p2, diff, (diff-1.96*se, diff+1.96*se), 2*stats.norm.sf(abs(z))

# 1. Late delivery vs review score
r = d.merge(reviews[["order_id", "review_score"]], on="order_id")
late, ontime = r[r.late].review_score, r[~r.late].review_score
u = stats.mannwhitneyu(late, ontime)
diff = late.mean() - ontime.mean()
se = np.sqrt(late.var()/len(late) + ontime.var()/len(ontime))
print("\n1. Reviews: n late/on-time", len(late), len(ontime))
print(f"mean {late.mean():.2f} vs {ontime.mean():.2f}, diff {diff:.2f} "
      f"CI [{diff-1.96*se:.2f}, {diff+1.96*se:.2f}], p={u.pvalue:.3g}, "
      f"rank-biserial={2*u.statistic/(len(late)*len(ontime))-1:.2f}")
p1, p2, dp, ci, p = prop_diff(late <= 2, ontime <= 2)
print(f"1-2 star share {p1:.1%} vs {p2:.1%}, diff {dp:.1%} CI [{ci[0]:.1%}, {ci[1]:.1%}], p={p:.3g}, ratio {p1/p2:.1f}x")

# 2. Late rate across customer states
s = d.merge(cust[["customer_id", "customer_state"]], on="customer_id")
s = s[s.groupby("customer_state").order_id.transform("size") >= 500]
tab = pd.crosstab(s.customer_state, s.late)
chi2, p, dof, _ = stats.chi2_contingency(tab)
print(f"\n2. States(n>=500)={len(tab)}: chi2={chi2:.0f}, dof={dof}, p={p:.3g}, V={np.sqrt(chi2/len(s)):.3f}")
rate = s.groupby("customer_state").late.agg(["mean", "size"]).sort_values("mean")
print(rate.head(3)); print(rate.tail(3))

# 3. Order value: credit card vs boleto, and installments
o = pay.groupby("order_id").agg(value=("payment_value", "sum"), types=("payment_type", "nunique"),
                                ptype=("payment_type", "first"), inst=("payment_installments", "max"))
o = o[o.index.isin(d.order_id) & (o.types == 1)]
cc, bo = o[o.ptype == "credit_card"], o[o.ptype == "boleto"]
u = stats.mannwhitneyu(cc.value, bo.value)
print(f"\n3. card n={len(cc)} median {cc.value.median():.2f} mean {cc.value.mean():.2f}; "
      f"boleto n={len(bo)} median {bo.value.median():.2f} mean {bo.value.mean():.2f}; p={u.pvalue:.3g}, "
      f"rank-biserial={2*u.statistic/(len(cc)*len(bo))-1:.2f}")
rho, p = stats.spearmanr(cc.inst, cc.value)
print(f"installments vs value (card): spearman rho={rho:.2f}, p={p:.3g}")
print(cc.groupby(cc.inst > 1).value.median())
