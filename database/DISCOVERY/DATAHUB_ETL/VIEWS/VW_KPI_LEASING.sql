/*CHANGE*/


CREATE OR REPLACE VIEW DATAHUB_ETL.VW_KPI_Leasing (
  CATEGORY,
  KPI,
  PERIOD,
  DATA_POINT,
  POPULATION,
  NUMERATOR,
  DENOMINATOR,
  TARGET_DATA_POINT,
  DATA_POINT_DESCRIPTION,
  REPORT_URL
) AS

WITH
-- ============================================================================
-- CONSOLIDATED VW_LEAD CTE - Single table scan replacing 8+ individual queries
-- ============================================================================
lead_base_data AS (
    SELECT 
        created_dtm,
        application_dtm,
        showing_scheduled_dtm,
        first_showing_dtm,
        last_showing_dtm,
        approval_dtm,
        lease_sign_dtm,
        cancelled_dtm,
        deny_dtm,
        
        -- Pre-calculate all month truncations
        TO_DATE(DATE_TRUNC('month', created_dtm)) AS created_month,
        TO_DATE(DATE_TRUNC('month', application_dtm)) AS application_month,
        TO_DATE(DATE_TRUNC('month', showing_scheduled_dtm)) AS showing_scheduled_month,
        TO_DATE(DATE_TRUNC('month', approval_dtm)) AS approval_month,
        TO_DATE(DATE_TRUNC('month', lease_sign_dtm)) AS lease_sign_month,
        TO_DATE(COALESCE(DATE_TRUNC('month', first_showing_dtm), DATE_TRUNC('month', last_showing_dtm))) AS coalesced_showing_month,
        TO_DATE(DATE_TRUNC('month', COALESCE(approval_dtm, cancelled_dtm, deny_dtm))) AS decision_month
    FROM DATAHUB_ETL.VW_LEAD
),

-- ============================================================================
-- PROPERTY SNAPSHOT CTE - Used by branches 1, 2, 6, 13
-- ============================================================================
-- earliest log per property
first_log AS (
  SELECT PROPERTY_ID, MIN(MASTER_STATUS_START_DATE) AS first_log_dt
  FROM DATAHUB_ETL.VW_PROPERTY_MASTER_STATUS
  GROUP BY PROPERTY_ID
),
-- seed from PROPERTY so every property has at least one starting rows
seed AS (
  SELECT
    p.PROPERTY_ID,
    p.MASTER_STATUS,
    LEAST(p.MASTER_STATUS_START_DATE, COALESCE(fl.first_log_dt, p.MASTER_STATUS_START_DATE))
      AS MASTER_STATUS_START_DATE
  FROM DATAHUB_ETL.VW_PROPERTY p
  LEFT JOIN first_log fl USING (PROPERTY_ID)
),
-- union of log + seed (3 columns only)
base AS (
  SELECT PROPERTY_ID, MASTER_STATUS, MASTER_STATUS_START_DATE
  FROM DATAHUB_ETL.VW_PROPERTY_MASTER_STATUS
  UNION ALL
  SELECT PROPERTY_ID, MASTER_STATUS, MASTER_STATUS_START_DATE
  FROM seed
),
-- month boundaries to cover data range
bounds AS (
  SELECT
    DATE_TRUNC('month', MIN(MASTER_STATUS_START_DATE)) AS min_m,
    DATE_TRUNC('month', MAX(MASTER_STATUS_START_DATE)) AS max_m
  FROM base
),
-- generate month-ends
months AS (
  SELECT LAST_DAY(DATEADD('month', SEQ4(), b.min_m)) AS MONTH_END
  FROM TABLE(GENERATOR(ROWCOUNT => 10000)) g
  JOIN bounds b
    ON DATEADD('month', SEQ4(), b.min_m) <= b.max_m
),
-- snapshot as-of each month end: latest change on/before month_end, one row per (month_end, property)
snapshot AS (
  SELECT
    m.MONTH_END,
    b.PROPERTY_ID,
    b.MASTER_STATUS,
    b.MASTER_STATUS_START_DATE,
    UUID_STRING() Uniquekey
   
  FROM months m
  JOIN base b
    ON b.MASTER_STATUS_START_DATE <= m.MONTH_END
  QUALIFY ROW_NUMBER() OVER (
    PARTITION BY m.MONTH_END, b.PROPERTY_ID
    ORDER BY b.MASTER_STATUS_START_DATE desc , Uniquekey
  ) = 1
)

