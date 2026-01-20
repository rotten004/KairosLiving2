-- Generated: 2026-01-15 00:00
-- Description: Property occupancy events query combining vacancies, acquisitions, construction, marketing, and leases
--              Returns a timeline of property lifecycle events with associated master status information

/*CHANGE*/


CREATE OR REPLACE VIEW DATAHUB_ETL.VW_PROPERTY_OCCUPANCY (
    PROPERTY_OCCUPANCY_KEY,
    PROPERTY_KEY,
    PROPERTY_ID,
    YARDI_PROPERTY_CODE,
    EVENT_START_DATE,
    EVENT_END_DATE,
    EVENT,
    MASTER_STATUS,
    PROPERTY_STATUS,
    RENT,
    VACANCY_TYPE,
    RESIDENT_KEY,
    RESIDENT_ID,
    RESIDENT_CODE,
    RESIDENT_FIRST_NAME,
    RESIDENT_LAST_NAME
) AS
SELECT DISTINCT
    PROPERTY_OCCUPANCY_KEY,
    a.PROPERTY_KEY,
    a.PROPERTY_ID,
    YARDI_ID AS YARDI_PROPERTY_CODE,
    DATE(EVENT_START_DATE) EVENT_START_DATE,
    DATE(EVENT_END_DATE) EVENT_END_DATE,
    EVENT,
    MASTER_STATUS,
    -- Derive property status from master status
    CASE 
        WHEN TRIM(LOWER(MASTER_STATUS)) IN ('in repair', 'marketing', 'stabilized in repair', 'stabilized marketing') 
            THEN 'Vacant'
        WHEN TRIM(LOWER(MASTER_STATUS)) IN ('other leased', 'stabilized leased') 
            THEN 'Occupied'
        WHEN TRIM(LOWER(MASTER_STATUS)) LIKE '%repair%' 
            THEN 'Vacant'
    END AS PROPERTY_STATUS,
    RENT,
    VACANCY_TYPE,
    RESIDENT_KEY,
    RESIDENT_ID,
    RESIDENT_CODE,
    FIRST_NAME AS RESIDENT_FIRST_NAME,
    LAST_NAME AS RESIDENT_LAST_NAME
FROM
(
    -- ========================================================================================================
    -- BRANCH 1: Vacancies
    -- Description: Captures vacancy periods from Yardi vacancy cycle data
    --              Joins to most recent master status that was active during the vacancy start date
    -- ========================================================================================================
    
    SELECT DISTINCT
        HASH(p.property_key, v.vacancy_date, 'Vacancy') AS PROPERTY_OCCUPANCY_KEY,
        COALESCE(ms.property_master_status_id, 0) AS PROPERTY_MASTER_STATUS_ID,
        p.PROPERTY_KEY,
        p.PROPERTY_ID,
        v.YARDI_ID,
        CAST(v.vacancy_date AS DATETIME) AS EVENT_START_DATE,
        v.vacancy_end_date AS EVENT_END_DATE,
        'Vacancy' AS EVENT,
        ms.master_status AS MASTER_STATUS,
        NULL AS PROPERTY_STATUS,
        NULL AS RENT,
        v.vacancy_type AS VACANCY_TYPE,
        RESIDENT_KEY,
        VACATING_RESIDENT AS RESIDENT_ID,
        VACATING_RESIDENT_ID AS RESIDENT_CODE,
        r.FIRST_NAME,
        r.LAST_NAME
    FROM raw_yardi.kl_vacancy_cycle v
    INNER JOIN DATAHUB_ETL.VW_PROPERTY p 
        ON p.yardi_property_code = v.yardi_id
    LEFT JOIN DATAHUB_ETL.VW_PROPERTY_MASTER_STATUS ms 
        ON ms.yardi_property_code = v.yardi_id
        AND ms.master_status_start_date <= v.vacancy_date
        AND (ms.master_status_end_date >= v.vacancy_date OR ms.master_status_end_date IS NULL)
    LEFT OUTER JOIN DATAHUB_ETL.VW_RESIDENT r 
        ON r.resident_code = v.VACATING_RESIDENT_ID 
            where VACANCY_TYPE <> 'Occupied Acquisition'
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY v.yardi_id, v.vacancy_date 
        ORDER BY ms.master_status_start_date DESC
    ) = 1
