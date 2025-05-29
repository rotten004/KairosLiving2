/*CHANGE*/

create or replace view DATAHUB_ETL.VW_KPI_COMPANY(
	CATEGORY,
	KPI,
	PERIOD,
	DATA_POINT,
	TARGET_DATA_POINT,
	DATA_POINT_DESCRIPTION,
	REPORT_URL
) as 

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
SELECT 'LEASING' AS CATEGORY,
       'RENEWAL_RENT_GROWTH_PERCENT' AS KPI,
       to_date(date_trunc('month', Lease_renewed_date)) AS PERIOD,
       AVG(1 - (l.base_rent / next_lease_amount))  AS DATA_POINT,
       d.KPI_TARGET AS TARGET_DATA_POINT,
       d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
       d.REPORT_URL
FROM DATAHUB.lease l
INNER JOIN
  (SELECT l.property_id,
          l.lease_Id,
          l.base_rent,
          COALESCE( LAG(l.lease_start_date, -1) OVER (PARTITION BY l.property_id, l.RESIDENT_ID ORDER BY lease_start_date), '1/1/1900') AS Lease_renewed_date,
          COALESCE(LAG(base_rent, -1) OVER (PARTITION BY l.property_id, l.RESIDENT_ID
                                            ORDER BY lease_start_date), 0) AS next_lease_amount
   FROM DATAHUB.lease l
   WHERE l.lease_classification NOT IN ('Month to Month Lease',
                                        'Lease Proposal')
     AND l.property_id <> 9541 -- excluding property with lots of test activity.
 ) l_next ON l.property_id = l_next.property_id
AND l.lease_Id = l_next.lease_Id
LEFT JOIN
  (SELECT DESCRIPTION,
          KPI_TARGET,
          REPORT_URL
   FROM DATAHUB.DATA_DICTIONARY
   WHERE TABLE_NAME = 'KPI_COMPANY'
     AND FIELD_NAME = 'RENEWAL_RENT_GROWTH_PERCENT') d ON 1 = 1
WHERE l_next.next_lease_amount > 0 
--and l.property_id = 8422
GROUP BY PERIOD,
         d.KPI_TARGET,
         d.DESCRIPTION,
         d.REPORT_URL

UNION

-- ANNUALIZED_RESIDENT_RETENTION_PERCENT

SELECT 
    'LEASING' AS CATEGORY,
    'ANNUALIZED_RESIDENT_RETENTION_PERCENT' AS KPI,
    TO_DATE(TO_CHAR(MoveOutMonth)) AS PERIOD,
    (1 - ((Accumulated_Moveouts / b.Months) * 12) / NULLIF(ResidentCount, 0)) AS DATA_POINT,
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
        FROM DATAHUB.lease l
        INNER JOIN DATAHUB.resident r ON r.resident_id = l.resident_id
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
        FROM DATAHUB.lease l
        INNER JOIN DATAHUB.resident r ON r.resident_id = l.resident_id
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
            FROM DATAHUB.lease l
            INNER JOIN DATAHUB.resident r ON r.resident_id = l.resident_id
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
            FROM DATAHUB.lease l
            INNER JOIN DATAHUB.resident r ON r.resident_id = l.resident_id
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

UNION

-- MONTHLY_RESIDENT_RETENTION_PERCENT

SELECT 
    'LEASING' AS CATEGORY,
    'MONTHLY_RESIDENT_RETENTION_PERCENT' AS KPI,
    retention_data.PERIOD,
    retention_data.DATA_POINT,
    dd.KPI_TARGET AS TARGET_DATA_POINT,
    dd.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    dd.REPORT_URL
