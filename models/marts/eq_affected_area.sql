select *
from {{ ref('int_eq_location_stats') }}
order by total_events desc, avg_magnitude desc
