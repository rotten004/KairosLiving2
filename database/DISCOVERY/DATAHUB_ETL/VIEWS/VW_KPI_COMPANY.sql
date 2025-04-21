/*CHANGE*/
CREATE OR REPLACE VIEW DATAHUB_ETL.VW_KPI_COMPANY
AS 

-- COLLECTION_PERCENT (Total Charges)
SELECT 
    'COLLECTIONS' AS CATEGORY,
    'COLLECTION_PERCENT' AS KPI,
    TO_DATE(c.CHARGE_POST_MONTH) AS PERIOD,
    (SUM_RECEIPT_AMOUNT / SUM_CHARGE_AMOUNT) AS DATA_POINT,
    d.KPI_TARGET AS TARGET_DATA_POINT,      
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,    
    d.REPORT_URL
FROM (
        SELECT CHARGE_POST_MONTH, SUM(CHARGE_AMOUNT) AS SUM_CHARGE_AMOUNT
        FROM RAW_YARDI.KL_TRANSACTIONS_CHARGES tc
            INNER JOIN RAW_YARDI.KL_PROPERTY p
                ON tc.HPROPERTY = p.HPROPERTY
            INNER JOIN (
                SELECT
                    CHARGTYP.SCODE AS CHARGE_CODE,
                    CASE WHEN KL_ACCOUNT_MAP.Financials_Subcategory = 'Base Rental Income' THEN 'Recurring Base Charges' 
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory = 'Additional Rent' THEN 'Recurring Additional Charges'
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory IN ('Other Income','Early Termination Rent','Owner Ancillary Income','Manager Ancillary Income') THEN 'Other Charges and Fees'
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory IN ('Manager Ancillary Utility Chargeback Income','Owner Ancillary Utility Chargeback Income','Damages Income') THEN 'Chargebacks'
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory IN ('Rent Adjustments and Credits') THEN KL_ACCOUNT_MAP.Financials_Subcategory
                		  ELSE KL_ACCOUNT_MAP.Financials_Category END AS CHARGETYPE
                FROM RAW_YARDI.CHARGTYP
                    LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP 
                        ON KL_ACCOUNT_MAP.hAcct = CHARGTYP.HCHARGEBACKACCT
                WHERE RTRIM(CHARGETYPE) NOT IN ('Deferred Revenue', 'Deposit', 'Management Income', 'Prepaid Income', 'Rent Adjustments and Credits', 'Suspense')
            ) ct ON tc.CHARGE_CODE = ct.CHARGE_CODE                             
        WHERE LEFT(p.YARDI_ID, 1) = 'h'
            AND RTRIM(tc.TRANSACTION_TYPE) NOT IN ('Write Off', 'Bad Debt Recovery')
        GROUP BY CHARGE_POST_MONTH
    ) c
    LEFT OUTER JOIN (
        SELECT tr.CHARGE_POST_MONTH, SUM(RECEIPT_AMOUNT) AS SUM_RECEIPT_AMOUNT 
        FROM RAW_YARDI.KL_TRANSACTIONS_RECEIPTS tr
            INNER JOIN RAW_YARDI.KL_TRANSACTIONS_CHARGES tc
                ON tr.CHARGE_ID = tc.CHARGE_ID
            INNER JOIN RAW_YARDI.KL_PROPERTY p
                ON tr.HPROPERTY = p.HPROPERTY
            INNER JOIN (
                SELECT
                    CHARGTYP.SCODE AS CHARGE_CODE,
                    CASE WHEN KL_ACCOUNT_MAP.Financials_Subcategory = 'Base Rental Income' THEN 'Recurring Base Charges' 
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory = 'Additional Rent' THEN 'Recurring Additional Charges'
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory IN ('Other Income','Early Termination Rent','Owner Ancillary Income','Manager Ancillary Income') THEN 'Other Charges and Fees'
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory IN ('Manager Ancillary Utility Chargeback Income','Owner Ancillary Utility Chargeback Income','Damages Income') THEN 'Chargebacks'
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory IN ('Rent Adjustments and Credits') THEN KL_ACCOUNT_MAP.Financials_Subcategory
                		  ELSE KL_ACCOUNT_MAP.Financials_Category END AS CHARGETYPE
                FROM RAW_YARDI.CHARGTYP
                    LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP 
                        ON KL_ACCOUNT_MAP.hAcct = CHARGTYP.HCHARGEBACKACCT
                WHERE RTRIM(CHARGETYPE) NOT IN ('Deferred Revenue', 'Deposit', 'Management Income', 'Prepaid Income', 'Rent Adjustments and Credits', 'Suspense')
            ) ct ON tr.CHARGE_CODE = ct.CHARGE_CODE                             
        WHERE LEFT(p.YARDI_ID, 1) = 'h'
            AND RTRIM(tr.TRANSACTION_TYPE) NOT IN ('Write Off', 'Bad Debt Recovery')
            --AND RTRIM(tr.CHARGE_CODE) NOT IN ('bdrecov', 'bdrecov2')
        GROUP BY tr.CHARGE_POST_MONTH
    ) r
        ON c.CHARGE_POST_MONTH = r.CHARGE_POST_MONTH
    CROSS JOIN (
        SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'KPI_COMPANY'
            AND FIELD_NAME = 'COLLECTION_PERCENT'    
    ) d

