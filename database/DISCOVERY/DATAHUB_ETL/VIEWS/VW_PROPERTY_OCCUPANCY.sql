-- Generated: 2026-01-15 00:00
-- Description: Property occupancy events query combining vacancies, acquisitions, construction, marketing, and leases
--              Returns a timeline of property lifecycle events with associated master status information

/*CHANGE*/


CREATE OR REPLACE VIEW DATAHUB_ETL.VW_PROPERTY_OCCUPANCY (
    PROPERTY_OCCUPANCY_KEY,
    PROPERTY_KEY,
    PROPERTY_ID,
    YARDI_PROPERTY_CODE,
    PROPERTY_EVENT_INDEX,
    EVENT_START_DATE,
    EVENT_END_DATE,
    EVENT_ELAPSED_DAYS,
    EVENT,
    MASTER_STATUS,
    PROPERTY_STATUS,
    TOTAL_RENT,
    PET_RENT,
    MONTH_TO_MONTH_RENT,
    SHORT_TERM_LEASE_RENT,
    ADDITIONAL_RENT,
    BASE_RENT,
    RESIDENT_KEY,
    RESIDENT_ID,
    RESIDENT_CODE,
    RESIDENT_NAME,
    ROOMMATE_NAMES,
    MOVE_IN_DATE,
    MOVE_OUT_DATE,
    LEASE_SIGN_DATE,
    LEASE_RENEWAL_DATE
) AS
-- Generated: 2026-02-10 14:55
-- Description: Property occupancy events query with dual indexing and lease lifecycle dates
--              Combines acquisitions, construction, marketing, and leases with timeline sorting
--              PROPERTY_EVENT_INDEX: Sequential index that resets for each property
--              Added lease_sign_date and lease_renewal_date across all branches

SELECT 

    -- Property-specific index that resets for each yardi_property_code

    PROPERTY_OCCUPANCY_KEY,
    PROPERTY_KEY,
    PROPERTY_ID,
    YARDI_PROPERTY_CODE,
    ROW_NUMBER() OVER (PARTITION BY yardi_property_code ORDER BY 
    event_start_date, 
    CASE event 
        WHEN 'Acquired' THEN 1
        WHEN 'Construction' THEN 2
        WHEN 'Marketing' THEN 3
        ELSE 4
    END
    ) AS PROPERTY_EVENT_INDEX,
    EVENT_START_DATE,
    EVENT_END_DATE,
    EVENT_ELAPSED_DAYS,
    EVENT,
    MASTER_STATUS,
    PROPERTY_STATUS,
    TOTAL_RENT,
    PET_RENT,
    MONTH_TO_MONTH_RENT,
    SHORT_TERM_LEASE_RENT,
    ADDITIONAL_RENT,
    BASE_RENT,
    RESIDENT_KEY,
    RESIDENT_ID,
    RESIDENT_CODE,
    RESIDENT_NAME,
    ROOMMATE_NAMES,
    MOVE_IN_DATE,
    MOVE_OUT_DATE,
    LEASE_SIGN_DATE,
    LEASE_RENEWAL_DATE
