# Findings — Olist E-Commerce SQL Analysis

An analysis of ~100K orders from Olist, a Brazilian e-commerce marketplace (2016–2018),
answering twelve business questions across sales, geography, payments, delivery, and retention.

---

## Executive Summary

Olist scaled rapidly through 2017 and fulfills orders reliably (97% reach delivery), generating
**~R$13.2M** in product revenue across **96,478 delivered orders** (average order value R$137).
However, the marketplace has one critical weakness: **only 3.1% of customers ever place a second
order.** The analysis points to **delivery performance as the largest controllable driver of
customer satisfaction** — and, by extension, the most promising lever for improving retention.

---

## Key Findings

**1. A high-volume, moderate-basket marketplace.**
96,478 delivered orders produced ~R$13.2M in product revenue at an average order value of R$137 —
lots of individual purchases rather than large baskets.

**2. Revenue is highly concentrated in São Paulo — but SP has the lowest basket size.**
SP alone drives ~38% of revenue (R$5.1M) and roughly 3× the orders of any other state, yet posts
the *lowest* average order value (R$125). Smaller, more distant states such as Bahia (R$152) and
Pernambuco (R$158) spend more per order — a volume-vs-basket trade-off by geography.

**3. Demand is uniform nationally.**
The same categories — health & beauty, watches & gifts, computers & accessories — top the revenue
ranking across nearly every state, supporting a centralized merchandising strategy over regional
customization.

**4. Payments reflect Brazil's installment culture.**
Credit cards account for 74% of payments and average 3.5 installments per purchase (every other
method is single-payment). Boleto (bank slip) at 19% signals a meaningful cash-preferring segment.
Installment availability likely functions as a sales enabler.

**5. Late delivery collapses customer satisfaction.**
Average delivery takes 12.5 days, with 8.1% of orders arriving after the estimated date. On-time
orders average **4.29 / 5** on reviews, while late orders fall to **2.57** — a **1.72-point drop**
on a 5-point scale, driven purely by lateness. This is the single strongest relationship in the data.

**6. Retention is the biggest opportunity.**
Only 3.1% of customers (2,997 of 96,096) place a second order — far below the 20–40% typical of
healthy e-commerce. Olist is effectively a one-purchase marketplace.

---

## The Core Story: Delivery → Satisfaction → Retention

Three findings connect into a single narrative:

- **Q05** — the lowest-rated categories are bulky or delivery-sensitive goods: office_furniture
  (3.49), fashion_male_clothing (3.64), and fixed_telephony (3.68).
- **Q06** — distant states (longer shipping distances) behave differently from the São Paulo core.
- **Q11** — the mechanism: late delivery drops review scores from 4.29 to 2.57, a 1.72-point fall.

With a national repeat rate of just **3.1% (Q12)**, poor delivery experience is a plausible driver
of the marketplace's failure to convert first-time buyers into returning customers.

---

## Recommendation

**Prioritize delivery reliability as the primary lever for retention.** Because late deliveries are
associated with a 1.72-point review-score collapse (4.29 → 2.57), and reviews plausibly influence repurchase,
reducing the 8% late-delivery rate — especially in delivery-sensitive categories and distant states
— is the highest-leverage action available. Secondary opportunities: a targeted win-back program for
the 97% of customers who never return, and protecting installment options given their role in
enabling purchases.

---

## Data Quality Notes

Handling these correctly is part of the analysis:

- **Incomplete final month.** The last month in the dataset is partial, so monthly-trend (Q03) and
  month-over-month (Q10) figures show a sharp artificial drop at the end — not a real decline.
- **Tiny-base distortion.** Early 2017 MoM growth rates (e.g. +1,025,573%) are meaningless artifacts
  of a near-zero 2016 pilot-phase base; only mid-2017-onward growth (~15–45%/month) is interpretable.
- **Encoding fix on load.** The `order_reviews` source CSV contained non-UTF-8 Portuguese characters;
  it was loaded successfully using `LATIN1` encoding.
- **Realized revenue only.** Revenue queries filter to `order_status = 'delivered'` so figures
  reflect completed sales, not orders that may still cancel.

---

*Analysis performed in PostgreSQL. See the `sql/` folder for all twelve queries, ordered by
increasing complexity (aggregation → joins → window functions & CTEs).*
