# WFM Call Center Analytics — SQL Portfolio Project

A SQL Server portfolio project analyzing Workforce Management (WFM) metrics for a
multi-region call center, using a star schema design. This project simulates the
kind of data a **WFM Analyst** works with daily: AHT, Service Level, Shrinkage,
Occupancy, and staffing metrics across sites, queues, and business units.

## Dataset

The source data is a 10,000-row hourly call center operations dataset covering
2021–2025, across 53 countries, 3 regions (EMEA, APAC, AMER), 20 queues, and
5 business units (Banking, Retail, Telecom, E-commerce, Healthcare).

## Database Design

The database follows a **star schema**: one fact table surrounded by four
dimension tables. This design is standard in BI/reporting systems and keeps
the data model clean for both SQL analysis and Power BI dashboards.

```
        dim_Site
            |
dim_Queue --+-- fact_CallMetrics --+-- dim_BusinessUnit
            |
        dim_Date
```

| Table | Description | Rows |
|---|---|---|
| `dim_Site` | Country, region, and site name | 58 |
| `dim_Queue` | Queue name | 20 |
| `dim_BusinessUnit` | Business unit (Banking, Retail, etc.) | 5 |
| `dim_Date` | Date, weekday, week number, month, year, hour | 9,043 |
| `fact_CallMetrics` | Hourly WFM metrics (volumes, AHT, SLA, shrinkage, staffing) | 10,000 |

### Design notes

- `Channel`, `ASU_Tier_Filter`, `All_Units_Filter`, and `Queue_Units_Filter` were
  moved from `dim_Queue` into `fact_CallMetrics` after checking functional
  dependency: in the source data, these attributes vary independently of
  `Queue_Name` rather than being determined by it, so they belong in the fact
  table rather than the queue dimension.

## Repository Structure

```
wfm-callcenter-project/
├── README.md
├── schema/
│   ├── 01_create_tables.sql   # Table definitions (star schema)
│   └── 02_load_data.sql       # BULK INSERT scripts to load the CSVs
├── data/
│   ├── dim_Site.csv
│   ├── dim_Queue.csv
│   ├── dim_BusinessUnit.csv
│   ├── dim_Date.csv
│   └── fact_CallMetrics.csv
└── queries/
    └── (KPI queries — in progress)
```

## Key WFM Metrics Covered

- **AHT (Average Handle Time)** — average time spent per call
- **Service Level %** — percentage of calls answered within target time
- **Shrinkage %** — time agents are unavailable (breaks, training, absence)
- **Occupancy / Utilization %** — how efficiently agent time is used
- **Required FTE vs Agent Count** — staffing gap analysis

## Tools Used

- SQL Server (SSMS) — schema design, data loading, querying
- Python (pandas) — data preparation and CSV generation for the star schema

## Status

🚧 In progress — dimension and fact tables are built and loaded. KPI queries
(JOINs, aggregations, SLA analysis) are being added next.

## Author

Jennifer Villalobos — [GitHub](https://github.com/JenniferP-dev) |
[LinkedIn](https://www.linkedin.com/in/jvillalobosr)
