with base as (
    select
        date(occurred_at) as event_date,
        count(*) as eq_count,
        avg(magnitude) as avg_mag,
        sum(case when tsunami = 1 then 1 else 0 end) as tsunami_events
    from {{ ref('stg_earthquakes') }}
    group by 1
)

select
    *,
    -- Higher earthquake impact → more demand for services
    (eq_count * 0.4 + avg_mag * 0.4 + tsunami_events * 0.2) as service_demand_score
from base
order by event_date
