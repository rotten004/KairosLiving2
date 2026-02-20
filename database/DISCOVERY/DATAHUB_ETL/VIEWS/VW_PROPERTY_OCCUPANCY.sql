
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
    LEASE_CLASSIFICATION,
    TOTAL_RENT,
    PET_RENT,
    MONTH_TO_MONTH_RENT,
    SHORT_TERM_LEASE_RENT,
    ADDITIONAL_RENT,
    AMENITY_FEE,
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
-- Updated: 2025-02-19 14:50
-- Description: Property Occupancy Event Timeline - Constructs a chronological history of all 
--              property lifecycle events for rental properties managed through Yardi.
--
-- This query consolidates four distinct event types into a unified timeline:
--   1. Acquisitions - When properties were purchased/added to the portfolio
--   2. Construction - Periods when properties are undergoing repairs (In Repair, Stabilized In Repair)
--   3. Marketing - Periods when properties are being advertised for lease (Marketing, Stabilized Marketing)
--   4. Leases - Active lease periods including resident details, rent components, and roommate information
--
-- The query addresses data quality challenges by deduplicating master status records when multiple 
-- records share the same start date, keeping only the record with the longest duration (greatest 
-- end date). It also intelligently fills gaps in MASTER_STATUS using business logic: renewed leases 
-- default to 'Stabilized Leased', leases following Marketing or Construction events inherit 
-- 'Stabilized Leased', and new leases adjacent to acquisitions receive 'Other Leased'. When no 
-- specific rule applies, the query carries forward the most recent non-null master status.
--
-- Output includes a PROPERTY_EVENT_INDEX (sequential numbering of events per property), derived 
-- PROPERTY_STATUS (Vacant/Occupied based on master status or event type), event duration in days, 
-- and comprehensive lease details including itemized rent components and aggregated roommate names.
-- Results are ordered chronologically within each property, with same-day events prioritized as:
-- Acquired → Construction → Marketing → Lease.

WITH deduped_master_status AS (
    -- Deduplicate master status records when multiple records share the same start date
    -- Keep the record with the greatest end date (NULLs treated as latest/infinity)
    SELECT 
        yardi_property_code,
        master_status,
        master_status_start_date,
        master_status_end_date,
        ROW_NUMBER() OVER (
            PARTITION BY yardi_property_code, DATE(master_status_start_date)
            ORDER BY master_status_end_date DESC NULLS FIRST
        ) AS rn
    FROM DATAHUB_ETL.VW_PROPERTY_master_status
)

