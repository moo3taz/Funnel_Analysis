# Stride Activation — Summary

**Problem:** strong installs, weak activation. Of 2,178 users who signed up, 921 (42.3%) never completed a first workout.

## Funnel
| Stage | Users | Rate |
|---|---:|---:|
| Visitors | 5,200 | — |
| Signups | 2,178 | 41.88% of visitors |
| Activated (first workout) | 1,257 | 57.71% of signups |
| Subscribers | 265 | 21.08% of activated |

## What predicts activation (among signups)
- **Channel — strongest:** Referral 74.37%, Email 65.10%, Direct 57.48%, Organic Search 57.14%, Paid Search 54.02%, Social 44.09% (30.3pp range).
- **Device:** Desktop 66.70%, Tablet 51.47%, Mobile 51.32% (Mobile = largest group, 1,138 signups).
- **Country:** Morocco 62.76% → Jordan 53.85% (8.9pp range); Egypt largest (773 signups, 54.46%).
- **Timing:** signup speed differs by <1 minute between activated/not — not a signal. Visit hour is noisy; visit day ranges 52.80% (Fri) to 60.90% (Tue).

## Model
Logistic Regression on signups (channel, device, country, time-to-signup, visit hour/day; 80/20 stratified split, seed 42). Leakage columns (`activated_at`, `subscribed_at`, `plan`, `retained_30d`) excluded.
- ROC AUC **0.625**; accuracy **60.6%** vs 57.8% always-activated baseline.
- Top coefficients: Referral +0.69, Desktop +0.53, Social −0.49, Tuesday +0.32, Jordan −0.28, Email +0.28, Morocco +0.27, Paid Search −0.23, Friday −0.22, Mobile −0.20.
- Propensity segments (test set): Low 126 users → 45.2% actual activation; Medium 164 → 56.1%; High 146 → 70.5%.

## Recommended A/B tests (targets, not guarantees)
1. **Social one-tap workout** — ready 5-minute first workout for Social signups. Target 44.1% → ~50% (+6pp).
2. **Mobile simplified onboarding** — one goal question, then a ready workout. Target 51.3% → ~56% (+5pp).
3. **Invite-a-friend prompt** — optional, skippable. Target overall 57.7% → ~61% (+3–4pp).

## Revenue scenario (+5pp activation)
108.9 extra activated → 22.96 extra subscribers (at the observed 21.08% paid rate) → at an **assumed** $10/subscriber/month (no prices in the data): **$229.58/month, $2,754.99/year** if retained 12 months. Sensitivity: $114.79/month at $5, $344.37/month at $15.

## Limitations
No first-session behavioral events in the data (predictors are early/acquisition signals only); no prices/revenue; associations ≠ causation — the A/B tests are the causal check. Top data recommendation: instrument onboarding and first-workout events.
