CREATE OR REPLACE TABLE renewable-energy-europe.renewable_energy_portfolio.renewable_power_plants_pl AS
SELECT
  URE_id AS plant_id,
  CAST(electrical_capacity AS FLOAT64) AS capacity_mw,
  energy_source_level_1,
  energy_source_level_2 AS energy_source,
  COALESCE(energy_source_level_3, 'Not specified') AS energy_sub_source,
  COALESCE(technology, 'Not specified') AS technology,
  data_source,
  nuts_1_region,
  nuts_2_region,
  nuts_3_region,
  region,
  district,
  as_of_year,
  CASE
    WHEN electrical_capacity < 1 THEN 'Small'
    WHEN electrical_capacity >= 1 AND electrical_capacity < 10 THEN 'Medium'
    WHEN electrical_capacity >= 10 THEN 'Large'
    ELSE 'Unknown'
  END AS capacity_category
FROM renewable-energy-europe.renewable_energy_portfolio.renewable_power_plants_pl