FROM (
    SELECT 
        TO_DATE(TO_CHAR(MoveOutMonth)) AS PERIOD,
        1 - (Moveouts * 12) / NULLIF((Accumulated_MoveIns - Accumulated_Moveouts), 0) AS DATA_POINT
    FROM (
        SELECT 
            b.MoveOutMonth,
            b.Moveouts,
            b.Accumulated_Moveouts,
            c.Accumulated_MoveIns
        FROM (
            
            SELECT 
                DATE_TRUNC('month', move_out_date) AS MoveOutMonth,
                COUNT(*) AS Moveouts,
                SUM(COUNT(*)) OVER (
                    ORDER BY DATE_TRUNC('month', move_out_date)
                ) AS Accumulated_Moveouts
            FROM (
                SELECT DISTINCT 
                    r.resident_ID,
                    DATE_TRUNC('month', l.move_out_date) AS move_out_date
                FROM DATAHUB.lease l
                INNER JOIN DATAHUB.resident r ON r.resident_id = l.resident_id
                WHERE l.move_out_date IS NOT NULL
                    AND r.resident_status_code <= 4
            ) moveout_distinct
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
                FROM DATAHUB.lease l
                INNER JOIN DATAHUB.resident r ON r.resident_id = l.resident_id
                WHERE r.resident_status_code <= 4
            ) movein_distinct
            GROUP BY DATE_TRUNC('month', move_in_date)
        ) c ON b.MoveOutMonth = c.MoveInMonth
    ) combined_data
    WHERE MoveOutMonth <= DATE_TRUNC('month', CURRENT_DATE)
) retention_data
LEFT JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_COMPANY' 
        AND FIELD_NAME = 'MONTHLY_RESIDENT_RETENTION_PERCENT'
) dd ON 1=1

UNION

-- TIME_TO_CASHFLOW

SELECT 'LEASING' AS CATEGORY
    ,'TIME_TO_CASHFLOW' AS KPI
    ,TO_DATE(DATE_TRUNC('month', L.CurrentStatusStartDate)) AS PERIOD
    ,AVG(L.TimeToCash) AS DATA_POINT
    ,D.KPI_TARGET AS TARGET_DATA_POINT
    ,D.DESCRIPTION AS DATA_POINT_DESCRIPTION
    ,D.REPORT_URL
FROM (
    SELECT yardi_property_code
        ,CurrentStatusStartDate
        ,CurrentStatus
        ,LastStatus
        ,LastStatusEndDate
        ,SecondLastStatus
        ,SecondLastStatusEndDate
        ,thirdLastStatus
        ,ThirdLastStatusEndDate
        -- look for the status that goes back the furthest that represent no lease payments being made
        ,CASE
            WHEN thirdLastStatus IS NOT NULL
            THEN
                -- This should be the previous lease end
                datediff(day, ThirdLastStatusEndDate, CurrentStatusStartDate)
            ELSE CASE
                WHEN SecondLastStatus IS NOT NULL
                THEN
                    -- this could be after an acquisition and In Repair is the first status
                    datediff(day, SecondLastStatusEndDate, CurrentStatusStartDate)
                ELSE CASE
                    WHEN laststatus IS NOT NULL
                    THEN
                        -- May have gone from In Repair to Leased
                        datediff(day, LastStatusEndDate, CurrentStatusStartDate)
                END
            END
        END AS TimeToCash
    FROM (
        SELECT yardi_property_code
            ,to_date(master_status_start_date) AS CurrentStatusStartDate
            ,master_status AS CurrentStatus
            ,LAG(to_date(master_status_end_date), 1, '2030-01-01') OVER (
                PARTITION BY yardi_property_code ORDER BY master_status_start_date
            ) AS LastStatusEndDate
            ,LAG(to_date(master_status_end_date), 2, NULL) OVER (
                PARTITION BY yardi_property_code ORDER BY master_status_start_date
            ) AS SecondLastStatusEndDate
            ,LAG(to_date(master_status_end_date), 3, NULL) OVER (
                PARTITION BY yardi_property_code ORDER BY master_status_start_date
            ) AS ThirdLastStatusEndDate
            ,LAG(master_status, 1, NULL) OVER (
                PARTITION BY yardi_property_code ORDER BY master_status_start_date
            ) AS LastStatus
            ,LAG(master_status, 2, NULL) OVER (
                PARTITION BY yardi_property_code ORDER BY master_status_start_date
            ) AS SecondLastStatus
            ,LAG(master_status, 3, NULL) OVER (
                PARTITION BY yardi_property_code ORDER BY master_status_start_date
            ) AS ThirdLastStatus
        FROM DISCOVERY_PROD.DATAHUB.PROPERTY_MASTER_STATUS
    ) base_data
    WHERE CurrentStatus IN (
        'Other Leased'
        ,'Stabilized Leased'
    )
    AND NOT (
        LastStatus IS NULL
        AND SecondLastStatus IS NULL
        AND ThirdLastStatus IS NULL
    )
    AND TimeToCash IS NOT NULL  -- Exclude records where TimeToCash calculation results in NULL
) L
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_COMPANY' AND FIELD_NAME = 'TIME_TO_CASHFLOW'
) D
GROUP BY CATEGORY, KPI, PERIOD, DATA_POINT_DESCRIPTION, TARGET_DATA_POINT, REPORT_URL