UNION

-- BASE_RENT_COLLECTION_PERCENT (Recurring Charges)
SELECT 
    'COLLECTIONS' AS CATEGORY,
    'BASE_RENT_COLLECTION_PERCENT' AS KPI,
    TO_DATE(c.CHARGE_POST_MONTH) AS PERIOD,
    (SUM_RECEIPT_AMOUNT / SUM_CHARGE_AMOUNT) AS DATA_POINT,
    d.KPI_TARGET AS TARGET_DATA_POINT,      
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,    
    d.REPORT_URL
FROM (
        SELECT CHARGE_POST_MONTH, SUM(CHARGE_AMOUNT) AS SUM_CHARGE_AMOUNT
        FROM RAW_YARDI.KL_TRANSACTIONS_CHARGES tc
            INNER JOIN RAW_YARDI.KL_PROPERTY p
                ON tc.HPROPERTY = p.HPROPERTY
            INNER JOIN (
                SELECT
                    CHARGTYP.SCODE AS CHARGE_CODE,
                    CASE WHEN KL_ACCOUNT_MAP.Financials_Subcategory = 'Base Rental Income' THEN 'Recurring Base Charges' 
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory = 'Additional Rent' THEN 'Recurring Additional Charges'
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory IN ('Other Income','Early Termination Rent','Owner Ancillary Income','Manager Ancillary Income') THEN 'Other Charges and Fees'
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory IN ('Manager Ancillary Utility Chargeback Income','Owner Ancillary Utility Chargeback Income','Damages Income') THEN 'Chargebacks'
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory IN ('Rent Adjustments and Credits') THEN KL_ACCOUNT_MAP.Financials_Subcategory
                		  ELSE KL_ACCOUNT_MAP.Financials_Category END AS CHARGETYPE
                FROM RAW_YARDI.CHARGTYP
                    LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP 
                        ON KL_ACCOUNT_MAP.hAcct = CHARGTYP.HCHARGEBACKACCT
                WHERE RTRIM(CHARGETYPE) NOT IN ('Deferred Revenue', 'Deposit', 'Management Income', 'Prepaid Income', 'Rent Adjustments and Credits', 'Suspense')
            ) ct ON tc.CHARGE_CODE = ct.CHARGE_CODE                             
        WHERE LEFT(p.YARDI_ID, 1) = 'h'
            AND RTRIM(tc.TRANSACTION_TYPE) NOT IN ('Write Off', 'Bad Debt Recovery')
            AND RTRIM(ct.CHARGETYPE) = 'Recurring Base Charges'
            --AND RTRIM(tc.CHARGE_CODE) = 'rent'
        GROUP BY CHARGE_POST_MONTH
    ) c
    LEFT OUTER JOIN (
        SELECT tr.CHARGE_POST_MONTH, SUM(RECEIPT_AMOUNT) AS SUM_RECEIPT_AMOUNT 
        FROM RAW_YARDI.KL_TRANSACTIONS_RECEIPTS tr
            INNER JOIN RAW_YARDI.KL_TRANSACTIONS_CHARGES tc
                ON tr.CHARGE_ID = tc.CHARGE_ID
            INNER JOIN RAW_YARDI.KL_PROPERTY p
                ON tr.HPROPERTY = p.HPROPERTY
            INNER JOIN (
                SELECT
                    CHARGTYP.SCODE AS CHARGE_CODE,
                    CASE WHEN KL_ACCOUNT_MAP.Financials_Subcategory = 'Base Rental Income' THEN 'Recurring Base Charges' 
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory = 'Additional Rent' THEN 'Recurring Additional Charges'
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory IN ('Other Income','Early Termination Rent','Owner Ancillary Income','Manager Ancillary Income') THEN 'Other Charges and Fees'
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory IN ('Manager Ancillary Utility Chargeback Income','Owner Ancillary Utility Chargeback Income','Damages Income') THEN 'Chargebacks'
                		  WHEN KL_ACCOUNT_MAP.Financials_Subcategory IN ('Rent Adjustments and Credits') THEN KL_ACCOUNT_MAP.Financials_Subcategory
                		  ELSE KL_ACCOUNT_MAP.Financials_Category END AS CHARGETYPE
                FROM RAW_YARDI.CHARGTYP
                    LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP 
                        ON KL_ACCOUNT_MAP.hAcct = CHARGTYP.HCHARGEBACKACCT
                WHERE RTRIM(CHARGETYPE) NOT IN ('Deferred Revenue', 'Deposit', 'Management Income', 'Prepaid Income', 'Rent Adjustments and Credits', 'Suspense')
            ) ct ON tr.CHARGE_CODE = ct.CHARGE_CODE                             
        WHERE LEFT(p.YARDI_ID, 1) = 'h'
            AND RTRIM(tr.TRANSACTION_TYPE) NOT IN ('Write Off', 'Bad Debt Recovery')
            AND RTRIM(ct.CHARGETYPE) = 'Recurring Base Charges'
            --AND RTRIM(tc.CHARGE_CODE) = 'rent'
            --AND RTRIM(tr.CHARGE_CODE) NOT IN ('bdrecov', 'bdrecov2')
        GROUP BY tr.CHARGE_POST_MONTH
    ) r
        ON c.CHARGE_POST_MONTH = r.CHARGE_POST_MONTH
    CROSS JOIN (
        SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'KPI_COMPANY'
            AND FIELD_NAME = 'BASE_RENT_COLLECTION_PERCENT'
    ) d

