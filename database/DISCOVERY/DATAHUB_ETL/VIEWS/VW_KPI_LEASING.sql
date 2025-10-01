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
-- earliest log per property
first_log AS (
  SELECT PROPERTY_ID, MIN(MASTER_STATUS_START_DATE) AS first_log_dt
  FROM DATAHUB.PROPERTY_MASTER_STATUS
  GROUP BY PROPERTY_ID
),
-- seed from PROPERTY so every property has at least one starting row
seed AS (
  SELECT
    p.PROPERTY_ID,
    p.MASTER_STATUS,
    LEAST(p.MASTER_STATUS_START_DATE, COALESCE(fl.first_log_dt, p.MASTER_STATUS_START_DATE))
      AS MASTER_STATUS_START_DATE
  FROM DATAHUB.PROPERTY p
  LEFT JOIN first_log fl USING (PROPERTY_ID)
),
-- union of log + seed (3 columns only)
base AS (
  SELECT PROPERTY_ID, MASTER_STATUS, MASTER_STATUS_START_DATE
  FROM DATAHUB.PROPERTY_MASTER_STATUS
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
    b.MASTER_STATUS_START_DATE
  FROM months m
  JOIN base b
    ON b.MASTER_STATUS_START_DATE <= m.MONTH_END
  QUALIFY ROW_NUMBER() OVER (
    PARTITION BY m.MONTH_END, b.PROPERTY_ID
    ORDER BY b.MASTER_STATUS_START_DATE DESC
  ) = 1
)

/* ---------- UNION ALL chain: every branch returns 8 columns ---------- */
-- Branch 1
 /* KPI: TURN_LEASING_COMPLETION */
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
          ) EnteredBefore, 
          -- ) AS DATA_POINT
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


 UNion All

 -- Branch 2
 /* KPI: INITIAL_LEASING_COMPLETION */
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
          ) EnteredBefore, 
          -- ) AS DATA_POINT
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

-- **************************************
-- Branch 3
/* KPI: APPLICATION_TO_DECISION */
SELECT 'Leasing' AS CATEGORY,
       'APPLICATION_TO_DECISION' AS KPI,
       to_date(p.period) AS PERIOD,
       p.DecisionCount::FLOAT / NULLIF(p.APPLICATION_DTMCount, 0) AS DATA_POINT,
       p.APPLICATION_DTMCount::FLOAT  AS POPULATION,
       p.DecisionCount as NUMERATOR,
       p.APPLICATION_DTMCount as DENOMINATOR,
       d.kpi_target AS TARGET_DATA_POINT,
       d.description AS DATA_POINT_DESCRIPTION,
       d.report_url AS REPORT_URL
FROM
  (SELECT TO_DATE(DATE_TRUNC('month', APPLICATION_DTM)) AS period,
          COUNT(APPLICATION_DTM) AS APPLICATION_DTMCount,
          COUNT(TO_DATE(DATE_TRUNC('month', COALESCE(APPROVAL_DTM, CANCELLED_DTM, DENY_DTM)))) AS DecisionCount
   from DATAHUB_ETL.VW_LEAD
   WHERE APPLICATION_DTM IS NOT NULL
   GROUP BY TO_DATE(DATE_TRUNC('month', APPLICATION_DTM))) p
CROSS JOIN
  (SELECT description,
          kpi_target,
          report_url
   FROM DATAHUB.data_dictionary
   WHERE TABLE_NAME = 'KPI_LEASING'
     AND field_name = 'APPLICATION_TO_DECISION') d
     
     
  union all
  
  
 --KPI APPROVAL_TO_SIGNED_RATIO
 -- Branch 4
 SELECT 'Leasing' AS CATEGORY,
        'APPROVAL_TO_SIGNED_RATIO' AS KPI,
        to_date(period) as PERIOD,
       LEASE_SIGN_DTMCount/ APPROVAL_DTMCount as DATA_POINT,
        APPROVAL_DTMCount AS POPULATION,
        LEASE_SIGN_DTMCount as NUMERATOR,
       APPROVAL_DTMCount as DENOMINATOR,
        d.kpi_target AS TARGET_DATA_POINT,
        d.description AS DATA_POINT_DESCRIPTION,
        d.report_url AS REPORT_URL
 FROM
   (SELECT to_date(date_trunc('month', APPROVAL_DTM)) period,
           count(APPROVAL_DTM) APPROVAL_DTMCount,
           count(to_date(date_trunc('month', LEASE_SIGN_DTM))) LEASE_SIGN_DTMCount
    from DATAHUB_ETL.VW_LEAD
    WHERE APPROVAL_DTM IS NOT NULL
    GROUP BY to_date(date_trunc('month', APPROVAL_DTM))
    ORDER BY to_date(date_trunc('month', APPROVAL_DTM))) p
 CROSS JOIN
   (SELECT description,
           kpi_target,
           report_url
    FROM DATAHUB.data_dictionary
    WHERE TABLE_NAME = 'KPI_LEASING'
      AND field_name = 'APPROVAL_TO_SIGNED_RATIO') d