/* ---------- UNION ALL chain: every branch returns 10 columns ---------- */

-- ============================================================================
-- Branch 1: TURN_LEASING_COMPLETION
-- ============================================================================
select 
  CATEGORY, 
  KPI, 
  PERIOD, 
  leased /(priorto + EnteredBefore) DATA_POINT ,
  (priorto + EnteredBefore) AS POPULATION,
  leased as NUMERATOR,
  (priorto + EnteredBefore) as DENOMINATOR,
  d.kpi_target AS TARGET_DATA_POINT,
  d.description AS DATA_POINT_DESCRIPTION,
  d.report_url AS REPORT_URL
from 
  (
    select 
      * 
    from 
      (
        SELECT 
          'Leasing' AS CATEGORY, 
          'TURN_LEASING_COMPLETION' AS KPI, 
          MONTH_END as PERIOD, 
          SUM (
            CASE WHEN MASTER_STATUS = 'Stabilized Leased' 
            AND MASTER_STATUS_START_DATE >= DATE_TRUNC('month', MONTH_END) 
            AND MASTER_STATUS_START_DATE <= MONTH_END THEN 1 ELSE 0 END
          ) Leased, 
          
          /* Already in Marketing before the month */
          SUM(
            CASE WHEN MASTER_STATUS = 'Stabilized Marketing' 
            AND MASTER_STATUS_START_DATE < DATE_TRUNC('month', MONTH_END) THEN 1 ELSE 0 END
          ) PriorTo, 
          
          /* Entered Marketing during the month */
          SUM(
            CASE WHEN MASTER_STATUS = 'Stabilized Marketing' 
            AND MASTER_STATUS_START_DATE >= DATE_TRUNC('month', MONTH_END) 
            AND MASTER_STATUS_START_DATE <= MONTH_END THEN 1 ELSE 0 END
          ) EnteredBefore
        FROM 
          snapshot 
        GROUP BY 
          CATEGORY, 
          KPI, 
          PERIOD
      ) A
  ) AA 
  CROSS 
  JOIN (
    SELECT 
      description, 
      kpi_target, 
      report_url 
    FROM 
      DATAHUB.data_dictionary 
    WHERE 
      table_name = 'KPI_LEASING' 
      AND field_name = 'INITIAL_LEASING_COMPLETION'
  ) d
    where (priorto + EnteredBefore) >0

UNION ALL

-- ============================================================================
-- Branch 2: INITIAL_LEASING_COMPLETION
-- ============================================================================
select 
  CATEGORY, 
  KPI, 
  PERIOD, 
  leased /(priorto + EnteredBefore) DATA_POINT ,
  (priorto + EnteredBefore) AS POPULATION,
  leased as NUMERATOR,
  (priorto + EnteredBefore) as DENOMINATOR,
  d.kpi_target AS TARGET_DATA_POINT,
  d.description AS DATA_POINT_DESCRIPTION,
  d.report_url AS REPORT_URL
from 
  (
    select 
      * 
    from 
      (
        SELECT 
          'Leasing' AS CATEGORY, 
          'INITIAL_LEASING_COMPLETION' AS KPI, 
          MONTH_END as PERIOD, 
          SUM (
            CASE WHEN MASTER_STATUS = 'Stabilized Leased' 
            AND MASTER_STATUS_START_DATE >= DATE_TRUNC('month', MONTH_END) 
            AND MASTER_STATUS_START_DATE <= MONTH_END THEN 1 ELSE 0 END
          ) Leased, 
          
          /* Already in Marketing before the month */
          SUM(
            CASE WHEN MASTER_STATUS = 'Marketing' 
            AND MASTER_STATUS_START_DATE < DATE_TRUNC('month', MONTH_END) THEN 1 ELSE 0 END
          ) PriorTo, 
          
          /* Entered Marketing during the month */
          SUM(
            CASE WHEN MASTER_STATUS = 'Marketing' 
            AND MASTER_STATUS_START_DATE >= DATE_TRUNC('month', MONTH_END) 
            AND MASTER_STATUS_START_DATE <= MONTH_END THEN 1 ELSE 0 END
          ) EnteredBefore
        FROM 
          snapshot 
        GROUP BY 
          CATEGORY, 
          KPI, 
          PERIOD
      ) A
  ) AA 
  CROSS 
  JOIN (
    SELECT 
      description, 
      kpi_target, 
      report_url 
    FROM 
      DATAHUB.data_dictionary 
    WHERE 
      table_name = 'KPI_LEASING' 
      AND field_name = 'INITIAL_LEASING_COMPLETION'
  ) d
    where (priorto + EnteredBefore) >0