-- select * from raw_yardi.kl_vacancy_cycle where yardi_id = 'h0000003'
    
    -- ========================================================================================================
    -- BRANCH 2: Acquisitions
    -- Description: Captures property acquisition events
    --              Matches to master status that started on the same date as acquisition
    -- ========================================================================================================
    
    UNION ALL
    
    SELECT DISTINCT 
        HASH(p.property_key, acquisition_date, 'Acquired') AS PROPERTY_OCCUPANCY_KEY,
        0 AS PROPERTY_MASTER_STATUS_ID,
        p.PROPERTY_KEY,
        p.PROPERTY_ID,
        p.yardi_property_code AS YARDI_PROPERTY_CODE,
        acquisition_date AS EVENT_START_DATE,
        NULL AS EVENT_END_DATE,
        'Acquired' AS EVENT,
        ms.MASTER_STATUS,
        NULL AS PROPERTY_STATUS,
        NULL AS RENT,
        NULL AS VACANCY_TYPE,
        l.RESIDENT_KEY,
        l.RESIDENT_ID,
        l.RESIDENT_CODE,
        FIRST_NAME,
        LAST_NAME
    FROM DATAHUB_ETL.VW_PROPERTY p
    left outer JOIN DATAHUB_ETL.VW_PROPERTY_master_status ms 
        ON p.yardi_property_code = ms.yardi_property_code 
        AND DATE(ms.master_status_start_date) = DATE(acquisition_date)
     left outer join datahub_etl.vw_lease l on  p.yardi_property_code = l.yardi_property_code and lease_number=1 and resident_status ='Current'
     left outer join datahub_etl.vw_resident r on r.resident_code = l.resident_code and resident_type = 'Resident'


    
    -- ========================================================================================================
    -- BRANCH 3: Construction/Repairs
    -- Description: Captures periods when property is in repair or under construction
    --              Filters master status for 'In Repair' and 'Stabilized In Repair' statuses
    -- ========================================================================================================
    
    UNION ALL 
    
    SELECT DISTINCT 
        HASH(property_key, ms.master_status_start_date, 'Construction') AS PROPERTY_OCCUPANCY_KEY,
        PROPERTY_MASTER_STATUS_ID,
        PROPERTY_KEY,
        PROPERTY_ID,
        ms.yardi_property_code AS YARDI_PROPERTY_CODE,
        CAST(ms.master_status_start_date AS DATETIME) AS EVENT_START_DATE,
        CAST(ms.master_status_end_date AS DATETIME) AS EVENT_END_DATE,
        'Construction' AS EVENT,
        MASTER_STATUS,
        NULL AS PROPERTY_STATUS,
        NULL AS RENT,
        NULL AS VACANCY_TYPE,
        CAST(NULL AS INT) AS RESIDENT_KEY,
        CAST(NULL AS VARCHAR) AS RESIDENT_ID,
        CAST(NULL AS VARCHAR) AS RESIDENT_CODE,
        CAST(NULL AS VARCHAR) AS FIRST_NAME,
        CAST(NULL AS VARCHAR) AS LAST_NAME
    FROM datahub_etl.vw_property_master_status ms
    WHERE ms.master_status IN ('In Repair', 'Stabilized In Repair') 
    
    
    -- ========================================================================================================
    -- BRANCH 4: Marketing
    -- Description: Captures periods when property is being marketed for lease
    --              Filters master status for 'Marketing' and 'Stabilized Marketing' statuses
    -- ========================================================================================================
    
    UNION ALL

    SELECT DISTINCT 
        HASH(property_key, ms.master_status_start_date, 'Marketing') AS PROPERTY_OCCUPANCY_KEY,
        PROPERTY_MASTER_STATUS_ID,
        PROPERTY_KEY,
        PROPERTY_ID,
        ms.yardi_property_code AS YARDI_PROPERTY_CODE,
        CAST(ms.master_status_start_date AS DATETIME) AS EVENT_START_DATE,
        CAST(ms.master_status_end_date AS DATETIME) AS EVENT_END_DATE,
        'Marketing' AS EVENT,
        MASTER_STATUS,
        NULL AS PROPERTY_STATUS,
        NULL AS RENT,
        NULL AS VACANCY_TYPE,
        CAST(NULL AS INT) AS RESIDENT_KEY,
        CAST(NULL AS VARCHAR) AS RESIDENT_ID,
        CAST(NULL AS VARCHAR) AS RESIDENT_CODE,
        CAST(NULL AS VARCHAR) AS FIRST_NAME,
        CAST(NULL AS VARCHAR) AS LAST_NAME
    FROM datahub_etl.vw_property_master_status ms
    WHERE ms.master_status IN ('Marketing', 'Stabilized Marketing')


    -- ========================================================================================================
    -- BRANCH 5: Leases
    -- Description: Captures active lease periods with resident information
    --              Matches to master status that started on the same date as the lease
    --              Only includes resident-type leases (not corporate or other types)
    -- ========================================================================================================
    
    UNION ALL
    
    SELECT 
        HASH(p.property_key, lease_start_date, 'Lease') AS PROPERTY_OCCUPANCY_KEY,
        0 AS PROPERTY_MASTER_STATUS_ID,
        p.PROPERTY_KEY,
        p.PROPERTY_ID,
        l.YARDI_property_code,
        lease_start_date AS EVENT_START_DATE,
        LEASE_END_DATE AS EVENT_END_DATE,
        'Lease' AS EVENT,
        ms.MASTER_STATUS,
        NULL AS PROPERTY_STATUS,
        BASE_RENT AS RENT,
        LEASE_CLASSIFICATION AS VACANCY_TYPE,
        l.RESIDENT_KEY,
        CAST(l.RESIDENT_ID AS VARCHAR) AS RESIDENT_ID,
        r.RESIDENT_CODE,
        r.FIRST_NAME,
        r.LAST_NAME
    FROM datahub.lease l 
    INNER JOIN DATAHUB_ETL.VW_PROPERTY p 
        ON p.property_id = l.property_id
    INNER JOIN DATAHUB_ETL.VW_PROPERTY_master_status ms 
        ON l.yardi_property_code = ms.yardi_property_code 
        AND DATE(ms.master_status_start_date) = DATE(lease_start_date)
    INNER JOIN DATAHUB_ETL.VW_RESIDENT r 
        ON r.resident_code = l.resident_code 
    WHERE ms.MASTER_STATUS LIKE '%Lease%' 
        AND resident_type = 'Resident'

) A

-- Filter to specific properties for testing/analysis
WHERE yardi_property_code like 'h%' 
 --and yardi_property_code IN ('h0002978')

-- Sort by property, then chronologically, then by event type priority
ORDER BY 
    yardi_ID, 
    event_start_date, 
    CASE event 
        WHEN 'Acquired' THEN 1
        WHEN 'Vacancy' THEN 2
        WHEN 'Construction' THEN 3
        ELSE 4
    END


 ;
/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_PROPERTY_OCCUPANCY;