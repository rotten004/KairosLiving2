/*CHANGE*/
CREATE OR REPLACE VIEW RAW_FIVE9_ETL.VW_FIVE9_COLLECTIONS_OUTBOUND_LIST (
    YARDI_ID,
    RESIDENT_STATUS,
    PERSON_ID,
    BALANCE,
    STATE,
    FIRST_NAME,
    LAST_NAME,
    CELL,
    ROOMMATE1_CELL,
    ROOMMATE2_CELL,
    COLLECTIONS_CAMPAIGN
) AS


/*

        10.02.2025 - BO - Filtered out Do Not Call residents (KL_TENANT.DO_NOT_CALL)
                          Transposed call list, roommates are no longer their own record, but are horizonal (RM Cell 1 and 2)
                          Updated PERSON_ID to be HTENANT (will help with screenpop)
        10.03.2025 - BO - Marked residents who moved out before 9/1/2023 as "Excluded" status, so they don't get assinged a campaign
                          Updated balance to include bad debt recovery
        10.08.2025 - BO - Marked any residents who moved out more than 5 years (60 months ago) as Excluded per contact laws                          
        04.21.2026 - BO - Added more rules for DNC to make sure they are excluded, calling them out in the Balance Query. 

*/


WITH balances AS (
    SELECT
        tnt.RESIDENT_ID,
        CASE WHEN tnt.RESIDENT_STATUS = 'Past' AND tnt.KL_MOVE_OUT_DATE <= '9/01/2023' THEN 'Past - Excluded' 
             WHEN tnt.RESIDENT_STATUS = 'Past' AND  DATEDIFF(MONTH,KL_MOVE_OUT_DATE,CURRENT_DATE()) >=60 THEN 'Past - Excluded'
             WHEN IFNULL(tnt.DO_NOT_CALL,'Call') = 'DNC' THEN CONCAT(tnt.RESIDENT_STATUS,' - ',tnt.DO_NOT_CALL)
             ELSE tnt.RESIDENT_STATUS 
             END AS RESIDENT_STATUS,
        tnt.HTENANT,
        SUM(ch.CHARGE_AMOUNT) AS CHARGED,
        IFNULL(SUM(rcv.Receipts), 0) + IFNULL(SUM(rcv.Bad_Debt_Recovery), 0) AS COLLECTED,
        SUM(ch.CHARGE_AMOUNT) - IFNULL(SUM(rcv.Receipts), 0) - IFNULL(SUM(rcv.Bad_Debt_Recovery), 0)  AS BALANCE_OWED,
        IFNULL(SUM(rcv.Write_Offs), 0) AS WRITTEN_OFF
    FROM RAW_YARDI.KL_TRANSACTIONS_CHARGES ch
    LEFT JOIN RAW_YARDI.KL_TENANT tnt
        ON tnt.HTENANT = ch.HTENANT
    LEFT JOIN (
        SELECT
            CHARGE_ID,
            SUM(CASE WHEN TRANSACTION_TYPE <> 'Write Off' THEN RECEIPT_AMOUNT END) AS Receipts,
            SUM(CASE WHEN TRANSACTION_TYPE = 'Write Off'  THEN RECEIPT_AMOUNT END) AS Write_Offs,
            SUM(CASE WHEN CHARGE_CODE IN('bdrecov ','bdrecov2') THEN RECEIPT_AMOUNT END) AS Bad_Debt_Recovery, /*this is represented in recipts, but need to offset the charge*/
            
        FROM RAW_YARDI.KL_TRANSACTIONS_RECEIPTS
        GROUP BY CHARGE_ID
    ) rcv
        ON rcv.CHARGE_ID = ch.CHARGE_ID
    WHERE ch.TRANSACTION_TYPE <> 'Write Off'                      -- Exclude charges written off
      AND ch.CHARGE_POST_MONTH <= CURRENT_DATE()                  -- Exclude not-due charges
      AND TRIM(ch.CHARGE_CODE) NOT IN ('haprenth')                -- Exclude HAP portion
      AND IFNULL(tnt.DO_NOT_CALL,'Call') <> 'DNC'  
    GROUP BY tnt.RESIDENT_ID, tnt.RESIDENT_STATUS, tnt.HTENANT, tnt.KL_MOVE_OUT_DATE,tnt.DO_NOT_CALL
),