UNION ALL

-- ============================================================================
-- Branch 3: APPLICATION_TO_DECISION (OPTIMIZED - uses lead_base_data)
-- ============================================================================
SELECT  
       'Leasing' AS CATEGORY, 
       'APPLICATION_TO_DECISION' AS KPI,
       p.period AS PERIOD,
       p.DecisionCount::FLOAT / NULLIF(p.APPLICATION_DTMCount, 0) AS DATA_POINT,
       p.APPLICATION_DTMCount::FLOAT AS POPULATION,
       p.DecisionCount as NUMERATOR,
       p.APPLICATION_DTMCount as DENOMINATOR,
       d.kpi_target AS TARGET_DATA_POINT,
       d.description AS DATA_POINT_DESCRIPTION,
       d.report_url AS REPORT_URL
FROM (
    SELECT 
        application_month AS period,
        COUNT(application_dtm) AS APPLICATION_DTMCount,
        COUNT(decision_month) AS DecisionCount
    FROM lead_base_data
    WHERE application_dtm IS NOT NULL
    GROUP BY application_month
) p
CROSS JOIN (
    SELECT description, kpi_target, report_url
    FROM DATAHUB.data_dictionary
    WHERE TABLE_NAME = 'KPI_LEASING' AND field_name = 'APPLICATION_TO_DECISION'
) d

UNION ALL

-- ============================================================================
-- Branch 4: APPROVAL_TO_SIGNED_RATIO (OPTIMIZED - uses lead_base_data)
-- ============================================================================
SELECT  
       'Leasing' AS CATEGORY,
       'APPROVAL_TO_SIGNED_RATIO' AS KPI,
       p.period as PERIOD,
       p.LEASE_SIGN_DTMCount / p.APPROVAL_DTMCount as DATA_POINT,
       p.APPROVAL_DTMCount AS POPULATION,
       p.LEASE_SIGN_DTMCount as NUMERATOR,
       p.APPROVAL_DTMCount as DENOMINATOR,
       d.kpi_target AS TARGET_DATA_POINT,
       d.description AS DATA_POINT_DESCRIPTION,
       d.report_url AS REPORT_URL
FROM (
    SELECT 
        approval_month as period,
        COUNT(approval_dtm) as APPROVAL_DTMCount,
        COUNT(lease_sign_month) as LEASE_SIGN_DTMCount
    FROM lead_base_data
    WHERE approval_dtm IS NOT NULL
    GROUP BY approval_month
) p
CROSS JOIN (
    SELECT description, kpi_target, report_url
    FROM DATAHUB.data_dictionary
    WHERE TABLE_NAME = 'KPI_LEASING' AND field_name = 'APPROVAL_TO_SIGNED_RATIO'
) d

UNION ALL

-- ============================================================================
-- Branch 5: APP_SUBMITTED_TO LEASE_SIGNED_RATIO (OPTIMIZED - uses lead_base_data)
-- ============================================================================
SELECT  
       'Leasing' AS CATEGORY,
       'APP_SUBMITTED_TO LEASE_SIGNED_RATIO' AS KPI,
       p.period AS PERIOD,
       p.LEASE_SIGN_DTMCount / p.APPLICATION_DTMCount as DATA_POINT,
       p.APPLICATION_DTMCount AS POPULATION,
       p.LEASE_SIGN_DTMCount as NUMERATOR,
       p.APPLICATION_DTMCount as DENOMINATOR,
       d.kpi_target AS TARGET_DATA_POINT,
       d.description AS DATA_POINT_DESCRIPTION,
       d.report_url AS REPORT_URL
FROM (
    SELECT 
        application_month as period,
        COUNT(application_dtm) as APPLICATION_DTMCount,
        COUNT(lease_sign_month) as LEASE_SIGN_DTMCount
    FROM lead_base_data
    WHERE application_dtm IS NOT NULL
    GROUP BY application_month
) p
CROSS JOIN (
    SELECT description, kpi_target, report_url
    FROM DATAHUB.data_dictionary
    WHERE TABLE_NAME = 'KPI_LEASING' AND field_name = 'APP_SUBMITTED_TO LEASE_SIGNED_RATIO'
) d

UNION ALL