union all

--APP_SUBMITTED_TO LEASE_SIGNED_RATIO
-- Branch 5
SELECT 'Leasing' AS CATEGORY,
       'APP_SUBMITTED_TO LEASE_SIGNED_RATIO' AS KPI,
       to_date(period) AS  PERIOD,
       LEASE_SIGN_DTMCount/APPLICATION_DTMCount as DATA_POINT,
       LEASE_SIGN_DTMCount AS POPULATION,
       
        LEASE_SIGN_DTMCount as NUMERATOR,
       APPLICATION_DTMCount as DENOMINATOR,
       
       d.kpi_target AS TARGET_DATA_POINT,
       d.description AS DATA_POINT_DESCRIPTION,
       d.report_url AS REPORT_URL
FROM
  (SELECT to_date(date_trunc('month', APPLICATION_DTM)) period,
          count(APPLICATION_DTM) APPLICATION_DTMCount,
          count(to_date(date_trunc('month', LEASE_SIGN_DTM))) LEASE_SIGN_DTMCount
   from DATAHUB_ETL.VW_LEAD
   WHERE APPLICATION_DTM IS NOT NULL
   GROUP BY to_date(date_trunc('month', APPLICATION_DTM))
   ORDER BY to_date(date_trunc('month', APPLICATION_DTM))) p
CROSS JOIN
  (SELECT description,
          kpi_target,
          report_url
   FROM DATAHUB.data_dictionary
   WHERE TABLE_NAME = 'KPI_LEASING'
     AND field_name = 'APP_SUBMITTED_TO LEASE_SIGNED_RATIO') d



union all


-- Branch 6
SELECT 'Leasing' AS CATEGORY,
       'INITIAL_SLA_COMPLIANCE' AS KPI,
       to_date(p.PERIOD) as PERIOD,
       CountLessThan60Days/CountInMarketing DATAPOINT,
       CountInMarketing AS POPULATION,
        CountLessThan60Days as NUMERATOR,
       CountInMarketing as DENOMINATOR,
       d.kpi_target AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       d.REPORT_URL AS REPORT_URL
FROM
  (SELECT b.PERIOD,
          CountLessThan60Days,
          CountInMarketing
   FROM
     (SELECT DATE_TRUNC(MONTH, master_status_Start_date) PERIOD,
             count(*) CountLessThan60Days
      FROM DATAHUB_ETL.vw_property_master_status
      WHERE master_Status = 'Marketing'
        AND master_status_duration_days <60
      GROUP BY DATE_TRUNC(MONTH, master_status_Start_date)) A
   INNER JOIN
     (SELECT DATE_TRUNC(MONTH, master_status_Start_date) PERIOD,
             count(*) CountInMarketing
      FROM DATAHUB_ETL.vw_property_master_status
      WHERE master_Status = 'Marketing'
      GROUP BY DATE_TRUNC(MONTH, master_status_Start_date)) B ON a.period = b.period) p
CROSS JOIN
  (SELECT DESCRIPTION,
          KPI_TARGET,
          REPORT_URL
   FROM DATAHUB.data_dictionary
   WHERE TABLE_NAME = 'KPI_LEASING'
     AND FIELD_NAME = 'INITIAL_SLA_COMPLIANCE') d 
     
     
     
  union all
  
  
-- ******************************************  
--Prospect to Tour
-- Branch 7
SELECT 'Leasing' AS CATEGORY,
       'PROSPECT_TO_SCHEDULED_TOUR_RATIO' AS KPI,
       to_date(PERIOD) AS PERIOD,
       --ScheduleTourCount/FirstContactCount AS DATA_POINT,
      ScheduleTourCount/ FirstContactCount AS DATA_POINT,
       FirstContactCount POPULATION,

  ScheduleTourCount as NUMERATOR,
       FirstContactCount as DENOMINATOR,
       
       d.kpi_target AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       d.REPORT_URL AS REPORT_URL
