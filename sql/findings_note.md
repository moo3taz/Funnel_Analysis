# SQL findings note — Stride activation

Queries: `stride_queries.sql` · Result tables: `results/*.csv`
Table `funnel_events`: one row per user (5,200 users). Blank timestamp = stage never reached. Activation = first workout completed.

## Q1 — Funnel
5,200 visitors → 2,178 signups (**41.88%**) → 1,257 activated (**57.71%** of signups) → 265 subscribers (**21.08%** of activated).
The biggest single leak is signup → first workout: **921 users** signed up and never activated.

## Q2 — By acquisition channel (activation among signups)
Referral **74.37%** (206/277) and Email 65.10% (194/298) lead; Social is last at **44.09%** (164/372).
The Referral–Social gap is **30.3 percentage points** — channel is the strongest signal in the data.

## Q3 — By device
Desktop **66.70%** (603/904) vs Tablet 51.47% (70/136) and Mobile **51.32%** (584/1,138).
Mobile is the largest signup group, so its 15.4pp gap to Desktop is the biggest volume opportunity.

## Q4 — By country
Morocco 62.76% (123/196) highest, Jordan 53.85% (84/156) lowest — an 8.9pp range, much smaller than channel or device.
Egypt is the largest group (773 signups) at 54.46%.

## Caveats
These are associations in historical data, not proof of cause. The dataset has no first-session behavioral events and no prices, so SQL here describes *who* activates, not *which in-app actions* drive it.