UNION

-- HOMES_UNDER_MANAGEMENT (Total)
SELECT
    'ACQUISITIONS' AS CATEGORY,
    'HOMES_UNDER_MANAGEMENT' AS KPI,
    TO_DATE(CONCAT(p.PERIOD, '-01')) AS PERIOD,
    SUM(HOMES_ACQUIRED) OVER (ORDER BY PERIOD ASC) AS DATA_POINT,
    NVL(d.KPI_TARGET, 'N/A') AS TARGET_DATA_POINT,
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,    
    d.REPORT_URL
FROM (
        SELECT 
            LEFT(ACQUISITION_DATE, 7) AS PERIOD,
            COUNT(*) AS HOMES_ACQUIRED
        FROM RAW_YARDI.KL_PROPERTY 
        WHERE LEFT(YARDI_ID, 1) = 'h'
            AND ACQUISITION_DATE IS NOT NULL
        GROUP BY PERIOD    
    ) p
    CROSS JOIN (
        SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'KPI_COMPANY'
            AND FIELD_NAME = 'HOMES_UNDER_MANAGEMENT'
    ) d

UNION

-- NUMBER_OF_UNITS_ACQUIRED_PER_MONTH 
SELECT
    'ACQUISITIONS' AS CATEGORY,
    'NUMBER_OF_UNITS_ACQUIRED_PER_MONTH' AS KPI,
    TO_DATE(CONCAT(LEFT(p.ACQUISITION_DATE, 7), '-01')) AS PERIOD,
    COUNT(*) AS DATA_POINT,
    d.KPI_TARGET AS TARGET_DATA_POINT,        
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,    
    d.REPORT_URL
FROM RAW_YARDI.KL_PROPERTY p
    CROSS JOIN (
        SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'KPI_COMPANY'
            AND FIELD_NAME = 'NUMBER_OF_UNITS_ACQUIRED_PER_MONTH'
    ) d
