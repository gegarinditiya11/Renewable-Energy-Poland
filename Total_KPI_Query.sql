SELECT
  COUNT(*) AS number_of_power_plants,
  ROUND(SUM(capacity_mw), 2) AS total_capacity_mw,
  ROUND(AVG(capacity_mw), 2) AS average_capacity_mw,
  ROUND(MIN(capacity_mw), 3) AS minimum_capacity_mw,
  ROUND(MAX(capacity_mw), 2) AS maximum_capacity_mw
FROM renewable-energy-europe.renewable_energy_portfolio.renewable_power_plants_pl;