UNION

--BUDGETED_NET_CASHFLOW_PERCENT

SELECT 'LEASING' AS CATEGORY
    ,'BUDGETED_NET_CASHFLOW_PERCENT' AS KPI
    ,"Calculation Month" AS PERIOD
    ,((Sum(MTD_Actual) - sum(MTD_BUDGET)) / sum(MTD_BUDGET))*-1 AS DATA_POINT
    ,d.KPI_TARGET AS TARGET_DATA_POINT
    ,d.DESCRIPTION AS DATA_POINT_DESCRIPTION
    ,d.REPORT_URL
FROM (
    SELECT "Calculation Month"
        ,(Sum("Net Operating Income Actual") - sum("Cap Ex MTD Actual")) AS MTD_ACTUAL
        ,(Sum("Net Operating Income Budget") - sum("Cap Ex MTD Budget")) AS MTD_BUDGET
    FROM (
        SELECT "Calculation Month"
            ,fund
            ,ABS("MTD Actual") AS "Cap Ex MTD Actual"
            ,ABS(LAG("MTD Actual", -1, 0) OVER (
                    PARTITION BY "Calculation Month" ORDER BY "Calculation Month"
                        ,fund
                        ,"Income type"
                    )) AS "Net Revenue MTD Actual"
            ,ABS(LAG("MTD Actual", -2, 0) OVER (
                    PARTITION BY "Calculation Month" ORDER BY "Calculation Month"
                        ,fund
                        ,"Income type"
                    )) AS "Operating Expense MTD Actual"  
            ,ABS("MTD Budget") AS "Cap Ex MTD Budget"
            ,ABS(LAG("MTD Budget", -1, 0) OVER (
                    PARTITION BY "Calculation Month" ORDER BY "Calculation Month"
                        ,fund
                        ,"Income type"
                    )) AS "Net Revenue MTD Budget"
            ,ABS(LAG("MTD Budget", -2, 0) OVER (
                    PARTITION BY "Calculation Month" ORDER BY "Calculation Month"
                        ,fund
                        ,"Income type"
                    )) AS "Operating Expense MTD Budget"
            -- Calculate Net Operating Income values
            ,(ABS(LAG("MTD Actual", -1, 0) OVER (
                    PARTITION BY "Calculation Month" ORDER BY "Calculation Month"
                        ,fund
                        ,"Income type"
                    )) - ABS(LAG("MTD Actual", -2, 0) OVER (
                    PARTITION BY "Calculation Month" ORDER BY "Calculation Month"
                        ,fund
                        ,"Income type"
                    ))) AS "Net Operating Income Actual"
            ,(ABS(LAG("MTD Budget", -1, 0) OVER (
                    PARTITION BY "Calculation Month" ORDER BY "Calculation Month"
                        ,fund
                        ,"Income type"
                    )) - ABS(LAG("MTD Budget", -2, 0) OVER (
                    PARTITION BY "Calculation Month" ORDER BY "Calculation Month"
                        ,fund
                        ,"Income type"
                    ))) AS "Net Operating Income Budget"
        FROM (
            SELECT "Calculation Month"
                ,Fund
                ,"Income type"
                ,sum("MTD Actual") AS "MTD Actual"
                ,sum("MTD Budget") AS "MTD Budget"
            FROM (
                -- Net Revenue Section
                SELECT 'Net Revenue' AS "Income type"
                    ,"Calculation Month" 
                    ,Fund
                    ,SUM("MTD Actual") AS "MTD Actual"
                    ,SUM("MTD Budget") AS "MTD Budget"
                FROM (
                    SELECT "Calculation Month"
                        ,"Budget Category"
                        ,Fund
                        ,SUM(CASE 
                                WHEN "Type" = 'Month to Date'
                                    THEN "Actual"
                                ELSE 0
                                END) AS "MTD Actual"
                        ,SUM(CASE 
                                WHEN "Type" = 'Month to Date'
                                    THEN "Budget"
                                ELSE 0
                                END) AS "MTD Budget"
                FROM (
                    -- Budget Data for Net Revenue
                    SELECT KL_ACCOUNT_MAP.BUDGET_CATEGORY AS "Budget Category"
                        ,Fund
                        ,umonth AS "Calculation Month"
                        ,'Month to Date' AS "Type"
                        ,0 AS "Actual"
                        ,SUM(SBUDGET) * Balance AS "Budget"
                    FROM RAW_YARDI.GLTOTAL
                    LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLTOTAL.HACCT = KL_ACCOUNT_MAP.hAcct
                    LEFT OUTER JOIN RAW_YARDI.PROPERTY ON GLTOTAL.Hppty = PROPERTY.HMY
                    LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY ON KL_PROPERTY.hProperty = PROPERTY.HMY
                    WHERE GLTOTAL.IBOOK = 1
                        AND (GLTOTAL.SBUDGET <> 0)
                        AND (
                            KL_PROPERTY.ITYPE = 3
                            AND YARDI_ID LIKE 'h%'
                            AND KL_PROPERTY.HPROPERTY IN (
                                SELECT DISTINCT HPROPERTY
                                FROM RAW_YARDI.LISTPROP2
                                WHERE HPROPLIST IN (
                                        SELECT hmy
                                        FROM RAW_YARDI.PROPERTY
                                        WHERE RTRIM(SCODE) IN (
                                                RTRIM('.fund1  ')
                                                ,RTRIM('.fund2  ')
                                                )
                                        )
                                )
                            )
                    GROUP BY umonth
                        ,KL_PROPERTY.YARDI_ID
                        ,Budget_Category
                        ,fund
                        ,ACCOUNT_ID
                        ,BALANCE

                    UNION ALL

                    -- Actual Data for Net Revenue  
                    SELECT KL_ACCOUNT_MAP.BUDGET_CATEGORY AS "Budget Category"
                        ,Fund
                        ,umonth AS "Calculation Month"
                        ,'Month to Date' AS "Type"
                        ,SUM(SMTD) AS "Actual"
                        ,0 AS "Budget"
                    FROM RAW_YARDI.GLTOTAL
                    LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLTOTAL.HACCT = KL_ACCOUNT_MAP.hAcct
                    LEFT OUTER JOIN RAW_YARDI.PROPERTY ON GLTOTAL.Hppty = PROPERTY.HMY
                    LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY ON KL_PROPERTY.hProperty = PROPERTY.HMY
                    WHERE GLTOTAL.IBOOK IN (1,2,1,1,1)
                        AND (GLTOTAL.SMTD <> 0)
                        AND (
                            KL_PROPERTY.ITYPE = 3
                            AND YARDI_ID LIKE 'h%'
                            AND KL_PROPERTY.HPROPERTY IN (
                                SELECT DISTINCT HPROPERTY
                                FROM RAW_YARDI.LISTPROP2
                                WHERE HPROPLIST IN (
                                        SELECT hmy
                                        FROM RAW_YARDI.PROPERTY
                                        WHERE RTRIM(SCODE) IN (
                                                RTRIM('.fund1  ')
                                                ,RTRIM('.fund2  ')
                                                )
                                        )
                                )
                            )
                    GROUP BY umonth
                        ,fund
                        ,Budget_Category
                        ,Fund
                        ,ACCOUNT_ID
                        ,BALANCE
                ) a
                GROUP BY "Calculation Month"
                    ,"Budget Category"
                    ,Fund
                ) net_revenue_data
                WHERE "Budget Category" IN (
                        'Additional Rent'
                        ,'Bad Debt Expense'
                        ,'Base Rental Income'
                        ,'Other Income'
                        ,'Vacancy Loss'
                        ,'Vacancy Loss - Initial Vacancy'
                        )
                GROUP BY "Calculation Month", Fund

                UNION ALL

                -- Operating Expense Section
                SELECT 'Operating Expense' AS "Income Type"
                    ,"Calculation Month"
                    ,Fund
                    ,SUM("MTD Actual") AS "MTD Actual"
                    ,SUM("MTD Budget") AS "MTD Budget"
                FROM (
                    SELECT "Calculation Month"
                        ,"Budget Category"
                        ,Fund
                        ,SUM(CASE 
                                WHEN "Type" = 'Month to Date'
                                    THEN "Actual"
                                ELSE 0
                                END) AS "MTD Actual"
                        ,SUM(CASE 
                                WHEN "Type" = 'Month to Date'
                                    THEN "Budget"
                                ELSE 0
                                END) AS "MTD Budget"
                FROM (
                    -- Budget Data for Operating Expense
                    SELECT KL_ACCOUNT_MAP.BUDGET_CATEGORY AS "Budget Category"
                        ,Fund
                        ,umonth AS "Calculation Month"
                        ,'Month to Date' AS "Type"
                        ,0 AS "Actual"
                        ,SUM(SBUDGET) * Balance AS "Budget"
                    FROM RAW_YARDI.GLTOTAL
                    LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLTOTAL.HACCT = KL_ACCOUNT_MAP.hAcct
                    LEFT OUTER JOIN RAW_YARDI.PROPERTY ON GLTOTAL.Hppty = PROPERTY.HMY
                    LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY ON KL_PROPERTY.hProperty = PROPERTY.HMY
                    WHERE GLTOTAL.IBOOK = 1
                        AND (GLTOTAL.SBUDGET <> 0)
                        AND (
                            KL_PROPERTY.ITYPE = 3
                            AND (
                                YARDI_ID LIKE 'h%'
                                OR YARDI_ID LIKE 'u%'
                                )
                            AND KL_PROPERTY.HPROPERTY IN (
                                SELECT DISTINCT HPROPERTY
                                FROM RAW_YARDI.LISTPROP2
                                WHERE HPROPLIST IN (
                                        SELECT hmy
                                        FROM RAW_YARDI.PROPERTY
                                        WHERE RTRIM(SCODE) IN (
                                                RTRIM('.fund1  ')
                                                ,RTRIM('.fund2  ')
                                                )
                                        )
                                )
                            )
                    GROUP BY umonth
                        ,Fund
                        ,Budget_Category
                        ,ACCOUNT_ID
                        ,BALANCE

                    UNION ALL

                    -- Actual Data for Operating Expense
                    SELECT KL_ACCOUNT_MAP.BUDGET_CATEGORY AS "Budget Category"
                        ,Fund
                        ,umonth AS "Calculation Month"
                        ,'Month to Date' AS "Type"
                        ,SUM(SMTD) AS "Actual"
                        ,0 AS "Budget"
                    FROM RAW_YARDI.GLTOTAL
                    LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLTOTAL.HACCT = KL_ACCOUNT_MAP.hAcct
                    LEFT OUTER JOIN RAW_YARDI.PROPERTY ON GLTOTAL.Hppty = PROPERTY.HMY
                    LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY ON KL_PROPERTY.hProperty = PROPERTY.HMY
                    WHERE GLTOTAL.IBOOK IN (1,2,1,1,1)
                        AND (GLTOTAL.SMTD <> 0)
                        AND (
                            KL_PROPERTY.ITYPE = 3
                            AND (
                                YARDI_ID LIKE 'h%'
                                OR YARDI_ID LIKE 'u%'
                                )
                            AND KL_PROPERTY.HPROPERTY IN (
                                SELECT DISTINCT HPROPERTY
                                FROM RAW_YARDI.LISTPROP2
                                WHERE HPROPLIST IN (
                                        SELECT hmy
                                        FROM RAW_YARDI.PROPERTY
                                        WHERE RTRIM(SCODE) IN (
                                                RTRIM('.fund1  ')
                                                ,RTRIM('.fund2  ')
                                                )
                                        )
                                )
                            )
                    GROUP BY umonth
                        ,Fund
                        ,Budget_Category
                        ,ACCOUNT_ID
                        ,BALANCE
                ) b
                GROUP BY "Calculation Month"
                    ,"Budget Category"
                    ,fund
                ) operating_expense_data
                WHERE "Budget Category" IN (
                        'HOA Expense'
                        ,'Insurance Expense'
                        ,'Marketing Expense'
                        ,'Property Management Fee'
                        ,'Property Taxes'
                        ,'R&M'
                        ,'Total Lease Fees'
                        ,'Turnover'
                        ,'Utility Expense'
                        )
                GROUP BY "Calculation Month", Fund

                UNION ALL

                -- Cap Ex Section
                SELECT 'Cap Ex' AS "Income Type"
                    ,"Calculation Month"
                    ,Fund
                    ,SUM("MTD Actual") AS "MTD Actual"
                    ,SUM("MTD Budget") AS "MTD Budget"
                FROM (
                    SELECT "Calculation Month"
                        ,"Budget Category"
                        ,Fund
                        ,SUM(CASE 
                                WHEN "Type" = 'Month to Date'
                                    THEN "Actual"
                                ELSE 0
                                END) AS "MTD Actual"
                        ,SUM(CASE 
                                WHEN "Type" = 'Month to Date'
                                    THEN "Budget"
                                ELSE 0
                                END) AS "MTD Budget"
                FROM (
                    -- Budget Data for Cap Ex
                    SELECT KL_ACCOUNT_MAP.BUDGET_CATEGORY AS "Budget Category"
                        ,Fund
                        ,umonth AS "Calculation Month"
                        ,'Month to Date' AS "Type"
                        ,0 AS "Actual"
                        ,SUM(SBUDGET) * Balance AS "Budget"
                    FROM RAW_YARDI.GLTOTAL
                    LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLTOTAL.HACCT = KL_ACCOUNT_MAP.hAcct
                    LEFT OUTER JOIN RAW_YARDI.PROPERTY ON GLTOTAL.Hppty = PROPERTY.HMY
                    LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY ON KL_PROPERTY.hProperty = PROPERTY.HMY
                    WHERE GLTOTAL.IBOOK = 1
                        AND (GLTOTAL.SBUDGET <> 0)
                        AND (
                            KL_PROPERTY.ITYPE = 3
                            AND YARDI_ID LIKE 'h%'
                            AND KL_PROPERTY.HPROPERTY IN (
                                SELECT DISTINCT HPROPERTY
                                FROM RAW_YARDI.LISTPROP2
                                WHERE HPROPLIST IN (
                                        SELECT hmy
                                        FROM RAW_YARDI.PROPERTY
                                        WHERE RTRIM(SCODE) IN (
                                                RTRIM('.fund1  ')
                                                ,RTRIM('.fund2  ')
                                                )
                                        )
                                )
                            )
                    GROUP BY umonth
                        ,Fund
                        ,Budget_Category
                        ,ACCOUNT_ID
                        ,BALANCE

                    UNION ALL

                    -- Actual Data for Cap Ex
                    SELECT KL_ACCOUNT_MAP.BUDGET_CATEGORY AS "Budget Category"
                        ,Fund
                        ,umonth AS "Calculation Month"
                        ,'Month to Date' AS "Type"
                        ,SUM(SMTD) AS "Actual"
                        ,0 AS "Budget"
                    FROM RAW_YARDI.GLTOTAL
                    LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLTOTAL.HACCT = KL_ACCOUNT_MAP.hAcct
                    LEFT OUTER JOIN RAW_YARDI.PROPERTY ON GLTOTAL.Hppty = PROPERTY.HMY
                    LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY ON KL_PROPERTY.hProperty = PROPERTY.HMY
                    WHERE GLTOTAL.IBOOK IN (1,2,1,1,1)
                        AND (GLTOTAL.SMTD <> 0)
                        AND (
                            KL_PROPERTY.ITYPE = 3
                            AND YARDI_ID LIKE 'h%'
                            AND KL_PROPERTY.HPROPERTY IN (
                                SELECT DISTINCT HPROPERTY
                                FROM RAW_YARDI.LISTPROP2
                                WHERE HPROPLIST IN (
                                        SELECT hmy
                                        FROM RAW_YARDI.PROPERTY
                                        WHERE RTRIM(SCODE) IN (
                                                RTRIM('.fund1  ')
                                                ,RTRIM('.fund2  ')
                                                )
                                        )
                                )
                            )
                    GROUP BY umonth
                        ,Fund
                        ,Budget_Category
                        ,ACCOUNT_ID
                        ,BALANCE
                ) c
                GROUP BY "Calculation Month"
                    ,"Budget Category"
                    ,fund
                ) cap_ex_data
                WHERE "Budget Category" = 'CapEx'
                GROUP BY "Calculation Month", Fund
            ) financial_data
            WHERE "Calculation Month" <= date_trunc('month', getdate())
            GROUP BY "Calculation Month"
                ,fund
                ,"Income type"
            ORDER BY "Calculation Month"
                ,fund
                ,"Income type"
        ) aggregated_data
        WHERE "Income type" = 'Cap Ex'
    ) calculations
    GROUP BY "Calculation Month"
)
CROSS JOIN (
    SELECT DESCRIPTION
        ,KPI_TARGET
        ,REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_COMPANY'
        AND FIELD_NAME = 'BUDGETED_NET_CASHFLOW_PERCENT'
) d
WHERE "Calculation Month" < date_trunc('month', getdate())
    AND MTD_BUDGET > 0
