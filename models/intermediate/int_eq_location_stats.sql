select
    eq.location,
    count(*) as total_events,
    avg(eq.magnitude) as avg_magnitude,
    max(eq.magnitude) as max_magnitude,
    sum(case when eq.tsunami = 1 then 1 else 0 end) as tsunami_events
from {{ ref('stg_earthquakes') }} eq
group by eq.location
order by total_events desc
