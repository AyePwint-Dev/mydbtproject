-- models/staging/stg_earthquakes.sql

SELECT
    event_id,
    magnitude,
    magnitude_type,
    location,
    CAST(event_occurred_timestamp AS TIMESTAMP) AS occurred_at,
    CAST(updated_timestamp AS TIMESTAMP) AS updated_at,
    TRIM(SPLIT_PART(location, ',', 1)) AS sub_region,  -- city/area
    TRIM(SPLIT_PART(location, ',', -1)) AS region,     -- country
    latitude,
    longitude,
    depth,
    status,
    tsunami,
    sig,
    sources,
    rms,
    title
FROM {{ ref('usgs_10k_earthquake') }}