GROUP BY "Calculation Month"
    ,d.KPI_TARGET
    ,d.DESCRIPTION
    ,d.REPORT_URL


UNION

--DAYS_INTIAL_LEASE_IN_PLACE

SELECT 
    'LEASE' AS CATEGORY,
    'DAYS_INTIAL_LEASE_IN_PLACE' AS KPI,
    TO_DATE(DATE_TRUNC('month', l.LEASE_SIGN_DATE)) AS PERIOD,
    AVG(DATEDIFF(day, l.LEASE_SIGN_DATE, l.MOVE_IN_DATE)) AS DATA_POINT,
    D.KPI_TARGET AS TARGET_DATA_POINT,
    D.DESCRIPTION AS DATA_POINT_DESCRIPTION, 
    D.REPORT_URL
FROM DATAHUB_ETL.VW_LEASE l
INNER JOIN DATAHUB_ETL.VW_PROPERTY p ON p.property_id = l.property_id 
INNER JOIN DATAHUB_ETL.VW_RENT_ROLL r ON r.property_id = l.property_id
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL,FIELD_NAME
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_COMPANY'
      AND FIELD_NAME = 'DAYS_INTIAL_LEASE_IN_PLACE'
) D
WHERE l.LEASE_SIGN_DATE > p.STABILIZATION_DATE
  AND r.ORGANIC_INHERITED = 'Organic'
  AND l.LEASE_SIGN_DATE IS NOT NULL
  AND l.MOVE_IN_DATE IS NOT NULL