FROM
  (SELECT to_date(date_trunc('month', created_dtm)) PERIOD,
          count(created_dtm) FirstContactCount,
          count(to_date(date_trunc('month', SHOWING_SCHEDULED_DTM))) ScheduleTourCount
   from DATAHUB_ETL.VW_LEAD
   WHERE created_dtm IS NOT NULL
   GROUP BY to_date(date_trunc('month', created_dtm))
   ORDER BY to_date(date_trunc('month', created_dtm))) p
CROSS JOIN
  (SELECT DESCRIPTION,
          KPI_TARGET,
          REPORT_URL
   FROM DATAHUB.data_dictionary
   WHERE TABLE_NAME = 'KPI_LEASING'
     AND FIELD_NAME = 'PROSPECT_TO_SCHEDULED_TOUR_RATIO') d



union all

-- ***********************************
--Prospect to Tour
-- Branch 8
SELECT 'Leasing' AS CATEGORY,
       'PROSPECT_TO_TOUR_RATIO' AS KPI,
       to_date(PERIOD) AS PERIOD,
       TourCount/FirstContactCount AS DATAPOINT,
       FirstContactCount AS POPULATION,
       
  TourCount as NUMERATOR,
       FirstContactCount as DENOMINATOR,
       
       d.kpi_target AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       d.REPORT_URL AS REPORT_URL
FROM
  (SELECT to_date(date_trunc('month', created_dtm)) PERIOD,
          count(created_dtm) FirstContactCount,
          count(to_date(coalesce(date_trunc('month', first_showing_dtm), DATE_TRUNC('month', last_showing_dtm)))) TourCount
   from DATAHUB_ETL.VW_LEAD
   WHERE created_dtm IS NOT NULL
   GROUP BY to_date(date_trunc('month', created_dtm))) p
CROSS JOIN
  (SELECT DESCRIPTION,
          KPI_TARGET,
          REPORT_URL
   FROM DATAHUB.data_dictionary
   WHERE TABLE_NAME = 'KPI_LEASING'
     AND FIELD_NAME = 'PROSPECT_TO_TOUR_RATIO') d




union all


--Scheduled to Tour
-- Branch 9
SELECT 'Leasing' AS CATEGORY,
       'SCHEDULE_TO_TOUR_RATIO' AS KPI,
       to_date(PERIOD) AS PERIOD,
       TourCount/ScheduledCount AS DATA_POINT,
       TourCount AS POPULATION,

  TourCount as NUMERATOR,
       ScheduledCount as DENOMINATOR,
       
       d.kpi_target AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       d.REPORT_URL AS REPORT_URL
FROM
  (SELECT to_date(date_trunc('month', SHOWING_SCHEDULED_DTM)) PERIOD,
          count(SHOWING_SCHEDULED_DTM) ScheduledCount,
          count(to_date(coalesce(date_trunc('month', first_showing_dtm), DATE_TRUNC('month', last_showing_dtm)))) TourCount
   from DATAHUB_ETL.VW_LEAD
   WHERE SHOWING_SCHEDULED_DTM IS NOT NULL
   GROUP BY to_date(date_trunc('month', SHOWING_SCHEDULED_DTM))) p
CROSS JOIN
  (SELECT DESCRIPTION,
          KPI_TARGET,
          REPORT_URL
   FROM DATAHUB.data_dictionary
   WHERE TABLE_NAME = 'KPI_LEASING'
     AND FIELD_NAME = 'SCHEDULE_TO_TOUR_RATIO') d



union all




-- People evicted 3 months or less from move in
-- Branch 10
SELECT 'Leasing' AS CATEGORY,
       'THREE_MONTH_EVICTION_RATE' AS KPI,
       to_date(P.DataPointDate) AS PERIOD,
       EvictionCountThreeMonths/(select count(*) from DATAHUB_ETL.vw_property) AS DATA_POINT,
       (select count(*) from DATAHUB_ETL.vw_property) AS POPULATION,


  EvictionCountThreeMonths as NUMERATOR,
       (select count(*) from DATAHUB_ETL.vw_property) as DENOMINATOR,
       
     
       d.kpi_target AS TARGET_DATA_POINT,
            d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
            d.REPORT_URL AS REPORT_URL
