/* ============================================================
   WFM Call Center Analytics - Data Load Script
   Loads the 5 CSV files from /data into their matching tables.
   Update the file paths below to match your local environment.
   ============================================================ */

-- Load order matters: dimensions first, fact table last
-- (fact_CallMetrics has foreign keys pointing to the 4 dimensions)

BULK INSERT dim_Site
FROM 'C:\path\to\data\dim_Site.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

BULK INSERT dim_Queue
FROM 'C:\path\to\data\dim_Queue.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

BULK INSERT dim_BusinessUnit
FROM 'C:\path\to\data\dim_BusinessUnit.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

SET DATEFORMAT dmy;

BULK INSERT dim_Date
FROM 'C:\path\to\data\dim_Date.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

BULK INSERT fact_CallMetrics
FROM 'C:\path\to\data\fact_CallMetrics.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

-- Verification query
SELECT 'dim_Site' AS Table_Name, COUNT(*) AS Row_Count FROM dim_Site
UNION ALL
SELECT 'dim_Queue', COUNT(*) FROM dim_Queue
UNION ALL
SELECT 'dim_BusinessUnit', COUNT(*) FROM dim_BusinessUnit
UNION ALL
SELECT 'dim_Date', COUNT(*) FROM dim_Date
UNION ALL
SELECT 'fact_CallMetrics', COUNT(*) FROM fact_CallMetrics;