-- ============================================================================
-- Branch 6: INITIAL_SLA_COMPLIANCE
-- ============================================================================
SELECT  
       'Leasing' AS CATEGORY,
       'INITIAL_SLA_COMPLIANCE' AS KPI,
       to_date(p.PERIOD) as PERIOD,
       p.CountLessThan60Days / p.CountInMarketing as DATAPOINT,
       p.CountInMarketing AS POPULATION,
       p.CountLessThan60Days as NUMERATOR,
       p.CountInMarketing as DENOMINATOR,
       d.kpi_target AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       d.REPORT_URL AS REPORT_URL
FROM (
    SELECT A.PERIOD,
           A.CountLessThan60Days,
           B.CountInMarketing
    FROM (
        SELECT DATE_TRUNC(MONTH, master_status_Start_date) PERIOD,
               count(*) CountLessThan60Days
        FROM DATAHUB_ETL.vw_property_master_status
        WHERE master_Status = 'Marketing'
          AND master_status_duration_days < 60
        GROUP BY DATE_TRUNC(MONTH, master_status_Start_date)
    ) A
    INNER JOIN (
        SELECT DATE_TRUNC(MONTH, master_status_Start_date) PERIOD,
               count(*) CountInMarketing
        FROM DATAHUB_ETL.vw_property_master_status
        WHERE master_Status = 'Marketing'
        GROUP BY DATE_TRUNC(MONTH, master_status_Start_date)
    ) B ON A.period = B.period
) p
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.data_dictionary
    WHERE TABLE_NAME = 'KPI_LEASING' AND FIELD_NAME = 'INITIAL_SLA_COMPLIANCE'
) d 

UNION ALL

-- ============================================================================
-- Branch 7: PROSPECT_TO_SCHEDULED_TOUR_RATIO (OPTIMIZED - uses lead_base_data)
-- ============================================================================
SELECT  
       'Leasing' AS CATEGORY,
       'PROSPECT_TO_SCHEDULED_TOUR_RATIO' AS KPI,
       p.PERIOD AS PERIOD,
       p.ScheduleTourCount / p.FirstContactCount AS DATA_POINT,
       p.FirstContactCount as POPULATION,
       p.ScheduleTourCount as NUMERATOR,
       p.FirstContactCount as DENOMINATOR,
       d.kpi_target AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       d.REPORT_URL AS REPORT_URL
FROM (
    SELECT 
        created_month as PERIOD,
        COUNT(created_dtm) as FirstContactCount,
        COUNT(showing_scheduled_month) as ScheduleTourCount
    FROM lead_base_data
    WHERE created_dtm IS NOT NULL
    GROUP BY created_month
) p
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.data_dictionary
    WHERE TABLE_NAME = 'KPI_LEASING' AND FIELD_NAME = 'PROSPECT_TO_SCHEDULED_TOUR_RATIO'
) d

UNION ALL

-- ============================================================================
-- Branch 8: PROSPECT_TO_TOUR_RATIO (OPTIMIZED - uses lead_base_data)
-- ============================================================================
SELECT  
       'Leasing' AS CATEGORY,
       'PROSPECT_TO_TOUR_RATIO' AS KPI,
       p.PERIOD AS PERIOD,
       p.TourCount / p.FirstContactCount AS DATAPOINT,
       p.FirstContactCount AS POPULATION,
       p.TourCount as NUMERATOR,
       p.FirstContactCount as DENOMINATOR,
       d.kpi_target AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       d.REPORT_URL AS REPORT_URL
FROM (
    SELECT 
        created_month as PERIOD,
        COUNT(created_dtm) as FirstContactCount,
        COUNT(coalesced_showing_month) as TourCount
    FROM lead_base_data
    WHERE created_dtm IS NOT NULL
    GROUP BY created_month
) p
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.data_dictionary
    WHERE TABLE_NAME = 'KPI_LEASING' AND FIELD_NAME = 'PROSPECT_TO_TOUR_RATIO'
) d

UNION ALL

-- ============================================================================
-- Branch 9: SCHEDULE_TO_TOUR_RATIO (OPTIMIZED - uses lead_base_data)
-- ============================================================================
SELECT  
       'Leasing' AS CATEGORY,
       'SCHEDULE_TO_TOUR_RATIO' AS KPI,
       p.PERIOD AS PERIOD,
       p.TourCount / p.ScheduledCount AS DATA_POINT,
       p.ScheduledCount AS POPULATION,
       p.TourCount as NUMERATOR,
       p.ScheduledCount as DENOMINATOR,
       d.kpi_target AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       d.REPORT_URL AS REPORT_URL