FROM
  (SELECT a.DataPointDate,
          ifnull(EvictionCountThreeMonths, 0) EvictionCountThreeMonths
   FROM
     (SELECT DATE_TRUNC(MONTH, d.Date) DataPointDate
      FROM DATAHUB.Date d
      WHERE d.Date >= '2019-01-01'
        AND d.Date <= last_day (getdate())
      GROUP BY DATE_TRUNC(MONTH, d.Date)) A
   LEFT OUTER JOIN
     (SELECT DATE_TRUNC(MONTH, move_out_date) DataPointDate,
             count(*) EvictionCountThreeMonths
      FROM RAW_YARDI.KL_TENANT t
      INNER JOIN raw_yardi.kl_lease_history l ON t.htenant = l.htenant
      WHERE move_out_reason = 'Eviction'
        AND lease_status ='Current'
        AND DATEDIFF('month', move_in_date, move_out_date) <=3
        AND DATE_TRUNC(MONTH, move_out_date) =DataPointDate
      GROUP BY DATE_TRUNC(MONTH, move_out_date)) b ON a.DataPointDate = b.DataPointDate) p
CROSS JOIN
  (SELECT DESCRIPTION,
          KPI_TARGET,
          REPORT_URL
   FROM DATAHUB.data_dictionary
   WHERE TABLE_NAME = 'KPI_LEASING'
     AND FIELD_NAME = 'THREE_MONTH_EVICTION_RATE') d

Union all



-- People evicted 6 months or less from move in
-- Branch 11
select 
'Leasing' as CATEGORY,
'SIX_MONTH_EVICTION_RATE' AS KPI,
P.DataPointDate PERIOD,
EvictionCountSixMonths/(select count(*) from DATAHUB_ETL.vw_property) DATAPOINT,
(select count(*) from DATAHUB_ETL.vw_property) POPULATION,


  EvictionCountSixMonths as NUMERATOR,
       (select count(*) from DATAHUB_ETL.vw_property) as DENOMINATOR,
       

d.kpi_target AS TARGET_DATA_POINT,
d.DESCRIPTION AS DATA_POINT_DESCRIPTION,    
d.REPORT_URL
from
( select a.DataPointDate,ifnull(EvictionCountSixMonths,0) EvictionCountSixMonths from
(
SELECT DATE_TRUNC(month,d.Date) DataPointDate
  FROM DATAHUB.Date d
  WHERE d.Date >= '2019-01-01' AND d.Date <= last_day (getdate())
  GROUP BY DATE_TRUNC(month,d.Date) 
  ) A
  Left outer join
  (
select 
date_trunc(month,move_out_date) DataPointDate, 
count(*) EvictionCountSixMonths
from RAW_YARDI.KL_TENANT t
inner join raw_yardi.kl_lease_history l on t.htenant = l.htenant
where move_out_reason = 'Eviction' and lease_status ='Current' 
and DATEDIFF('month',move_in_date,move_out_date ) <=6
and DATEDIFF('month',move_in_date,move_out_date ) >3
and DATE_TRUNC(month, move_out_date) =DataPointDate
group by DATE_TRUNC(month,move_out_date)
) b on a.DataPointDate = b.DataPointDate

) p
CROSS JOIN (
        SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'KPI_LEASING'
            AND FIELD_NAME = 'SIX_MONTH_EVICTION_RATE'
    ) d


union all




-- Tour to Application
-- Branch 12
SELECT 'Leasing' AS CATEGORY,
       'TOUR_TO_APP_RATIO' AS KPI,
       to_date(PERIOD) AS PERIOD,
       ApplicationCount/ShowingCount AS DATA_POINT,
       ShowingCount AS POPULATION,
       
  ApplicationCount as NUMERATOR,
      ShowingCount as DENOMINATOR,
       

       d.kpi_target AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       d.REPORT_URL AS REPORT_URL
FROM
  (SELECT to_date(coalesce(date_trunc('month', first_showing_dtm), DATE_TRUNC('month', last_showing_dtm))) PERIOD,
          count(coalesce(first_showing_dtm, last_showing_dtm)) ShowingCount,
          count(application_dtm) ApplicationCount
   from DATAHUB_ETL.VW_LEAD
   WHERE (first_showing_dtm IS NOT NULL
          OR last_showing_dtm IS NOT NULL)
   GROUP BY coalesce(date_trunc('month', first_showing_dtm), DATE_TRUNC('month', last_showing_dtm))) p
