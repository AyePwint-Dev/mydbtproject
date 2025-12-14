select *
from {{ ref('int_eq_risk_zone') }}
order by risk_score asc
