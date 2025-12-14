with base as (
    select 
        date(occurred_at) as event_date,
        count(*) as eq_count
    from {{ ref('stg_earthquakes') }}
    group by 1
)

select 
    event_date,
    eq_count,
    lag(eq_count) over (order by event_date) as prev_day_count,
    eq_count - lag(eq_count) over (order by event_date) as change_from_prev_day
from base
order by event_date

-- WITH base AS (
--     SELECT
--         date(occurred_at) AS event_date,
--         strftime(occurred_at, '%H:00') AS event_hour,
--         location,
--         COUNT(*) AS eq_count
--     FROM {{ ref('stg_earthquakes') }}
--     GROUP BY 1, 2, 3
-- )

-- SELECT
--     event_date,
--     event_hour,
--     location,
--     eq_count,

--     -- previous hour in same location
--     LAG(eq_count) OVER (
--         PARTITION BY location 
--         ORDER BY event_date, event_hour
--     ) AS prev_hour_count,

--     -- hourly change
--     eq_count 
--         - LAG(eq_count) OVER (
--             PARTITION BY location 
--             ORDER BY event_date, event_hour
--         )
--         AS change_from_prev_hour,

--     -- previous day same hour comparison (daily seasonality)
--     LAG(eq_count, 24) OVER (
--         PARTITION BY location
--         ORDER BY event_date, event_hour
--     ) AS prev_day_same_hour_count,

--     eq_count 
--         - LAG(eq_count, 24) OVER (
--             PARTITION BY location
--             ORDER BY event_date, event_hour
--         )
--         AS change_from_prev_day_same_hour

-- FROM base
-- ORDER BY location, event_date, event_hour;

