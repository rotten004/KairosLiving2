/*CHANGE*/

CREATE OR REPLACE VIEW KAIROS_API.VW_USER_WEBHOOK_ANALYTICS_V1 AS
WITH base AS (
    SELECT 
        s.USER_ID,
        s.ID AS SUBSCRIPTION_ID,
        et.NAME AS EVENT_NAME,
        d.STATUS,
        d.LAST_DURATION_MS,
        d.LAST_ATTEMPT_AT
    FROM KAIROS_API.WEBHOOK_EVENT_DELIVERIES_V1 d
    JOIN KAIROS_API.WEBHOOK_SUBSCRIPTIONS_V1 s
        ON d.SUBSCRIPTION_ID = s.ID
    JOIN KAIROS_API.WEBHOOK_EVENTS_V1 e
        ON d.EVENT_ID = e.ID
    JOIN KAIROS_API.WEBHOOK_EVENT_TYPES_V1 et
        ON e.EVENT_TYPE_ID = et.ID
    WHERE s.IS_DELETED = FALSE
),

user_summary AS (
    SELECT 
        USER_ID,
        COUNT(*) AS total,
        COUNT_IF(STATUS='SUCCESS') AS success,
        COUNT_IF(STATUS!='SUCCESS') AS failure,
        ROUND(COUNT_IF(STATUS!='SUCCESS') * 100.0 / NULLIF(COUNT(*),0), 2) AS failure_rate_pct,
        AVG(LAST_DURATION_MS) AS avg_latency
    FROM base
    GROUP BY USER_ID
),
user_meta AS (
    SELECT 
        s.USER_ID,

        COUNT(DISTINCT s.ID) AS subscription_count,

        ARRAY_AGG(DISTINCT et.NAME) AS subscribed_events,

        ARRAY_AGG(
            DISTINCT OBJECT_CONSTRUCT(
                'SUBSCRIPTION_ID', s.ID,
                'TARGET_URL', s.TARGET_URL
            )
        ) AS subscriptions

    FROM KAIROS_API.WEBHOOK_SUBSCRIPTIONS_V1 s

    LEFT JOIN KAIROS_API.WEBHOOK_SUBSCRIPTION_EVENTS_V1 se
        ON s.ID = se.SUBSCRIPTION_ID

    LEFT JOIN KAIROS_API.WEBHOOK_EVENT_TYPES_V1 et
        ON se.EVENT_TYPE_ID = et.ID

    WHERE s.IS_DELETED = FALSE

    GROUP BY s.USER_ID
),
event_stats AS (
    SELECT 
        USER_ID,
        EVENT_NAME,
        COUNT(*) AS total,
        COUNT_IF(STATUS!='SUCCESS') AS failure,
        ROUND(COUNT_IF(STATUS!='SUCCESS') * 100.0 / NULLIF(COUNT(*),0), 2) AS failure_rate_pct
    FROM base
    GROUP BY USER_ID, EVENT_NAME
),

event_stats_json AS (
    SELECT 
        USER_ID,
        OBJECT_AGG(
            EVENT_NAME,
            OBJECT_CONSTRUCT(
                'TOTAL', total,
                'FAILURE', failure,
                'FAILURE_RATE_PCT', failure_rate_pct
            )
        ) AS event_level_stats
    FROM event_stats
    GROUP BY USER_ID
),

daily_stats AS (
    SELECT 
        USER_ID,
        DATE_TRUNC('day', LAST_ATTEMPT_AT) AS day,
        COUNT(*) AS total,
        COUNT_IF(STATUS!='SUCCESS') AS failure
    FROM base
    WHERE LAST_ATTEMPT_AT >= DATEADD(day, -7, CURRENT_TIMESTAMP())
    GROUP BY USER_ID, day
),

daily_json AS (
    SELECT 
        USER_ID,
        ARRAY_AGG(
            OBJECT_CONSTRUCT(
                'DAY', day,
                'TOTAL', total,
                'FAILURE', failure,
                'FAILURE_RATE_PCT',
                    ROUND(failure * 100.0 / NULLIF(total,0), 2)
            )
        ) WITHIN GROUP (ORDER BY day) AS last_7_days
    FROM daily_stats
    GROUP BY USER_ID
),

weekly_stats AS (
    SELECT 
        USER_ID,
        DATE_TRUNC('week', LAST_ATTEMPT_AT) AS week,
        COUNT(*) AS total,
        COUNT_IF(STATUS!='SUCCESS') AS failure
    FROM base
    WHERE LAST_ATTEMPT_AT >= DATEADD(week, -7, CURRENT_TIMESTAMP())
    GROUP BY USER_ID, week
),

weekly_json AS (
    SELECT 
        USER_ID,
        ARRAY_AGG(
            OBJECT_CONSTRUCT(
                'WEEK', week,
                'TOTAL', total,
                'FAILURE', failure,
                'FAILURE_RATE_PCT',
                    ROUND(failure * 100.0 / NULLIF(total,0), 2)
            )
        ) WITHIN GROUP (ORDER BY week) AS last_7_weeks
    FROM weekly_stats
    GROUP BY USER_ID
),

monthly_stats AS (
    SELECT 
        USER_ID,
        DATE_TRUNC('month', LAST_ATTEMPT_AT) AS month,
        COUNT(*) AS total,
        COUNT_IF(STATUS!='SUCCESS') AS failure
    FROM base
    WHERE LAST_ATTEMPT_AT >= DATEADD(month, -7, CURRENT_TIMESTAMP())
    GROUP BY USER_ID, month
),

monthly_json AS (
    SELECT 
        USER_ID,
        ARRAY_AGG(
            OBJECT_CONSTRUCT(
                'MONTH', month,
                'TOTAL', total,
                'FAILURE', failure,
                'FAILURE_RATE_PCT',
                    ROUND(failure * 100.0 / NULLIF(total,0), 2)
            )
        ) WITHIN GROUP (ORDER BY month) AS last_7_months
    FROM monthly_stats
    GROUP BY USER_ID
)

SELECT 
    u.USER_ID,
    m.subscription_count,
    m.subscribed_events,
     m.subscriptions,

    u.total,
    u.success,
    u.failure,
    u.failure_rate_pct,
    u.avg_latency,

    e.event_level_stats,

    d.last_7_days,
    w.last_7_weeks,
    mo.last_7_months

FROM user_summary u
LEFT JOIN user_meta m ON u.USER_ID = m.USER_ID
LEFT JOIN event_stats_json e ON u.USER_ID = e.USER_ID
LEFT JOIN daily_json d ON u.USER_ID = d.USER_ID
LEFT JOIN weekly_json w ON u.USER_ID = w.USER_ID
LEFT JOIN monthly_json mo ON u.USER_ID = mo.USER_ID;

/*ROLLBACK*/
DROP VIEW KAIROS_API.VW_USER_WEBHOOK_ANALYTICS_V1;