FROM (
    SELECT 
        showing_scheduled_month as PERIOD,
        COUNT(showing_scheduled_dtm) as ScheduledCount,
        COUNT(coalesced_showing_month) as TourCount
    FROM lead_base_data
    WHERE showing_scheduled_dtm IS NOT NULL
    GROUP BY showing_scheduled_month
) p
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.data_dictionary
    WHERE TABLE_NAME = 'KPI_LEASING' AND FIELD_NAME = 'SCHEDULE_TO_TOUR_RATIO'
) d

UNION ALL

-- ============================================================================
-- Branch 10: THREE_MONTH_EVICTION_RATE
-- ============================================================================
SELECT  
       'Leasing' AS CATEGORY,
       'THREE_MONTH_EVICTION_RATE' AS KPI,
       to_date(P.DataPointDate) AS PERIOD,
       P.EvictionCountThreeMonths / (select count(*) from DATAHUB_ETL.vw_property) AS DATA_POINT,
       (select count(*) from DATAHUB_ETL.vw_property) AS POPULATION,
       P.EvictionCountThreeMonths as NUMERATOR,
       (select count(*) from DATAHUB_ETL.vw_property) as DENOMINATOR,
       d.kpi_target AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       d.REPORT_URL AS REPORT_URL
FROM (
    SELECT a.DataPointDate,
           ifnull(EvictionCountThreeMonths, 0) EvictionCountThreeMonths
    FROM (
        SELECT DATE_TRUNC(MONTH, d.Date) DataPointDate
        FROM DATAHUB.Date d
        WHERE d.Date >= '2019-01-01'
          AND d.Date <= last_day(getdate())
        GROUP BY DATE_TRUNC(MONTH, d.Date)
    ) A
    LEFT OUTER JOIN (
        SELECT DATE_TRUNC(MONTH, move_out_date) DataPointDate,
               count(*) EvictionCountThreeMonths
        FROM RAW_YARDI.KL_TENANT t
        INNER JOIN raw_yardi.kl_lease_history l ON t.htenant = l.htenant
        WHERE move_out_reason = 'Eviction'
          AND lease_status = 'Current'
          AND DATEDIFF('month', move_in_date, move_out_date) <= 3
          AND DATE_TRUNC(MONTH, move_out_date) = DataPointDate
        GROUP BY DATE_TRUNC(MONTH, move_out_date)
    ) b ON a.DataPointDate = b.DataPointDate
) p
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.data_dictionary
    WHERE TABLE_NAME = 'KPI_LEASING' AND FIELD_NAME = 'THREE_MONTH_EVICTION_RATE'
) d

UNION ALL

-- ============================================================================
-- Branch 11: SIX_MONTH_EVICTION_RATE
-- ============================================================================
SELECT 
       'Leasing' as CATEGORY,
       'SIX_MONTH_EVICTION_RATE' AS KPI,
       to_date(P.DataPointDate) as PERIOD,
       P.EvictionCountSixMonths / (select count(*) from DATAHUB_ETL.vw_property) as DATAPOINT,
       (select count(*) from DATAHUB_ETL.vw_property) as POPULATION,
       P.EvictionCountSixMonths as NUMERATOR,
       (select count(*) from DATAHUB_ETL.vw_property) as DENOMINATOR,
       d.kpi_target AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,    
       d.REPORT_URL
FROM (
    SELECT a.DataPointDate, 
           ifnull(EvictionCountSixMonths, 0) EvictionCountSixMonths 
    FROM (
        SELECT DATE_TRUNC(month, d.Date) DataPointDate
        FROM DATAHUB.Date d
        WHERE d.Date >= '2019-01-01' 
          AND d.Date <= last_day(getdate())
        GROUP BY DATE_TRUNC(month, d.Date) 
    ) A
    LEFT OUTER JOIN (
        SELECT date_trunc(month, move_out_date) DataPointDate, 
               count(*) EvictionCountSixMonths
        FROM RAW_YARDI.KL_TENANT t
        INNER JOIN raw_yardi.kl_lease_history l on t.htenant = l.htenant
        WHERE move_out_reason = 'Eviction' 
          AND lease_status = 'Current' 
          AND DATEDIFF('month', move_in_date, move_out_date) <= 6
          AND DATEDIFF('month', move_in_date, move_out_date) > 3
          AND DATE_TRUNC(month, move_out_date) = DataPointDate
        GROUP BY DATE_TRUNC(month, move_out_date)
    ) b on a.DataPointDate = b.DataPointDate
) p
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_LEASING' AND FIELD_NAME = 'SIX_MONTH_EVICTION_RATE'
) d

