# myduckdbproject (USGS Earthquake Analytics Using dbt + DuckDB)

This dbt project analyzes USGS earthquake data and produces insights:

## Key Outputs
- **eq_frequency** → how often earthquakes occur sequentially
- **eq_affected_area** → most affected regions
- **eq_safe_zone_research** → safe zone risk scoring
- **eq_service_demand** → estimate of rescue/medical service demand

## Run the Project

```bash
dbt build
