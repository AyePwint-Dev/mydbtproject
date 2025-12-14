-- tests/magnitude_btw_0_10.sql
SELECT *
FROM {{ ref('stg_earthquakes') }}
WHERE magnitude < 0 OR magnitude > 10