WHERE LEFT(p.YARDI_ID, 1) = 'h'
    AND p.ACQUISITION_DATE IS NOT NULL
GROUP BY PERIOD, d.KPI_TARGET, d.DESCRIPTION, d.REPORT_URL

UNION

-- LEASE_SIGNING_PER_MONTH
SELECT
    'LEASING' AS CATEGORY,
    'LEASE_SIGNING_PER_MONTH' AS KPI,
    TO_DATE(CONCAT(LEFT(lh.LEASE_SIGN_DATE, 7), '-01')) AS PERIOD,
    COUNT(*) AS DATA_POINT,
    d.KPI_TARGET AS TARGET_DATA_POINT, 
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,    
    d.REPORT_URL
FROM RAW_YARDI.KL_LEASE_HISTORY lh
    CROSS JOIN (
        SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'KPI_COMPANY'
            AND FIELD_NAME = 'LEASE_SIGNING_PER_MONTH'
    ) d    
GROUP BY PERIOD, d.KPI_TARGET, d.DESCRIPTION, d.REPORT_URL

UNION

-- AVERAGE_DAYS_VACANT
SELECT
    'OCCUPANCY' AS CATEGORY,
    'AVERAGE_DAYS_VACANT' AS KPI,
    TO_DATE(CONCAT(LEFT(NVL(vc.VACANCY_END_DATE, GETDATE()), 7), '-01')) AS PERIOD,
    AVG(
    	CASE --WHEN Vacancy_Type = 'Occupied Acquisition' THEN NULL 	
    	WHEN Vacancy_End_Date IS NOT NULL THEN DATEDIFF(DAY,Vacancy_Date, Vacancy_End_Date) 
    	ELSE DATEDIFF(DAY,Vacancy_Date, GETDATE()) 
    	END   
    ) AS DATA_POINT,
    d.KPI_TARGET AS TARGET_DATA_POINT, 
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION, 
    d.REPORT_URL
FROM RAW_YARDI.KL_VACANCY_CYCLE vc
    CROSS JOIN (
        SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'KPI_COMPANY'
            AND FIELD_NAME = 'AVERAGE_DAYS_VACANT'
    ) d  
WHERE Vacancy_Type <> 'Occupied Acquisition'
GROUP BY PERIOD, TARGET_DATA_POINT, DATA_POINT_DESCRIPTION, REPORT_URL

UNION

-- OCCUPANCY_PERCENT (calculated as physical daily occupancy)
SELECT 
    'OCCUPANCY' AS CATEGORY,
    'OCCUPANCY_PERCENT' AS KPI,
    do.FIRST_DAY_OF_MONTH AS PERIOD,
    (SUM(DAYS_IN_MONTH) - SUM(NVL(DAYS_VACANT_IN_MONTH, 0))) / SUM(DAYS_IN_MONTH) AS DATA_POINT,
    d.KPI_TARGET AS TARGET_DATA_POINT,          
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,    
    d.REPORT_URL    
FROM (
    -- find days we owned by month
    SELECT 
        p.YARDI_ID, 
        FIRST_DAY_OF_MONTH, 
        --d.DAYS_IN_MONTH,
        COUNT(p.YARDI_ID) AS DAYS_IN_MONTH
    FROM (
        SELECT YARDI_ID, ACQUISITION_DATE
        FROM RAW_YARDI.KL_PROPERTY
        WHERE LEFT(YARDI_ID, 1) = 'h'
            AND ACQUISITION_DATE IS NOT NULL
        ) p
        CROSS JOIN (
            SELECT DT, FIRST_DAY_OF_MONTH, DAYS_IN_MONTH
            FROM DM.DIM_DATE
            WHERE DT <= GETDATE()
        ) d
    WHERE p.ACQUISITION_DATE <= d.DT 
    GROUP BY p.YARDI_ID, 
        FIRST_DAY_OF_MONTH, 
        d.DAYS_IN_MONTH
) do
LEFT OUTER JOIN (
    -- find vacant days by month
    SELECT 
        YARDI_ID, 
        d.FIRST_DAY_OF_MONTH,
        COUNT(*) AS DAYS_VACANT_IN_MONTH
    FROM RAW_YARDI.KL_VACANCY_CYCLE vc
        INNER JOIN DM.DIM_DATE d
            ON vc.VACANCY_DATE <= d.DT
                AND NVL(vc.VACANCY_END_DATE, GETDATE()) > d.DT
    WHERE 
            --DAYS_VACANT
            CASE --WHEN Vacancy_Type = 'Occupied Acquisition' THEN NULL 	
            WHEN VACANCY_END_DATE IS NOT NULL THEN DATEDIFF(DAY, VACANCY_DATE, VACANCY_END_DATE) 
            ELSE DATEDIFF(DAY, VACANCY_DATE, GETDATE()) 
            END <> 0
    GROUP BY YARDI_ID, d.FIRST_DAY_OF_MONTH
) dv ON do.YARDI_ID = dv.YARDI_ID AND do.FIRST_DAY_OF_MONTH = dv.FIRST_DAY_OF_MONTH
    CROSS JOIN (
        SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'KPI_COMPANY'
            AND FIELD_NAME = 'PHYSICAL_OCCUPANCY_PERCENT'
    ) d