SELECT DISTINCT
    PROPERTY_OCCUPANCY_KEY,
    PROPERTY_KEY,
    PROPERTY_ID,
    YARDI_PROPERTY_CODE,
    -- Row number index within each property, ordered by event start date
    ROW_NUMBER() OVER (
    PARTITION BY YARDI_PROPERTY_CODE 
    ORDER BY 
        EVENT_START_DATE,
        CASE EVENT 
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
    -- Master status determination with adjacency logic
    CASE
        -- Any lease (new or renewed) adjacent to Acquired events gets Other Leased status
        WHEN MASTER_STATUS IS NULL 
            AND Event = 'Lease' 
            AND LEASE_CLASSIFICATION IN ('New Lease', 'Renewed Lease')
            AND (next_event = 'Acquired' OR prev_event = 'Acquired') 
            THEN 'Other Leased'

        -- Renewed leases not adjacent to Acquired get Stabilized Leased
        WHEN MASTER_STATUS IS NULL 
            AND Event = 'Lease' 
            AND LEASE_CLASSIFICATION = 'Renewed Lease' 
            THEN 'Stabilized Leased'

        -- If master status is null and previous event is Marketing or Construction,
        -- the property has transitioned to leased status
        WHEN MASTER_STATUS IS NULL 
            AND prev_event IN ('Marketing', 'Construction') 
            THEN 'Stabilized Leased'

        -- Default: use master status or fall back to previous non-null master status
        ELSE COALESCE(MASTER_STATUS, prev_master_status)
    END AS MASTER_STATUS,
    -- Property status derived from event type
    CASE
        WHEN Event = 'Lease' THEN 'Occupied'
        ELSE PROPERTY_STATUS
    END AS PROPERTY_STATUS,
    LEASE_CLASSIFICATION,
    TOTAL_RENT,
    PET_RENT,
    MONTH_TO_MONTH_RENT,
    SHORT_TERM_LEASE_RENT,
    ADDITIONAL_RENT,
    AMENITY_FEE,
    BASE_RENT,
    RESIDENT_KEY,
    RESIDENT_ID,
    RESIDENT_CODE,
    RESIDENT_NAME,
    ROOMMATE_NAMES,
    date(MOVE_IN_DATE) as MOVE_IN_DATE,
    date(MOVE_OUT_DATE) as MOVE_OUT_DATE,
    date(LEASE_SIGN_DATE) as LEASE_SIGN_DATE,
    date(LEASE_RENEWAL_DATE) as LEASE_RENEWAL_DATE
FROM
(
    SELECT DISTINCT
        PROPERTY_OCCUPANCY_KEY,
        a.PROPERTY_KEY,
        a.PROPERTY_ID,
        YARDI_PROPERTY_CODE,
        DATE(EVENT_START_DATE) EVENT_START_DATE,
        DATE(EVENT_END_DATE) EVENT_END_DATE,
        DATEDIFF(Day, DATE(EVENT_START_DATE), DATE(EVENT_END_DATE)) Event_Elapsed_Days,
        EVENT,
        MASTER_STATUS,
        -- Pre-calculate adjacent events for MASTER_STATUS logic
        LAG(Event) OVER (
            PARTITION BY yardi_property_code 
            ORDER BY EVENT_START_DATE
        ) AS prev_event,
        LEAD(Event) OVER (
            PARTITION BY yardi_property_code 
            ORDER BY EVENT_START_DATE
        ) AS next_event,
        LAG(MASTER_STATUS) IGNORE NULLS OVER (
            PARTITION BY yardi_property_code 
            ORDER BY EVENT_START_DATE
        ) AS prev_master_status,
        -- Derive property status from master status
        CASE 
            WHEN TRIM(LOWER(MASTER_STATUS)) IN ('in repair', 'marketing', 'stabilized in repair', 'stabilized marketing') 
                THEN 'Vacant'
            WHEN TRIM(LOWER(MASTER_STATUS)) IN ('other leased', 'stabilized leased') 
                THEN 'Occupied'
            WHEN TRIM(LOWER(MASTER_STATUS)) LIKE '%repair%' 
                THEN 'Vacant'
        END AS PROPERTY_STATUS,
        LEASE_CLASSIFICATION,
        Total_Rent,
        PET_RENT,
        MONTH_TO_MONTH_RENT,
        SHORT_TERM_LEASE_RENT,
        ADDITIONAL_RENT,
        AMENITY_FEE,
        BASE_RENT,
        RESIDENT_KEY,
        CAST(RESIDENT_ID AS INTEGER) AS RESIDENT_ID,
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
            CAST(NULL AS INT) AS MONTH_TO_MONTH_RENT,
            CAST(NULL AS INT) AS SHORT_TERM_LEASE_RENT,
            CAST(NULL AS INT) AS ADDITIONAL_RENT,
            CAST(NULL AS INT) AS AMENITY_FEE,
            CAST(NULL AS INT) AS BASE_RENT,
            NULL AS LEASE_CLASSIFICATION,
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
         AND DATE(ms.master_status_start_date) <= DATE(acquisition_date) 
        WHERE acquisition_date IS NOT NULL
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
            CAST(NULL AS INT) AS MONTH_TO_MONTH_RENT,
            CAST(NULL AS INT) AS SHORT_TERM_LEASE_RENT,
            CAST(NULL AS INT) AS ADDITIONAL_RENT,
            CAST(NULL AS INT) AS AMENITY_FEE,
            CAST(NULL AS INT) AS BASE_RENT,
            NULL AS LEASE_CLASSIFICATION,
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
            IFNULL(CAST(ms.master_status_end_date AS DATETIME), GETDATE()) AS EVENT_END_DATE,
            'Marketing' AS EVENT,
            MASTER_STATUS,
            NULL AS PROPERTY_STATUS,
            CAST(NULL AS INT) AS Total_Rent,
            CAST(NULL AS INT) AS PET_RENT,
            CAST(NULL AS INT) AS MONTH_TO_MONTH_RENT,
            CAST(NULL AS INT) AS SHORT_TERM_LEASE_RENT,
            CAST(NULL AS INT) AS ADDITIONAL_RENT,
            CAST(NULL AS INT) AS AMENITY_FEE,
            CAST(NULL AS INT) AS BASE_RENT,
            NULL AS LEASE_CLASSIFICATION,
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
            (PET_RENT + MONTH_TO_MONTH_RENT + SHORT_TERM_LEASE_RENT + ADDITIONAL_RENT + AMENITY_FEE + BASE_RENT) AS Total_Rent,
            PET_RENT,
            MONTH_TO_MONTH_RENT,
            SHORT_TERM_LEASE_RENT,
            ADDITIONAL_RENT,
            AMENITY_FEE,
            BASE_RENT,
            LEASE_CLASSIFICATION,
            l.RESIDENT_KEY,
            CAST(l.RESIDENT_ID AS VARCHAR) AS RESIDENT_ID,
            r.RESIDENT_CODE,
            -- Concatenate last name and first name with comma separator
            CONCAT(INITCAP(r.FIRST_NAME), ' ', INITCAP(r.LAST_NAME)) AS RESIDENT_NAME,
            l.move_in_date,
            l.move_out_date,
            -- Aggregates all roommate full names into a single comma-separated string
            LISTAGG(INITCAP(rm.FIRST_NAME) || ' ' || INITCAP(rm.LAST_NAME), ', ') 
                WITHIN GROUP (ORDER BY rm.LAST_NAME, rm.FIRST_NAME) AS ROOMMATE_NAMES,
            l.lease_sign_date,
            l.lease_renewal_date
        FROM datahub_etl.VW_lease l 
        INNER JOIN DATAHUB_ETL.VW_PROPERTY p 
            ON p.property_id = l.property_id
        -- Master status join condition depends on lease classification:
        --   New Lease: match on exact lease start date
        --   Renewed/Month to Month: match where master status started on or before renewal date
        -- Uses deduplicated CTE to ensure only one master status per start date (the one with greatest end date)
        LEFT OUTER JOIN deduped_master_status ms 
            ON l.yardi_property_code = ms.yardi_property_code 
            AND DATE(ms.master_status_start_date) = COALESCE(DATE(lease_start_date), DATE(LEASE_RENEWAL_DATE))
            AND ms.rn = 1  -- Only use the record with the greatest end date for each start date
        INNER JOIN DATAHUB_ETL.VW_RESIDENT r 
            ON r.resident_code = l.resident_code 
            AND r.resident_type = 'Resident'
        -- Left join to get roommate records; rows without roommates will still appear
        LEFT JOIN DATAHUB_ETL.VW_RESIDENT rm
            ON rm.resident_code = l.resident_code
            AND rm.resident_type = 'Roommate'
        WHERE lease_Classification IN ('New Lease', 'Renewed Lease', 'Month to Month Lease') 
            AND lease_Status NOT IN ('Proposed', 'Approved', 'Scheduled', 'Denied')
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
            AMENITY_FEE,
            BASE_RENT,
            LEASE_CLASSIFICATION,
            l.RESIDENT_KEY,
            CAST(l.RESIDENT_ID AS VARCHAR),
            r.RESIDENT_CODE,
            RESIDENT_NAME,
            l.move_in_date,
            l.move_out_date,
            l.lease_sign_date,
            l.lease_renewal_date          
    ) A

    -- Filter to specific properties for testing/analysis
    WHERE yardi_property_code LIKE 'h%' 
    --and yardi_property_code ='h0000358'
) final_results

ORDER BY 
    YARDI_PROPERTY_CODE, 
    event_start_date, 
    CASE event 
        WHEN 'Acquired' THEN 1
        WHEN 'Construction' THEN 2
        WHEN 'Marketing' THEN 3
        ELSE 4
    END



 ;
/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_PROPERTY_OCCUPANCY;