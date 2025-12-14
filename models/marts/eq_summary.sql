with events as (
    select
        *,
        lag(occurred_at) over (order by occurred_at) as prev_time
    from {{ ref('stg_earthquakes') }}
)

select
    date_trunc('day', occurred_at) as day,
    count(*) as event_count,
    avg(magnitude) as avg_magnitude,
    avg(datediff('second', prev_time, occurred_at)) / 3600.0 as avg_hours_between
from events
group by 1
order by 1