WHERE LEFT(do.YARDI_ID, 1) = 'h'
GROUP BY PERIOD, TARGET_DATA_POINT, DATA_POINT_DESCRIPTION, REPORT_URL

UNION

-- STABILIZED_OCCUPANCY_PERCENT (calculated as stabilized daily occupancy)
SELECT 
    'OCCUPANCY' AS CATEGORY,
    'STABILIZED_OCCUPANCY_PERCENT' AS KPI,
    do.FIRST_DAY_OF_MONTH AS PERIOD,
    (SUM(DAYS_IN_MONTH) - SUM(NVL(DAYS_VACANT_IN_MONTH, 0))) / SUM(DAYS_IN_MONTH) AS DATA_POINT,
    d.KPI_TARGET AS TARGET_DATA_POINT,         
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,    
    d.REPORT_URL     
FROM (
    -- find days we owned by month
    SELECT 
        p.YARDI_ID, 
        FIRST_DAY_OF_MONTH, 
        --d.DAYS_IN_MONTH,
        COUNT(p.YARDI_ID) AS DAYS_IN_MONTH
    FROM (
        SELECT YARDI_ID, ACQUISITION_DATE, STABILIZATION_DATE
        FROM RAW_YARDI.KL_PROPERTY
        WHERE LEFT(YARDI_ID, 1) = 'h'
            AND ACQUISITION_DATE IS NOT NULL
            AND STABILIZATION_DATE IS NOT NULL
        ) p
        CROSS JOIN (
            SELECT DT, FIRST_DAY_OF_MONTH, DAYS_IN_MONTH
            FROM DM.DIM_DATE
            WHERE DT <= GETDATE()
        ) d
    WHERE p.ACQUISITION_DATE <= d.DT 
        AND p.STABILIZATION_DATE <= d.DT 
    GROUP BY p.YARDI_ID, 
        FIRST_DAY_OF_MONTH, 
        d.DAYS_IN_MONTH
) do
LEFT OUTER JOIN (
    -- find vacant days by month
    SELECT 
        YARDI_ID, 
        d.FIRST_DAY_OF_MONTH,
        COUNT(*) AS DAYS_VACANT_IN_MONTH
    FROM RAW_YARDI.KL_VACANCY_CYCLE vc
        INNER JOIN DM.DIM_DATE d
            ON vc.VACANCY_DATE <= d.DT
                AND NVL(vc.VACANCY_END_DATE, GETDATE()) > d.DT
    WHERE 
            --Vacating_Resident_Type = 'Organic' AND
            --DAYS_VACANT
            CASE --WHEN Vacancy_Type = 'Occupied Acquisition' THEN NULL 	
            WHEN VACANCY_END_DATE IS NOT NULL THEN DATEDIFF(DAY, VACANCY_DATE, VACANCY_END_DATE) 
            ELSE DATEDIFF(DAY, VACANCY_DATE, GETDATE()) 
            END <> 0
    GROUP BY YARDI_ID, d.FIRST_DAY_OF_MONTH
) dv ON do.YARDI_ID = dv.YARDI_ID AND do.FIRST_DAY_OF_MONTH = dv.FIRST_DAY_OF_MONTH
    CROSS JOIN (
        SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'KPI_COMPANY'
            AND FIELD_NAME = 'STABILIZED_OCCUPANCY_PERCENT'
    ) d
