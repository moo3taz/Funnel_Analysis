# Stride Activation Analysis

Product analytics project for **Stride**, a fitness app with strong installs but weak activation. The analysis answers four questions: where users drop off between signup and the first workout, which early signals predict activation, which A/B tests to run, and what a +5 percentage-point activation lift is worth.

**Tools:** Python (pandas, scikit-learn, matplotlib) · SQL · Power BI

## Headline numbers

| Stage | Users | Conversion |
|---|---:|---:|
| Visitors | 5,200 | — |
| Signups | 2,178 | 41.88% of visitors |
| Activated (first workout completed) | 1,257 | 57.71% of signups |
| Subscribers | 265 | 21.08% of activated |

**921 users signed up but never completed a first workout** — that is the leak to fix.

## Key findings

- **Acquisition channel is the strongest signal:** Referral users activate at **74.37%**, Social users at only **44.09%** — a 30.3 percentage-point gap.
- **Device matters:** Desktop **66.70%** vs Mobile **51.32%**, and Mobile is the largest signup group (1,138 users).
- Country differences are smaller (Morocco 62.76% vs Jordan 53.85%).
- Signup speed does **not** predict activation (activated vs not differ by under a minute on average).

## Propensity model

Logistic regression on signup users (channel, device, country, time to signup, visit hour/day), 80/20 stratified split:

- **ROC AUC 0.625** — modest, consistent with having no first-session behavioral data
- Accuracy 60.6% vs 57.8% always-predict-activated baseline
- Strongest positive signals: Referral, Desktop · Strongest negative: Social
- Propensity segments separate well: Low 45.2% actual activation → High 70.5%

## Recommended A/B tests

1. **Social users:** one ready 5-minute first workout, one tap — target 44.1% → ~50% activation
2. **Mobile onboarding:** one goal question, then a ready workout — target 51.3% → ~56%
3. **Invite a friend:** optional start-together prompt — target overall 57.7% → ~61%

Expected lifts are target assumptions to be tested, not guaranteed results.

## Revenue scenario (+5pp activation)

+5pp on 2,178 signups = **~109 extra activated users** → at the observed 21.08% paid rate, **~23 extra subscribers** → at an assumed **$10/subscriber/month** (the dataset contains no prices), **~$230/month** or **~$2,755/year** if retained 12 months. Sensitivity analysis for $5/$10/$15 is in the notebook.

## Repository contents

| Folder | What is inside |
|---|---|
| `python/` | `stride_activation_analysis.ipynb` — full analysis with charts, model, A/B tests and revenue scenario (runs top to bottom) + `markdown_summary.md` |
| `sql/` | `stride_queries.sql` (4 queries), `results/*.csv` result tables, `findings_note.md` |
| `power_bi/StrideActivation/` | Power BI project — open `StrideActivation.pbip` in Power BI Desktop (data embedded), then **File → Save As** for a single `.pbix`. Pages: Activation Dashboard + Key Insights |
| `data/` | `funnel_events.csv` — 5,200 users, one row per visitor |

## Limitations

- The dataset has **no first-session behavioral events** (onboarding steps, goal selection, workout viewed/started), so predictors are early/acquisition signals only.
- The dataset has **no prices or revenue amounts**; money figures use the stated assumption above.
- Segment and model results are associations, not proof of causation — the A/B tests are how causality gets established.
