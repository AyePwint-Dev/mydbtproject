with loc as (
    select
        location,
        count(*) as total_events,
        avg(magnitude) as avg_mag,
        sum(case when tsunami = 1 then 1 else 0 end) as tsunami_events
    from {{ ref('stg_earthquakes') }}
    group by 1
)

select
    location,
    total_events,
    avg_mag,
    tsunami_events,

    -- Lower score = safer zone
    (total_events * 0.5 + avg_mag * 0.3 + tsunami_events * 0.2) as risk_score
from loc
order by risk_score asc