details AS (

WITH roommates_ranked AS (
    SELECT
        r.RESIDENT_ID,
        r.CELL,
        r.HTENANT,
        ROW_NUMBER() OVER (PARTITION BY r.RESIDENT_ID ORDER BY r.HTENANT) AS rn
    FROM RAW_YARDI.KL_ROOMMATES r
    JOIN RAW_YARDI.KL_TENANT klt ON klt.HTENANT = r.HTENANT
    WHERE r.resident_type = 'Roommate'
)
    

    SELECT
        r.RESIDENT_ID,
        r.HTENANT AS PERSON_ID,
        r.YARDI_ID,
        r.CELL,
        fr.CELL  AS ROOMMATE1_CELL,
        sr.CELL  AS ROOMMATE2_CELL,
        r.FIRST_NAME,
        r.LAST_NAME,
        p.ADDRESS,
        p.CITY,
        p.STATE,
        p.ZIPCODE
    FROM RAW_YARDI.KL_ROOMMATES r
    JOIN RAW_YARDI.KL_TENANT KLT ON KLT.HTENANT = r.htenant
    JOIN RAW_YARDI.KL_PROPERTY p
        ON r.HPROPERTY = p.HPROPERTY
    LEFT JOIN roommates_ranked fr
        ON fr.RESIDENT_ID = r.RESIDENT_ID
       AND fr.rn = 1
    LEFT JOIN roommates_ranked sr
        ON sr.RESIDENT_ID = r.RESIDENT_ID
       AND sr.rn = 2
    WHERE r.Resident_TYPE = 'Resident'
    ORDER BY r.RESIDENT_ID DESC
),

memo AS (
    SELECT
        m.HFILERCD,
        m.STEXT,
        m.UDATE,
        m.SACTIVITY,
        m.SRESULT
    FROM RAW_YARDI.MEMO m
    INNER JOIN (
        SELECT
            MAX(HMY) AS M1HMY,
            HFILERCD
        FROM RAW_YARDI.MEMO m1
        LEFT JOIN RAW_YARDI.KL_MEMO_MAP map
            ON map.MEMO_TYPE = 'Tenant'
           AND m1.SACTIVITY = map.MEMO
        WHERE m1.IFILETYPE = 1
          AND map.KL_TEAM = 'Collections'
        GROUP BY HFILERCD
    ) collect_memo
        ON m.HMY = collect_memo.M1HMY
),

residents AS (
    SELECT
        bal.RESIDENT_ID AS YARDI_ID,
        bal.RESIDENT_STATUS,
        det.PERSON_ID,
        bal.BALANCE_OWED AS BALANCE,
        det.STATE,
        det.FIRST_NAME,
        det.LAST_NAME,
        det.CELL,
        det.ROOMMATE1_CELL,
        det.ROOMMATE2_CELL,
        mem.SACTIVITY,
        CASE
            WHEN bal.RESIDENT_STATUS = 'Current' AND bal.BALANCE_OWED >= 550 THEN 'CURRENT_LARGE_BALANCE'
            WHEN bal.RESIDENT_STATUS = 'Current' AND bal.BALANCE_OWED >= 50  AND bal.BALANCE_OWED < 550 THEN 'CURRENT_SMALL_BALANCE'
            WHEN bal.RESIDENT_STATUS = 'Eviction' AND bal.BALANCE_OWED >= 100 THEN 'EVICTION'
            WHEN bal.RESIDENT_STATUS = 'Notice'   AND bal.BALANCE_OWED >= 100 THEN 'NOTICE'
            WHEN bal.RESIDENT_STATUS = 'Past'     AND bal.BALANCE_OWED >= 100 AND mem.SACTIVITY NOT LIKE 'Hunter Warfield' THEN 'PAST'
            ELSE NULL
        END AS CAMPAIGN_NAME,
        CASE
            WHEN det.STATE IN ('TX','AR','IL')           THEN 'Mon'
            WHEN det.STATE IN ('LA','IN','IA')           THEN 'Tue'
            WHEN det.STATE IN ('GA','SC','NC')           THEN 'Wed'
            WHEN det.STATE IN ('AL','FL','MS','MO')      THEN 'Thu'
            WHEN det.STATE IN ('OK','AR','TN','OH')      THEN 'Fri'
            ELSE NULL
        END AS CAMPAIGN_DAY_OF_WEEK
    FROM balances bal
    JOIN details  det ON bal.RESIDENT_ID = det.RESIDENT_ID
    JOIN memo     mem ON mem.HFILERCD     = bal.HTENANT
),