UNION ALL

-- ============================================================================
-- Branch 12: TOUR_TO_APP_RATIO (OPTIMIZED - uses lead_base_data)
-- ============================================================================
SELECT  
       'Leasing' AS CATEGORY,
       'TOUR_TO_APP_RATIO' AS KPI,
       p.PERIOD AS PERIOD,
       p.ApplicationCount / p.ShowingCount AS DATA_POINT,
       p.ShowingCount AS POPULATION,
       p.ApplicationCount as NUMERATOR,
       p.ShowingCount as DENOMINATOR,
       d.kpi_target AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       d.REPORT_URL AS REPORT_URL
FROM (
    SELECT 
        coalesced_showing_month as PERIOD,
        COUNT(COALESCE(first_showing_dtm, last_showing_dtm)) as ShowingCount,
        COUNT(application_dtm) as ApplicationCount
    FROM lead_base_data
    WHERE first_showing_dtm IS NOT NULL OR last_showing_dtm IS NOT NULL
    GROUP BY coalesced_showing_month
) p
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.data_dictionary
    WHERE TABLE_NAME = 'KPI_LEASING' AND FIELD_NAME = 'TOUR_TO_APP_RATIO'
) d

UNION ALL

-- ============================================================================
-- Branch 13: TURN_SLA_COMPLIANCE
-- ============================================================================
SELECT  
       'Leasing' AS CATEGORY,
       'TURN_SLA_COMPLIANCE' AS KPI,
       to_date(date_trunc(MONTH, p.PERIOD)) as PERIOD,
       p.CountLessThan60Days / p.CountInMarketing as DATA_POINT,
       p.CountInMarketing AS POPULATION,
       p.CountLessThan60Days as NUMERATOR,
       p.CountInMarketing as DENOMINATOR,
       d.kpi_target AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       d.REPORT_URL
FROM (
    SELECT A.PERIOD,
           A.CountLessThan60Days,
           B.CountInMarketing
    FROM (
        SELECT DATE_TRUNC(MONTH, master_status_Start_date) PERIOD,
               count(*) CountLessThan60Days
        FROM DATAHUB_ETL.vw_property_master_status
        WHERE master_Status = 'Stabilized Marketing'
          AND master_status_duration_days < 60
        GROUP BY DATE_TRUNC(MONTH, master_status_Start_date)
    ) A
    INNER JOIN (
        SELECT DATE_TRUNC(MONTH, master_status_Start_date) PERIOD,
               count(*) CountInMarketing
        FROM DATAHUB_ETL.vw_property_master_status
        WHERE master_Status = 'Stabilized Marketing'
        GROUP BY DATE_TRUNC(MONTH, master_status_Start_date)
    ) B ON A.period = B.period
) p
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.data_dictionary
    WHERE TABLE_NAME = 'KPI_LEASING' AND FIELD_NAME = 'INITIAL_SLA_COMPLIANCE'
) d 

UNION ALL

-- ============================================================================
-- Branch 14: RENEWAL_RENTS_VS_UNDERWRITING_PERCENT
-- ============================================================================
SELECT  
       'LEASING' AS CATEGORY,
       'RENEWAL_RENTS_VS_UNDERWRITING_PERCENT' AS KPI,
       TO_DATE(DATE_TRUNC('MONTH', dtleasefrom)) AS PERIOD,
       AVG(ROUND(
           CASE 
               WHEN base_rent > 0 AND GPRent > 0 THEN base_rent / GPRent
               ELSE 0
           END, 
       4)) AS DATA_POINT,
       null AS POPULATION,
       null as NUMERATOR,
       null as DENOMINATOR,
       d.KPI_TARGET AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       d.REPORT_URL
