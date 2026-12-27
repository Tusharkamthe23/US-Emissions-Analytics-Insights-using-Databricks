SELECT state_abbr,
  SUM(CAST(
    REPLACE(`GHG emissions mtons CO2e`, ',', '') 
    AS DOUBLE
  ))AS total_Emissions

FROM emissions_data
GROUP  By state_abbr
ORDER BY total_emissions DESC
LIMIT 10