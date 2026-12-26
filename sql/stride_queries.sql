-- ============================================================
-- Stride activation analysis — SQL query set
-- Table: funnel_events (one row per user, 5,200 rows)
--   user_id, visit_at, acquisition_channel, device, country,
--   signup_at, activated_at, subscribed_at, plan, retained_30d
-- A blank timestamp means the user never reached that stage.
-- Activation = completed the first workout (activated_at present).
-- Result tables: sql/results/*.csv
-- ============================================================

-- Q1: The full funnel in one row.
-- COUNT(column) counts non-empty values, so COUNT(signup_at) = users who signed up.
-- Denominators differ on purpose: signup rate is of visitors,
-- activation rate is of signups, subscriber rate is of activated users.
SELECT
    COUNT(*) AS visitors,
    COUNT(signup_at) AS signups,
    COUNT(activated_at) AS activated_users,
    COUNT(subscribed_at) AS subscribers,
    100.0 * COUNT(signup_at) / COUNT(*) AS signup_rate_pct,
    100.0 * COUNT(activated_at) / COUNT(signup_at) AS activation_rate_pct,
    100.0 * COUNT(subscribed_at) / COUNT(activated_at) AS subscriber_rate_pct
FROM funnel_events;

-- Q2: Activation rate by acquisition channel (among users who signed up).
-- The WHERE keeps only signups, so COUNT(*) per group = signup users in that channel.
SELECT
    acquisition_channel,
    COUNT(*) AS signup_users,
    COUNT(activated_at) AS activated_users,
    100.0 * COUNT(activated_at) / COUNT(*) AS activation_rate_pct
FROM funnel_events
WHERE signup_at IS NOT NULL
GROUP BY acquisition_channel
ORDER BY activation_rate_pct DESC;

-- Q3: Activation rate by device (among users who signed up).
SELECT
    device,
    COUNT(*) AS signup_users,
    COUNT(activated_at) AS activated_users,
    100.0 * COUNT(activated_at) / COUNT(*) AS activation_rate_pct
FROM funnel_events
WHERE signup_at IS NOT NULL
GROUP BY device
ORDER BY activation_rate_pct DESC;

-- Q4: Activation rate by country (among users who signed up).
SELECT
    country,
    COUNT(*) AS signup_users,
    COUNT(activated_at) AS activated_users,
    100.0 * COUNT(activated_at) / COUNT(*) AS activation_rate_pct
FROM funnel_events
WHERE signup_at IS NOT NULL
GROUP BY country
ORDER BY activation_rate_pct DESC;