WHERE LEFT(do.YARDI_ID, 1) = 'h'
GROUP BY PERIOD, TARGET_DATA_POINT, DATA_POINT_DESCRIPTION, REPORT_URL

UNION

---RENEWAL_RENT_GROWTH_PERCENT
SELECT 
    'LEASING' AS CATEGORY,
    'RENEWAL_RENT_GROWTH_PERCENT' AS KPI,
    TO_DATE(CONCAT(LEFT(l.lease_start_date, 7), '-01')) AS PERIOD,
    AVG(1 - (s.monthly_rent_charged / l_next.next_lease_amount)) * 100 AS DATA_POINT, 
    d.KPI_TARGET AS TARGET_DATA_POINT,
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    d.REPORT_URL
FROM datahub.lease l
INNER JOIN datahub.lease_segment s ON l.lease_Id = s.lease_id
INNER JOIN (
    SELECT 
        l.property_id,
        l.lease_Id,
        s.monthly_rent_charged,
        l.lease_start_date,
        LAG(s.monthly_rent_charged, -1, 0) OVER (
            PARTITION BY yardi_property_code 
            ORDER BY l.property_id, l.lease_start_date
        ) AS next_lease_amount
    FROM datahub.lease l
    INNER JOIN datahub.lease_segment s ON l.lease_Id = s.lease_id
) l_next 
ON l.property_id = l_next.property_id AND l.lease_Id = l_next.lease_Id
LEFT JOIN (
    SELECT 
        DESCRIPTION,
        KPI_TARGET,
        REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_COMPANY'
        AND FIELD_NAME = 'RENEWAL_RENT_GROWTH_PERCENT'
) d ON 1 = 1
WHERE l_next.next_lease_amount > 0
GROUP BY PERIOD,
 d.KPI_TARGET, d.DESCRIPTION, d.REPORT_URL

UNION

-- ANNUALIZED_RESIDENT_RETENTION_PERCENT
SELECT 
    'LEASING' AS CATEGORY,
    'ANNUALIZED_RESIDENT_RETENTION_PERCENT' AS KPI,
    TO_DATE(TO_CHAR(DATE_FROM_PARTS(YR, MN, 1))) AS PERIOD,
    (1 - ((Move_outs * 12.0) / NULLIF(StablizedCount, 0))) * 100 AS DATA_POINT,
    dd.KPI_TARGET AS TARGET_DATA_POINT,
    dd.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    dd.REPORT_URL
FROM (
    SELECT 
        COUNT(DISTINCT lease.resident_id) AS Move_outs,
        YEAR(DATEADD(DAY, 1, lease.move_out_date)) AS YR,
        MONTH(DATEADD(DAY, 1, lease.move_out_date)) AS MN
    FROM DATAHUB.lease 
    WHERE lease.resident_status = 'Past'
    GROUP BY YEAR(DATEADD(DAY, 1, lease.move_out_date)),
             MONTH(DATEADD(DAY, 1, lease.move_out_date))
) AS Moveouts

INNER JOIN (
    SELECT 
        SLY, SLM, COUNT(*) AS StablizedCount
    FROM (
        SELECT DISTINCT 
            property_id,
            YEAR(date.date) AS SLY,
            MONTH(date.date) AS SLM
        FROM DATAHUB.date
        CROSS JOIN DATAHUB.property_master_status
        WHERE master_status IN ('Stabilized Leased', 'Other Leased')
          AND (
              (master_status_start_date < LAST_DAY(date.date)
               AND (master_status_end_date >= LAST_DAY(date.date) OR master_status_end_date IS NULL))
              OR
              (master_status_start_date = LAST_DAY(date.date)
               AND (master_status_end_date >= LAST_DAY(date.date) OR master_status_end_date IS NULL))
          )
          AND date.date < LAST_DAY(CURRENT_DATE)
    ) AS InnerStablized
    GROUP BY SLY, SLM
) AS StablizedData
ON Moveouts.YR = StablizedData.SLY AND Moveouts.MN = StablizedData.SLM

LEFT JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_COMPANY' AND FIELD_NAME = 'ANNUALIZED_RESIDENT_RETENTION_PERCENT'
) dd ON 1=1

UNION