GROUP BY CATEGORY, KPI, PERIOD, D.DESCRIPTION, D.KPI_TARGET, D.REPORT_URL

UNION

-- DAYS_INITIAL_REHAB
SELECT 
    'REHAB' AS CATEGORY,
    'DAYS_INITIAL_REHAB' AS KPI,
    DATE_TRUNC('month', master_status_start_date) AS PERIOD,
    AVG(master_status_duration_days) AS DATA_POINT,
    D.KPI_TARGET AS TARGET_DATA_POINT,
    D.DESCRIPTION AS DATA_POINT_DESCRIPTION,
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
    D.KPI_TARGET AS TARGET_DATA_POINT,
    D.DESCRIPTION AS DATA_POINT_DESCRIPTION,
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
    dd.KPI_TARGET AS TARGET_DATA_POINT,
    dd.DESCRIPTION AS DATA_POINT_DESCRIPTION,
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
    dd.KPI_TARGET AS TARGET_DATA_POINT,
    dd.DESCRIPTION AS DATA_POINT_DESCRIPTION,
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
    D.KPI_TARGET AS TARGET_DATA_POINT,
    D.DESCRIPTION AS DATA_POINT_DESCRIPTION,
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
ORDER BY CATEGORY, PERIOD
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB.VW_KPI_COMPANY;