campaign_schedule AS (
    SELECT 1  AS DAY_OF_MONTH, 'PAST'                  AS CAMPAIGN_NAME UNION ALL
    SELECT 1 , 'NOTICE'             UNION ALL
    SELECT 2 , 'PAST'               UNION ALL
    SELECT 2 , 'NOTICE'             UNION ALL
    SELECT 3 , 'PAST'               UNION ALL
    SELECT 3 , 'NOTICE'             UNION ALL
    SELECT 4 , 'PAST'               UNION ALL
    SELECT 4 , 'NOTICE'             UNION ALL
    SELECT 5 , 'PAST'               UNION ALL
    SELECT 5 , 'NOTICE'             UNION ALL
    SELECT 6 , 'PAST'               UNION ALL
    SELECT 6 , 'NOTICE'             UNION ALL
    SELECT 6 , 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 7 , 'PAST'               UNION ALL
    SELECT 7 , 'CURRENT_SMALL_BALANCE' UNION ALL
    SELECT 7 , 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 8 , 'PAST'               UNION ALL
    SELECT 8 , 'CURRENT_SMALL_BALANCE' UNION ALL
    SELECT 8 , 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 9 , 'PAST'               UNION ALL
    SELECT 9 , 'CURRENT_SMALL_BALANCE' UNION ALL
    SELECT 9 , 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 10, 'PAST'               UNION ALL
    SELECT 10, 'CURRENT_SMALL_BALANCE' UNION ALL
    SELECT 10, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 11, 'CURRENT_SMALL_BALANCE' UNION ALL
    SELECT 11, 'NOTICE'             UNION ALL
    SELECT 11, 'PAST'               UNION ALL
    SELECT 12, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 12, 'PAST'               UNION ALL
    SELECT 12, 'NOTICE'             UNION ALL
    SELECT 13, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 13, 'NOTICE'             UNION ALL
    SELECT 13, 'PAST'               UNION ALL
    SELECT 14, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 14, 'PAST'               UNION ALL
    SELECT 14, 'NOTICE'             UNION ALL
    SELECT 15, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 15, 'NOTICE'             UNION ALL
    SELECT 15, 'PAST'               UNION ALL
    SELECT 16, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 16, 'PAST'               UNION ALL
    SELECT 16, 'NOTICE'             UNION ALL
    SELECT 17, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 17, 'NOTICE'             UNION ALL
    SELECT 17, 'PAST'               UNION ALL
    SELECT 18, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 18, 'PAST'               UNION ALL
    SELECT 18, 'NOTICE'             UNION ALL
    SELECT 19, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 19, 'NOTICE'             UNION ALL
    SELECT 19, 'PAST'               UNION ALL
    SELECT 20, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 20, 'PAST'               UNION ALL
    SELECT 20, 'NOTICE'             UNION ALL
    SELECT 21, 'EVICTION'           UNION ALL
    SELECT 21, 'PAST'               UNION ALL
    SELECT 21, 'CURRENT_SMALL_BALANCE' UNION ALL
    SELECT 21, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 22, 'EVICTION'           UNION ALL
    SELECT 22, 'PAST'               UNION ALL
    SELECT 22, 'CURRENT_SMALL_BALANCE' UNION ALL
    SELECT 22, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 23, 'EVICTION'           UNION ALL
    SELECT 23, 'PAST'               UNION ALL
    SELECT 23, 'CURRENT_SMALL_BALANCE' UNION ALL
    SELECT 23, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 24, 'EVICTION'           UNION ALL
    SELECT 24, 'PAST'               UNION ALL
    SELECT 24, 'CURRENT_SMALL_BALANCE' UNION ALL
    SELECT 24, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 25, 'EVICTION'           UNION ALL
    SELECT 25, 'PAST'               UNION ALL
    SELECT 25, 'CURRENT_SMALL_BALANCE' UNION ALL
    SELECT 25, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 26, 'EVICTION'           UNION ALL
    SELECT 26, 'PAST'               UNION ALL
    SELECT 26, 'CURRENT_SMALL_BALANCE' UNION ALL
    SELECT 26, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 27, 'EVICTION'           UNION ALL
    SELECT 27, 'PAST'               UNION ALL
    SELECT 27, 'CURRENT_SMALL_BALANCE' UNION ALL
    SELECT 27, 'CURRENT_LARGE_BALANCE' UNION ALL
    SELECT 28, 'EVICTION'           UNION ALL
    SELECT 28, 'PAST'               UNION ALL
    SELECT 28, 'CURRENT_SMALL_BALANCE' UNION ALL
    SELECT 29, 'EVICTION'           UNION ALL
    SELECT 29, 'PAST'               UNION ALL
    SELECT 29, 'CURRENT_SMALL_BALANCE' UNION ALL
    SELECT 30, 'EVICTION'           UNION ALL
    SELECT 30, 'PAST'               UNION ALL
    SELECT 30, 'CURRENT_SMALL_BALANCE' UNION ALL
    SELECT 31, 'EVICTION'           UNION ALL
    SELECT 31, 'PAST'               UNION ALL
    SELECT 31, 'CURRENT_SMALL_BALANCE'
),

full_list AS (
    SELECT
        r.*,
        DAYOFMONTH(CURRENT_DATE()) AS day_of_month,
        DAYNAME(CURRENT_DATE())    AS day_of_week,
        cs.day_of_month            AS cs_dom
    FROM residents r
    LEFT JOIN campaign_schedule cs
        ON r.CAMPAIGN_NAME = cs.CAMPAIGN_NAME
       AND cs.day_of_month = DAYOFMONTH(CURRENT_DATE())
    -- Need logic that only populates campaign when both day-of-week and day-of-month match.
)

SELECT DISTINCT
    yardi_id,
    resident_status,
    person_id,
    balance,
    state,
    first_name,
    last_name,
    cell,
    roommate1_cell,
    roommate2_cell,
    CASE
        WHEN campaign_name IS NOT NULL
         AND day_of_week = campaign_day_of_week
         AND cs_dom IS NOT NULL
        THEN campaign_name
        ELSE NULL
    END AS collections_campaign
FROM full_list
WHERE cell IS NOT NULL
ORDER BY 1
;


/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_FIVE9_ETL.VW_FIVE9_COLLECTIONS_OUTBOUND_LIST;