CROSS JOIN
  (SELECT DESCRIPTION,
          KPI_TARGET,
          REPORT_URL
   FROM DATAHUB.data_dictionary
   WHERE TABLE_NAME = 'KPI_LEASING'
     AND FIELD_NAME = 'TOUR_TO_APP_RATIO') d



union all

-- Branch 13
SELECT 'Leasing' AS CATEGORY,
       'TURN_SLA_COMPLIANCE' AS KPI,
       to_date(date_trunc(MONTH, p.PERIOD)) PERIOD,
       CountLessThan60Days/CountInMarketing DATA_POINT,
       CountInMarketing AS POPULATION,
              
  CountLessThan60Days as NUMERATOR,
      CountInMarketing as DENOMINATOR,
       

       d.kpi_target AS TARGET_DATA_POINT,
            d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
            d.REPORT_URL
FROM
  (SELECT b.PERIOD,
          CountLessThan60Days,
          CountInMarketing
   FROM
     (SELECT DATE_TRUNC(MONTH, master_status_Start_date) PERIOD,
             count(*) CountLessThan60Days
      FROM DATAHUB_ETL.vw_property_master_status
      WHERE master_Status = 'Stabilized Marketing'
        AND master_status_duration_days <60
      GROUP BY DATE_TRUNC(MONTH, master_status_Start_date)) A
   INNER JOIN
     (SELECT DATE_TRUNC(MONTH, master_status_Start_date) PERIOD,
             count(*) CountInMarketing
      FROM DATAHUB_ETL.vw_property_master_status
      WHERE master_Status = 'Stabilized Marketing'
      GROUP BY DATE_TRUNC(MONTH, master_status_Start_date)) B ON a.period = b.period) p
CROSS JOIN
  (SELECT DESCRIPTION,
          KPI_TARGET,
          REPORT_URL
   FROM DATAHUB.data_dictionary
   WHERE TABLE_NAME = 'KPI_LEASING'
     AND FIELD_NAME = 'INITIAL_SLA_COMPLIANCE') d 


union all

-- RENEWAL_RENTS_VS_UNDERWRITING_PERCENT
-- Branch 14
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
        RANK() OVER (PARTITION BY pu.property_id ORDER BY pu.property_id,lh.dtleasefrom ASC) AS rnk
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
WHERE lh.rnk  > 1
  AND dtleasefrom IS NOT NULL
group by CATEGORY, KPI, PERIOD, TARGET_DATA_POINT, DATA_POINT_DESCRIPTION, REPORT_URL



union all


--INITIAL_RENTS_VS_UNDERWRITING_PERCENT
-- Branch 15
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
    null AS POPOULATION,
                  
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
   group by CATEGORY, KPI, PERIOD, TARGET_DATA_POINT, DATA_POINT_DESCRIPTION, REPORT_URL


union all


-- ANNUALIZED_RESIDENT_RETENTION_PERCENT
-- Branch 16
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


union all

--KPI PROSPECT_TO_COMPELETED_APP_RATIO
-- Branch 17
SELECT     'Leasing'                          AS CATEGORY,
           'PROSPECT_TO_COMPELETED_APP_RATIO' AS KPI,
           PERIOD,
           APPLICATION_DTMCount/created_dtmCount    DATA_POINT,
           created_dtmCount AS POPULATION,
                         
  APPLICATION_DTMCount as NUMERATOR,
      created_dtmCount as DENOMINATOR,
       

           d.KPI_TARGET AS TARGET_DATA_POINT,
           d.description                       AS data_point_description,
           d.report_url
FROM       (
                SELECT   to_date(date_trunc('month',created_dtm))         period,
                         count(created_dtm) created_dtmCount,
                         count(to_date(date_trunc('month',APPLICATION_DTM))) APPLICATION_DTMCount
                FROM     DATAHUB_ETL.VW_LEAD
                WHERE    created_dtm IS NOT NULL
                GROUP BY to_date(date_trunc('month',created_dtm))
                ORDER BY to_date(date_trunc('month',created_dtm)) ) p
CROSS JOIN
           (
              SELECT description,
                     kpi_target,
                     report_url
              FROM   DATAHUB.data_dictionary
              WHERE  table_name = 'KPI_LEASING'
              AND    field_name = 'PROSPECT_TO_COMPELETED_APP_RATIO' ) d



order by CATEGORY,kpi, period ;
/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_KPI_LEASING;


