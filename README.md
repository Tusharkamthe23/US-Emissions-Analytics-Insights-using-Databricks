# US Emissions Dashboard

This project analyzes 2023 United States county-level greenhouse gas emissions data and presents the results in a Databricks-style dashboard.

## Dashboard

The dashboard includes:

- A map of emissions for counties in the continental United States
- Emissions per person compared with population
- Top states ranked by total emissions
- Top counties ranked by total emissions

![US Emissions Dashboard](Dashboard.png)

## Project Files

```text
Emission/
|-- Dataset/
|   `-- Emissions_Data_2023.csv
|-- SQL/
|   |-- Chart_1.sql
|   |-- Chart_2.sql
|   |-- Chart_3.sql
|   `-- Chart_4.sql
|-- Dashboard.png
|-- .gitignore
`-- README.md
```

## Dataset

The source dataset is `Dataset/Emissions_Data_2023.csv`. It contains county-level information from the Environmental Protection Agency (EPA), including:

- State and county names
- Latitude and longitude
- Population
- Greenhouse gas emissions in metric tons of CO2 equivalent
- Energy, housing, transportation, and related measures

## SQL Analysis

- `Chart_1.sql` selects county coordinates and greenhouse gas emissions for mapping.
- `Chart_2.sql` calculates emissions per person and lists the ten highest counties.
- `Chart_3.sql` groups emissions by state and lists the ten highest states.
- `Chart_4.sql` lists the ten counties with the highest total emissions.

## Usage

1. Upload `Emissions_Data_2023.csv` to a Databricks catalog or table.
2. Create a table or volume-backed view named `emissions_data`.
3. Run the SQL queries in the `SQL` folder.
4. Use the results to build the dashboard shown in `Dashboard.png`.

## Requirements

- Databricks SQL
- A table containing the CSV data with a column named `GHG emissions mtons CO2e`
- A dashboard or BI tool that supports SQL, maps, and charts
