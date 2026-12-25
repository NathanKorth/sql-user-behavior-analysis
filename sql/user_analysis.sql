-- =====================================================
-- SQL USER BEHAVIOR ANALYSIS
-- Project: User Behavior, Engagement, and Retention
-- Database: user_behavior.db
-- Tools: SQLite, DB Browser for SQLite
-- =====================================================


-- =====================================================
-- 1. EXPLORE THE DATA
-- =====================================================

-- View all users
SELECT *
FROM users;

-- Count total users
SELECT COUNT(*) AS total_users
FROM users;

-- Count users by country
SELECT
    country,
    COUNT(*) AS total_users
FROM users
GROUP BY country
ORDER BY total_users DESC;

-- Count users by device
SELECT
    device,
    COUNT(*) AS total_users
FROM users
GROUP BY device
ORDER BY total_users DESC;


-- =====================================================
-- 2. ANALYZE USER ACTIVITY
-- =====================================================

-- Count events by type
SELECT
    event_type,
    COUNT(*) AS total_events
FROM events
GROUP BY event_type
ORDER BY total_events DESC;

-- Analyze feature usage
SELECT
    feature,
    COUNT(*) AS total_uses
FROM events
WHERE event_type = 'feature_used'
GROUP BY feature
ORDER BY total_uses DESC;

-- Find the most active users
SELECT
    user_id,
    COUNT(*) AS total_events
FROM events
GROUP BY user_id
ORDER BY total_events DESC
LIMIT 10;

-- Calculate average events per user
SELECT
    ROUND(
        (SELECT COUNT(*) FROM events) * 1.0 /
        (SELECT COUNT(*) FROM users), 2
    ) AS average_events_per_user;


-- =====================================================
-- 3. COMPARE USER ACTIVITY
-- =====================================================

-- Compare activity by country
SELECT
    users.country,
    COUNT(events.event_id) AS total_events,
    COUNT(DISTINCT users.user_id) AS total_users,
    ROUND(
        COUNT(events.event_id) * 1.0 /
        COUNT(DISTINCT users.user_id), 2
    ) AS avg_events_per_user
FROM users
JOIN events
    ON users.user_id = events.user_id
GROUP BY users.country
ORDER BY avg_events_per_user DESC;

-- Compare activity by device
SELECT
    users.device,
    COUNT(events.event_id) AS total_events,
    COUNT(DISTINCT users.user_id) AS total_users,
    ROUND(
        COUNT(events.event_id) * 1.0 /
        COUNT(DISTINCT users.user_id), 2
    ) AS avg_events_per_user
FROM users
JOIN events
    ON users.user_id = events.user_id
GROUP BY users.device
ORDER BY avg_events_per_user DESC;

-- Compare feature usage by device
SELECT
    users.device,
    events.feature,
    COUNT(*) AS total_uses
FROM users
JOIN events
    ON users.user_id = events.user_id
WHERE events.event_type = 'feature_used'
GROUP BY users.device, events.feature
ORDER BY users.device, total_uses DESC;


-- =====================================================
-- 4. RETURNING USER ANALYSIS
-- =====================================================

-- Find users who logged in more than once
SELECT
    user_id,
    COUNT(*) AS total_logins
FROM events
WHERE event_type = 'login'
GROUP BY user_id
HAVING COUNT(*) > 1
ORDER BY total_logins DESC;

-- Calculate returning user percentage
WITH returning_users AS (
    SELECT user_id
    FROM events
    WHERE event_type = 'login'
    GROUP BY user_id
    HAVING COUNT(*) > 1
)
SELECT
    COUNT(*) AS returning_users,
    (SELECT COUNT(*) FROM users) AS total_users,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM users), 1
    ) AS returning_user_percentage
FROM returning_users;

-- Analyze feature usage among returning users
SELECT
    events.feature,
    COUNT(*) AS total_uses
FROM events
JOIN (
    SELECT user_id
    FROM events
    WHERE event_type = 'login'
    GROUP BY user_id
    HAVING COUNT(*) > 1
) AS returning_users
    ON events.user_id = returning_users.user_id
WHERE events.event_type = 'feature_used'
GROUP BY events.feature
ORDER BY total_uses DESC;

-- Compare returning and non-returning users
WITH user_logins AS (
    SELECT
        user_id,
        COUNT(*) AS total_logins
    FROM events
    WHERE event_type = 'login'
    GROUP BY user_id
),
user_features AS (
    SELECT
        user_id,
        COUNT(*) AS feature_uses
    FROM events
    WHERE event_type = 'feature_used'
    GROUP BY user_id
)
SELECT
    CASE
        WHEN user_logins.total_logins > 1 THEN 'Returning'
        ELSE 'Non-returning'
    END AS user_type,
    COUNT(*) AS total_users,
    SUM(COALESCE(user_features.feature_uses, 0)) AS total_feature_uses,
    ROUND(
        SUM(COALESCE(user_features.feature_uses, 0)) * 1.0 / COUNT(*), 2
    ) AS avg_feature_uses_per_user
FROM user_logins
LEFT JOIN user_features
    ON user_logins.user_id = user_features.user_id
GROUP BY user_type;


-- =====================================================
-- 5. DAILY ACTIVITY ANALYSIS
-- =====================================================

-- Count events by date
SELECT
    event_date,
    COUNT(*) AS total_events
FROM events
GROUP BY event_date
ORDER BY event_date;

-- Compare daily logins and feature usage
SELECT
    event_date,
    SUM(CASE WHEN event_type = 'login' THEN 1 ELSE 0 END) AS logins,
    SUM(CASE WHEN event_type = 'feature_used' THEN 1 ELSE 0 END) AS feature_uses,
    COUNT(*) AS total_events
FROM events
GROUP BY event_date
ORDER BY event_date;


-- =====================================================
-- 6. FEATURE ENGAGEMENT ANALYSIS
-- =====================================================

-- Calculate percentage of events that were feature uses
SELECT
    COUNT(*) AS total_events,
    SUM(CASE WHEN event_type = 'login' THEN 1 ELSE 0 END) AS total_logins,
    SUM(CASE WHEN event_type = 'feature_used' THEN 1 ELSE 0 END) AS total_feature_uses,
    ROUND(
        SUM(CASE WHEN event_type = 'feature_used' THEN 1 ELSE 0 END) * 100.0 /
        COUNT(*), 1
    ) AS feature_engagement_percentage
FROM events;

-- Find users who logged in but never used a feature
SELECT
    users.user_id,
    users.device,
    users.country,
    COUNT(events.event_id) AS total_logins
FROM users
JOIN events
    ON users.user_id = events.user_id
WHERE events.event_type = 'login'
AND users.user_id NOT IN (
    SELECT user_id
    FROM events
    WHERE event_type = 'feature_used'
)
GROUP BY users.user_id, users.device, users.country
ORDER BY total_logins DESC;

-- Find users who used features without a recorded login
SELECT
    users.user_id,
    users.device,
    users.country,
    COUNT(events.event_id) AS feature_uses
FROM users
JOIN events
    ON users.user_id = events.user_id
WHERE events.event_type = 'feature_used'
AND users.user_id NOT IN (
    SELECT user_id
    FROM events
    WHERE event_type = 'login'
)
GROUP BY users.user_id, users.device, users.country;
