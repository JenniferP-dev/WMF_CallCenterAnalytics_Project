/* ============================================================
   WFM Call Center Analytics - Database Schema
   Star schema: 4 dimension tables + 1 fact table
   ============================================================ */

-- 1. Dimension: Site (Country, Region, Site)
CREATE TABLE dim_Site(
    Site_ID INT PRIMARY KEY,
    Country VARCHAR(100),
    Region VARCHAR(100),
    Site_Name VARCHAR(100)
);

-- 2. Dimension: Queue
CREATE TABLE dim_Queue(
    Queue_ID INT PRIMARY KEY,
    Queue_Name VARCHAR(100)
);

-- 3. Dimension: Business Unit
CREATE TABLE dim_BusinessUnit(
    BU_ID INT PRIMARY KEY,
    Business_Unit VARCHAR(100)
);

-- 4. Dimension: Date
CREATE TABLE dim_Date(
    Date_ID INT PRIMARY KEY,
    Full_Date DATE,
    Week_day VARCHAR(100),
    Week_Number INT,
    Month_M VARCHAR(100),
    Year_Y INT,
    Hour_H INT
);

-- 5. Fact table: Call Center Metrics
CREATE TABLE fact_CallMetrics(
    Metric_ID INT PRIMARY KEY,
    Site_ID INT FOREIGN KEY REFERENCES dim_Site(Site_ID),
    Queue_ID INT FOREIGN KEY REFERENCES dim_Queue(Queue_ID),
    BU_ID INT FOREIGN KEY REFERENCES dim_BusinessUnit(BU_ID),
    Date_ID INT FOREIGN KEY REFERENCES dim_Date(Date_ID),
    Planned_Volume INT,
    Offered_Volume INT,
    Handled_Volume INT,
    Abandoned_Volume INT,
    Backlog_Volume INT,
    AHT_Seconds INT,
    AHT_Total INT,
    Wait_Time_Avg FLOAT,
    Shrinkage_Percent INT,
    Required_FTE INT,
    Agent_Count INT,
    Utilization_Percent INT,
    Active_Agents INT,
    Service_Level_Percent INT,
    Occupancy_Percent INT,
    Channel VARCHAR(100),
    ASU_Tier_Filter VARCHAR(100),
    All_Units_Filter VARCHAR(100),
    Queue_Units_Filter VARCHAR(100)
);