-- MONTHLY_RESIDENT_RETENTION_PERCENT
SELECT 
    'LEASING' AS CATEGORY,
    'MONTHLY_RESIDENT_RETENTION_PERCENT' AS KPI,
    TO_DATE(TO_CHAR(DATE_FROM_PARTS(YR, MN, 1))) AS PERIOD,
    (1 - (Move_outs / NULLIF(StablizedCount, 0))) * 100 AS DATA_POINT,
    dd.KPI_TARGET AS TARGET_DATA_POINT,
    dd.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    dd.REPORT_URL
FROM (
    SELECT 
        COUNT(DISTINCT lease.resident_id) AS Move_outs,
        YEAR(DATEADD(DAY, 1, lease.move_out_date)) AS YR,
        MONTH(DATEADD(DAY, 1, lease.move_out_date)) AS MN
    FROM DATAHUB.lease 
    WHERE lease.resident_status = 'Past'
    GROUP BY YEAR(DATEADD(DAY, 1, lease.move_out_date)),
             MONTH(DATEADD(DAY, 1, lease.move_out_date))
) AS Moveouts

INNER JOIN (
    SELECT 
        SLY, SLM, COUNT(*) AS StablizedCount
    FROM (
        SELECT DISTINCT 
            property_id,
            YEAR(date.date) AS SLY,
            MONTH(date.date) AS SLM
        FROM DATAHUB.date
        CROSS JOIN DATAHUB.property_master_status
        WHERE master_status IN ('Stabilized Leased', 'Other Leased')
          AND (
              (master_status_start_date < LAST_DAY(date.date)
               AND (master_status_end_date >= LAST_DAY(date.date) OR master_status_end_date IS NULL))
              OR
              (master_status_start_date = LAST_DAY(date.date)
               AND (master_status_end_date >= LAST_DAY(date.date) OR master_status_end_date IS NULL))
          )
          AND date.date < LAST_DAY(CURRENT_DATE)
    ) AS InnerStablized
    GROUP BY SLY, SLM
) AS StablizedData
ON Moveouts.YR = StablizedData.SLY AND Moveouts.MN = StablizedData.SLM

LEFT JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_COMPANY' AND FIELD_NAME = 'MONTHLY_RESIDENT_RETENTION_PERCENT'
) dd ON 1=1

UNION

-- TIME_TO_CASHFLOW
SELECT 'LEASING' AS CATEGORY
    ,'TIME_TO_CASHFLOW' AS KPI
    ,TO_DATE(DATE_TRUNC('month',L.MOVE_OUT_DATE)) AS PERIOD
    ,AVG(DATEDIFF(DAY, L.MOVE_OUT_DATE, NEXT_MOVE_IN_DATE)) AS DATA_POINT
    ,D.DESCRIPTION AS DATA_POINT_DESCRIPTION
    ,D.KPI_TARGET AS TARGET_DATA_POINT
    ,D.REPORT_URL
FROM (
    SELECT distinct MOVE_OUT_DATE
        ,PROPERTY_ID
        ,LEAD(MOVE_IN_DATE) OVER (
            PARTITION BY PROPERTY_ID ORDER BY LEASE_START_DATE ASC
            ) AS NEXT_MOVE_IN_DATE
    FROM DATAHUB.LEASE
    ) L
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_COMPANY' AND FIELD_NAME = 'TIME_TO_CASHFLOW'
) D
WHERE NEXT_MOVE_IN_DATE IS NOT NULL
    AND L.MOVE_OUT_DATE < NEXT_MOVE_IN_DATE
GROUP BY CATEGORY, KPI, PERIOD, DATA_POINT_DESCRIPTION, TARGET_DATA_POINT, REPORT_URL

UNION

-- DAYS_INITIAL_REHAB
SELECT 
    'REHAB' AS CATEGORY,
    'DAYS_INITIAL_REHAB' AS KPI,
    DATE_TRUNC('month', master_status_start_date) AS PERIOD,
    AVG(master_status_duration_days) AS DATA_POINT,
    D.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    D.KPI_TARGET AS TARGET_DATA_POINT,
    D.REPORT_URL
FROM DATAHUB.PROPERTY_MASTER_STATUS P
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_COMPANY'
      AND FIELD_NAME = 'DAYS_INITIAL_REHAB'
) D
WHERE master_status = 'In Repair'
  AND master_status_start_date IS NOT NULL
  AND master_status_end_date IS NOT NULL
