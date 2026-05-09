SELECT
  energy_source,
  COUNT(*) AS number_of_plants,
  ROUND(SUM(capacity_mw), 2) AS total_capacity_mw,
  ROUND(AVG(capacity_mw), 2) AS average_capacity_mw,
  ROUND(SUM(capacity_mw) / SUM(SUM(capacity_mw)) OVER() * 100, 2) AS capacity_share_percent
FROM renewable-energy-europe.renewable_energy_portfolio.renewable_power_plants_pl
GROUP BY energy_source
ORDER BY total_capacity_mw DESC;