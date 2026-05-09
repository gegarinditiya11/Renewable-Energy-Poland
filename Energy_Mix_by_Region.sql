SELECT
  region,
  energy_source,
  COUNT(*) AS number_of_plants,
  ROUND(SUM(capacity_mw), 2) AS total_capacity_mw
FROM renewable-energy-europe.renewable_energy_portfolio.renewable_power_plants_pl
GROUP BY region, energy_source
ORDER BY region, total_capacity_mw DESC;