GROUP BY CATEGORY, KPI, PERIOD, D.DESCRIPTION, D.KPI_TARGET, D.REPORT_URL



UNION

-- DAYS_INTIAL_MARKETING
SELECT 
    'REHAB' AS CATEGORY,
    'DAYS_INTIAL_MARKETING' AS KPI,
    DATE_TRUNC('month', master_status_start_date) AS PERIOD,
    AVG(master_status_duration_days) AS DATA_POINT,
    D.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    D.KPI_TARGET AS TARGET_DATA_POINT,
    D.REPORT_URL
FROM DATAHUB.PROPERTY_MASTER_STATUS P
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_COMPANY'
      AND FIELD_NAME = 'DAYS_INTIAL_MARKETING'
) D
WHERE master_status IN ('Marketing', 'Stabilized Marketing')
  AND master_status_start_date IS NOT NULL
  AND master_status_end_date IS NOT NULL
GROUP BY CATEGORY, KPI, PERIOD, D.DESCRIPTION, D.KPI_TARGET, D.REPORT_URL

UNION

-- DAYS_TURN_LEASE_IN_PLACE
SELECT 
    'LEASING' AS CATEGORY,
    'DAYS_TURN_LEASE_IN_PLACE' AS KPI,
    DATE_TRUNC('month', lease.lease_sign_date) AS PERIOD,
    AVG(DATEDIFF(DAY, lease.lease_sign_date, lease.move_in_date)) AS DATA_POINT,
    dd.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    dd.KPI_TARGET AS TARGET_DATA_POINT,
    dd.REPORT_URL
FROM DATAHUB.LEASE lease
JOIN DATAHUB.PROPERTY property ON lease.property_id = property.property_id
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_COMPANY' AND FIELD_NAME = 'DAYS_TURN_LEASE_IN_PLACE'
) dd
WHERE lease.lease_sign_date > property.stabilization_date
  AND lease.lease_sign_date IS NOT NULL
  AND lease.move_in_date IS NOT NULL
GROUP BY CATEGORY, KPI, PERIOD, dd.DESCRIPTION, dd.KPI_TARGET, dd.REPORT_URL

UNION

-- DAYS_TURN_MARKETING
SELECT 
    'LEASING' AS CATEGORY,
    'DAYS_TURN_MARKETING' AS KPI,
    DATE_TRUNC('month', lease.lease_sign_date) AS PERIOD,
    AVG(DATEDIFF(DAY, lease.lease_sign_date, lease.move_in_date)) AS DATA_POINT,
    dd.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    dd.KPI_TARGET AS TARGET_DATA_POINT,
    dd.REPORT_URL
FROM DATAHUB.LEASE lease
JOIN DATAHUB.PROPERTY property ON lease.property_id = property.property_id
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_COMPANY' AND FIELD_NAME = 'DAYS_TURN_MARKETING'
) dd
WHERE lease.lease_sign_date IS NOT NULL
  AND lease.move_in_date IS NOT NULL
  AND lease.lease_sign_date > property.stabilization_date
GROUP BY CATEGORY, KPI, PERIOD, dd.DESCRIPTION, dd.KPI_TARGET, dd.REPORT_URL

UNION

-- DAYS_TURN_REHAB
SELECT 
    'REHAB' AS CATEGORY,
    'DAYS_TURN_REHAB' AS KPI,
    DATE_TRUNC('month', master_status_start_date) AS PERIOD,
    AVG(master_status_duration_days) AS DATA_POINT,
    D.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    D.KPI_TARGET AS TARGET_DATA_POINT,
    D.REPORT_URL
FROM DATAHUB.PROPERTY_MASTER_STATUS P
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_COMPANY'
      AND FIELD_NAME = 'DAYS_TURN_REHAB'
) D
WHERE master_status = 'Stabilized In Repair'
  AND master_status_start_date IS NOT NULL
  AND master_status_end_date IS NOT NULL
GROUP BY CATEGORY, KPI, PERIOD, D.DESCRIPTION, D.KPI_TARGET, D.REPORT_URL
ORDER BY CATEGORY, PERIOD;

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB.VW_KPI_COMPANY;