FROM
(
    SELECT DISTINCT
        PROPERTY_OCCUPANCY_KEY,
        a.PROPERTY_KEY,
        a.PROPERTY_ID,
        YARDI_PROPERTY_CODE,
        DATE(EVENT_START_DATE) EVENT_START_DATE,
        DATE(EVENT_END_DATE) EVENT_END_DATE,
        datediff( Day, DATE(EVENT_START_DATE), DATE(EVENT_END_DATE)) Event_Elapsed_Days,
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
        Total_Rent,
        PET_RENT,
        MONTH_TO_MONTH_RENT,
        SHORT_TERM_LEASE_RENT,
        ADDITIONAL_RENT,
        BASE_RENT,
 
        RESIDENT_KEY,
        cast(RESIDENT_ID as integer) as RESIDENT_ID,
        RESIDENT_CODE,
        RESIDENT_NAME,
        ROOMMATE_NAMES,
        move_in_date,
        move_out_date,
        lease_sign_date,
        lease_renewal_date
    FROM
    (
        -- ========================================================================================================
        -- BRANCH 1: Acquisitions
        -- Description: Captures property acquisition events
        --              Matches to master status that started on the same date as acquisition
        -- ========================================================================================================

        SELECT
            HASH(p.property_key, acquisition_date, 'Acquired') AS PROPERTY_OCCUPANCY_KEY,
            0 AS PROPERTY_MASTER_STATUS_ID,
            p.PROPERTY_KEY,
            p.PROPERTY_ID,
            p.yardi_property_code AS YARDI_PROPERTY_CODE,
            acquisition_date AS EVENT_START_DATE,
            acquisition_date AS EVENT_END_DATE,
            'Acquired' AS EVENT,
            ms.MASTER_STATUS,
            NULL AS PROPERTY_STATUS,
            CAST(NULL AS INT) AS Total_Rent,
            CAST(NULL AS INT) AS PET_RENT,
            CAST(NULL AS INT) AS  MONTH_TO_MONTH_RENT,
            CAST(NULL AS INT) AS SHORT_TERM_LEASE_RENT,
            CAST(NULL AS INT) AS ADDITIONAL_RENT,
            CAST(NULL AS INT) AS BASE_RENT,
            NULL AS VACANCY_TYPE,
            NULL AS RESIDENT_KEY,
            NULL AS RESIDENT_ID,
            NULL AS RESIDENT_CODE,
            NULL AS RESIDENT_NAME,
            NULL AS MOVE_IN_DATE,
            NULL AS MOVE_OUT_DATE,
            NULL AS ROOMMATE_NAMES,
            NULL AS lease_sign_date,
            NULL AS lease_renewal_date
        FROM DATAHUB_ETL.VW_PROPERTY p
        -- Keep master status by acquisition date (nulls okay if none exists)
        LEFT OUTER JOIN DATAHUB_ETL.VW_PROPERTY_MASTER_STATUS ms 
          ON p.yardi_property_code = ms.yardi_property_code 
         AND DATE(ms.master_status_start_date) = DATE(acquisition_date)
        GROUP BY
            HASH(p.property_key, acquisition_date, 'Acquired'),
            p.PROPERTY_KEY,
            p.PROPERTY_ID,
            p.yardi_property_code,
            acquisition_date,
            ms.MASTER_STATUS

        -- ========================================================================================================
        -- BRANCH 2: Construction/Repairs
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
            CAST(NULL AS INT) AS Total_Rent,
            CAST(NULL AS INT) AS PET_RENT,
            CAST(NULL AS INT) AS  MONTH_TO_MONTH_RENT,
            CAST(NULL AS INT) AS SHORT_TERM_LEASE_RENT,
            CAST(NULL AS INT) AS ADDITIONAL_RENT,
            CAST(NULL AS INT) AS BASE_RENT,
            NULL AS VACANCY_TYPE,
            CAST(NULL AS INT) AS RESIDENT_KEY,
            CAST(NULL AS VARCHAR) AS RESIDENT_ID,
            CAST(NULL AS VARCHAR) AS RESIDENT_CODE,
            CAST(NULL AS VARCHAR) AS RESIDENT_NAME,
            NULL AS move_in_date,
            NULL AS move_out_date,
            NULL AS ROOMMATE_NAMES,
            NULL AS lease_sign_date,
            NULL AS lease_renewal_date
        FROM datahub_etl.vw_property_master_status ms
        WHERE ms.master_status IN ('In Repair', 'Stabilized In Repair') 
        
        -- ========================================================================================================
        -- BRANCH 3: Marketing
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
            ifnull(CAST(ms.master_status_end_date AS DATETIME),getdate()) AS EVENT_END_DATE,
            'Marketing' AS EVENT,
            MASTER_STATUS,
            NULL AS PROPERTY_STATUS,
            CAST(NULL AS INT) AS Total_Rent,
            CAST(NULL AS INT) AS PET_RENT,
            CAST(NULL AS INT) AS MONTH_TO_MONTH_RENT,
            CAST(NULL AS INT) AS SHORT_TERM_LEASE_RENT,
            CAST(NULL AS INT) AS ADDITIONAL_RENT,
            CAST(NULL AS INT) AS BASE_RENT,
            NULL AS VACANCY_TYPE,
            CAST(NULL AS INT) AS RESIDENT_KEY,
            CAST(NULL AS VARCHAR) AS RESIDENT_ID,
            CAST(NULL AS VARCHAR) AS RESIDENT_CODE,
            CAST(NULL AS VARCHAR) AS RESIDENT_NAME,
            NULL AS move_in_date,
            NULL AS move_out_date, 
            NULL AS ROOMMATE_NAMES,
            NULL AS lease_sign_date,
            NULL AS lease_renewal_date
        FROM datahub_etl.vw_property_master_status ms
        WHERE ms.master_status IN ('Marketing', 'Stabilized Marketing')

        -- ========================================================================================================
        -- BRANCH 4: Leases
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
            (PET_RENT+ MONTH_TO_MONTH_RENT+ SHORT_TERM_LEASE_RENT+ ADDITIONAL_RENT+ BASE_RENT) as Total_Rent,
            PET_RENT,
            MONTH_TO_MONTH_RENT,
            SHORT_TERM_LEASE_RENT,
            ADDITIONAL_RENT,
            BASE_RENT,
            LEASE_CLASSIFICATION AS VACANCY_TYPE,
            l.RESIDENT_KEY,
            CAST(l.RESIDENT_ID AS VARCHAR) AS RESIDENT_ID,
            r.RESIDENT_CODE,
            -- Concatenate last name and first name with comma separator
            CONCAT(r.LAST_NAME, ', ', r.FIRST_NAME) AS RESIDENT_NAME,
            l.move_in_date,
            l.move_out_date,
            -- Aggregates all roommate full names into a single comma-separated string
            LISTAGG(rm.FIRST_NAME || ' ' || rm.LAST_NAME, ', ') 
                WITHIN GROUP (ORDER BY rm.LAST_NAME, rm.FIRST_NAME) AS ROOMMATE_NAMES,
            l.lease_sign_date,
            l.lease_renewal_date
        FROM datahub.lease l 
        INNER JOIN DATAHUB_ETL.VW_PROPERTY p 
            ON p.property_id = l.property_id
        Left outer JOIN DATAHUB_ETL.VW_PROPERTY_master_status ms 
            ON l.yardi_property_code = ms.yardi_property_code 
            AND DATE(ms.master_status_start_date) = DATE(lease_start_date)
        INNER JOIN DATAHUB_ETL.VW_RESIDENT r 
            ON r.resident_code = l.resident_code 
            AND r.resident_type = 'Resident'
        -- Left join to get roommate records; rows without roommates will still appear
        LEFT JOIN DATAHUB_ETL.VW_RESIDENT rm
            ON rm.resident_code = l.resident_code
            AND rm.resident_type = 'Roommate'
        WHERE lease_Classification in ('New Lease', 'Renewed Lease', 'Month to Month Lease') 
        GROUP BY
            HASH(p.property_key, lease_start_date, 'Lease'),
            p.PROPERTY_KEY,
            p.PROPERTY_ID,
            l.YARDI_property_code,
            lease_start_date,
            LEASE_END_DATE,
            ms.MASTER_STATUS,
            Total_rent,
             PET_RENT,
            MONTH_TO_MONTH_RENT,
            SHORT_TERM_LEASE_RENT,
            ADDITIONAL_RENT,
            BASE_RENT,
            LEASE_CLASSIFICATION,
            l.RESIDENT_KEY,
            CAST(l.RESIDENT_ID AS VARCHAR),
            r.RESIDENT_CODE,
            CONCAT(r.LAST_NAME, ', ', r.FIRST_NAME),
            l.move_in_date,
            l.move_out_date,
            l.lease_sign_date,
            l.lease_renewal_date
    ) A

    -- Filter to specific properties for testing/analysis
    WHERE yardi_property_code like 'h%' 
   --  and yardi_property_code IN ('h0000145')
) final_results


 ;
/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_PROPERTY_OCCUPANCY;