FROM (
    SELECT 
        pu.property_id,
        lh.lease_status,
        lh.dtleasefrom,
        lh.base_rent,
        pu.GROSS_POTENTIAL_RENT / 12 AS GPRent,
        RANK() OVER (PARTITION BY pu.property_id ORDER BY pu.property_id, lh.dtleasefrom ASC) AS rnk
    FROM DATAHUB_ETL.VW_PROPERTY_UNDERWRITING pu
    INNER JOIN RAW_YARDI.KL_LEASE_HISTORY_TEMP lh 
        ON lh.hproperty = pu.property_id
    WHERE lh.lease_status IN ('Current', 'Past')
) lh
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_ACQUISITIONS'
      AND FIELD_NAME = 'RENEWAL_RENTS_VS_UNDERWRITING_PERCENT'
) d
WHERE lh.rnk > 1
  AND dtleasefrom IS NOT NULL
GROUP BY CATEGORY, KPI, PERIOD, TARGET_DATA_POINT, DATA_POINT_DESCRIPTION, REPORT_URL

UNION ALL

-- ============================================================================
-- Branch 15: INITIAL_RENTS_VS_UNDERWRITING_PERCENT
-- ============================================================================
SELECT 
       'LEASING' AS CATEGORY,
       'INITIAL_RENTS_VS_UNDERWRITING_PERCENT' AS KPI,
       TO_DATE(DATE_TRUNC('MONTH', dtleasefrom)) AS PERIOD,
       AVG(ROUND(
           CASE 
               WHEN base_rent > 0 AND GPRent > 0 THEN base_rent / GPRent
               ELSE 0
           END, 
       4)) AS DATA_POINT,
       null AS POPULATION,
       null as NUMERATOR,
       null as DENOMINATOR,
       d.KPI_TARGET AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       d.REPORT_URL
FROM (
    SELECT 
        pu.property_id,
        lh.lease_status,
        lh.dtleasefrom,
        lh.base_rent,
        pu.GROSS_POTENTIAL_RENT / 12 AS GPRent,
        RANK() OVER (PARTITION BY pu.property_id ORDER BY lh.dtleasefrom ASC) AS rnk
    FROM DATAHUB_ETL.VW_PROPERTY_UNDERWRITING pu
    INNER JOIN RAW_YARDI.KL_LEASE_HISTORY_TEMP lh 
        ON lh.hproperty = pu.property_id
    WHERE lh.lease_status IN ('Current', 'Past')
) lh
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_ACQUISITIONS'
      AND FIELD_NAME = 'INITIAL_RENTS_VS_UNDERWRITING_PERCENT'
) d
WHERE lh.rnk = 1
  AND dtleasefrom IS NOT NULL
GROUP BY CATEGORY, KPI, PERIOD, TARGET_DATA_POINT, DATA_POINT_DESCRIPTION, REPORT_URL

UNION ALL

-- ============================================================================
-- Branch 16: ANNUALIZED_RESIDENT_RETENTION_PERCENT
-- ============================================================================
SELECT 
       'LEASING' AS CATEGORY,
       'ANNUALIZED_RESIDENT_RETENTION_PERCENT' AS KPI,
       TO_DATE(TO_CHAR(MoveOutMonth)) AS PERIOD,
       (1 - ((Accumulated_Moveouts / b.Months) * 12) / NULLIF(ResidentCount, 0)) AS DATA_POINT,
       null AS POPULATION,
       null as NUMERATOR,
       null as DENOMINATOR,
       dd.KPI_TARGET AS TARGET_DATA_POINT,
       dd.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       dd.REPORT_URL
