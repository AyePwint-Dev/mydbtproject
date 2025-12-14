select *
from {{ ref('int_eq_services_demand') }}
order by service_demand_score desc