FROM (
    SELECT 
        DATE_TRUNC('month', move_out_date) AS MoveOutMonth,
        COUNT(*) AS Moveouts,
        SUM(COUNT(*)) OVER (
            ORDER BY DATE_TRUNC('month', move_out_date)
        ) AS Accumulated_Moveouts,
        ROW_NUMBER() OVER (ORDER BY DATE_TRUNC('month', move_out_date)) AS Months
    FROM (
        SELECT DISTINCT 
            r.resident_ID,
            DATE_TRUNC('month', l.move_out_date) AS move_out_date
        FROM DATAHUB_ETL.vw_lease l
        INNER JOIN DATAHUB_ETL.vw_resident r ON r.resident_id = l.resident_id
        WHERE l.move_out_date IS NOT NULL
          AND r.resident_status_code <= 4
          AND l.move_out_date <= DATE_TRUNC('month', CURRENT_DATE)
          AND DATE_TRUNC('month', l.move_out_date) <= DATE_TRUNC('month', CURRENT_DATE)
          AND DATE_TRUNC('month', l.move_out_date) >= DATEADD('month', -12, DATE_TRUNC('month', CURRENT_DATE))
    ) 
    GROUP BY DATE_TRUNC('month', move_out_date)
) b 
INNER JOIN (
    SELECT 
        DATE_TRUNC('month', move_in_date) AS MoveInMonth,
        COUNT(*) AS MoveIns,
        SUM(COUNT(*)) OVER (
            ORDER BY DATE_TRUNC('month', move_in_date)
        ) AS Accumulated_MoveIns
    FROM (
        SELECT DISTINCT 
            l.resident_id,
            DATE_TRUNC('month', l.move_in_date) AS move_in_date
        FROM DATAHUB_ETL.vw_lease l
        INNER JOIN DATAHUB_ETL.vw_resident r ON r.resident_id = l.resident_id
        WHERE r.resident_status_code <= 4
          AND DATE_TRUNC('month', l.move_in_date) <= DATE_TRUNC('month', CURRENT_DATE)
          AND DATE_TRUNC('month', l.move_in_date) >= DATEADD('month', -12, DATE_TRUNC('month', CURRENT_DATE))
    )
    GROUP BY DATE_TRUNC('month', move_in_date)
) c ON c.MoveInMonth = b.MoveOutMonth
INNER JOIN (
    SELECT 
        MoveOutMonth AS ResidentCountMoveOutMonth, 
        (Accumulated_MoveIns - Accumulated_Moveouts) AS ResidentCount
    FROM (
        SELECT 
            DATE_TRUNC('month', move_out_date) AS MoveOutMonth,
            SUM(COUNT(*)) OVER (
                ORDER BY DATE_TRUNC('month', move_out_date)
            ) AS Accumulated_Moveouts
        FROM (
            SELECT DISTINCT 
                r.resident_ID,
                DATE_TRUNC('month', l.move_out_date) AS move_out_date
            FROM DATAHUB_ETL.vw_lease l
            INNER JOIN DATAHUB_ETL.vw_resident r ON r.resident_id = l.resident_id
            WHERE l.move_out_date IS NOT NULL
              AND r.resident_status_code <= 4
              AND l.move_out_date <= DATE_TRUNC('month', CURRENT_DATE)
        ) 
        GROUP BY DATE_TRUNC('month', move_out_date)
    ) b_all 
    INNER JOIN (
        SELECT 
            DATE_TRUNC('month', move_in_date) AS MoveInMonth,
            SUM(COUNT(*)) OVER (
                ORDER BY DATE_TRUNC('month', move_in_date)
            ) AS Accumulated_MoveIns
        FROM (
            SELECT DISTINCT 
                l.resident_id,
                DATE_TRUNC('month', l.move_in_date) AS move_in_date
            FROM DATAHUB_ETL.vw_lease l
            INNER JOIN DATAHUB_ETL.vw_resident r ON r.resident_id = l.resident_id
            WHERE r.resident_status_code <= 4
        )
        GROUP BY DATE_TRUNC('month', move_in_date)
    ) c_all ON c_all.MoveInMonth = b_all.MoveOutMonth
) resident_counts ON resident_counts.ResidentCountMoveOutMonth = c.MoveInMonth
LEFT JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_COMPANY' AND FIELD_NAME = 'ANNUALIZED_RESIDENT_RETENTION_PERCENT'
) dd ON 1=1

UNION ALL

-- ============================================================================
-- Branch 17: PROSPECT_TO_COMPELETED_APP_RATIO (OPTIMIZED - uses lead_base_data)
-- ============================================================================
SELECT    
       'Leasing' AS CATEGORY,
       'PROSPECT_TO_COMPELETED_APP_RATIO' AS KPI,
       p.PERIOD,
       p.APPLICATION_DTMCount / p.created_dtmCount as DATA_POINT,
       p.created_dtmCount AS POPULATION,
       p.APPLICATION_DTMCount as NUMERATOR,
       p.created_dtmCount as DENOMINATOR,
       d.KPI_TARGET AS TARGET_DATA_POINT,
       d.description AS data_point_description,
       d.report_url
FROM (
    SELECT 
        created_month as period,
        COUNT(created_dtm) as created_dtmCount,
        COUNT(application_month) as APPLICATION_DTMCount
    FROM lead_base_data
    WHERE created_dtm IS NOT NULL
    GROUP BY created_month
) p
CROSS JOIN (
    SELECT description, kpi_target, report_url
    FROM DATAHUB.data_dictionary
    WHERE table_name = 'KPI_LEASING' AND field_name = 'PROSPECT_TO_COMPELETED_APP_RATIO'
) d
 ;
/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_KPI_LEASING;


