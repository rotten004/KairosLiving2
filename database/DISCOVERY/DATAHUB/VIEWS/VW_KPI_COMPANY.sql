/*CHANGE*/
CREATE OR REPLACE VIEW DATAHUB.VW_KPI_COMPANY
AS 

-- COLLECTION_PERCENT (Total Charges)
SELECT 
    'COLLECTIONS' AS CATEGORY,
    'COLLECTION_PERCENT' AS KPI,
    c.CHARGE_POST_MONTH AS PERIOD,
    (SUM_RECEIPT_AMOUNT / SUM_CHARGE_AMOUNT) * 100.00 AS DATA_POINT,
    '90' AS TARGET_DATA_POINT,      -- should come from data dictionary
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
        SELECT DESCRIPTION, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'CORE'
            AND FIELD_NAME = 'COLLECTION_PERCENT'
    ) d

UNION

-- BASE_RENT_COLLECTION_PERCENT (Recurring Charges)
SELECT 
    'COLLECTIONS' AS CATEGORY,
    'BASE_RENT_COLLECTION_PERCENT' AS KPI,
    c.CHARGE_POST_MONTH AS PERIOD,
    (SUM_RECEIPT_AMOUNT / SUM_CHARGE_AMOUNT) * 100.00 AS DATA_POINT,
    '95' AS TARGET_DATA_POINT,      -- should come from data dictionary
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
        SELECT DESCRIPTION, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'COLLECTION_PERCENT'
            AND FIELD_NAME = 'BASE_RENT_COLLECTION_PERCENT'
    ) d

UNION

-- HOMES_UNDER_MANAGEMENT (Total)
SELECT
    'ACQUISITIONS' AS CATEGORY,
    'HOMES_UNDER_MANAGEMENT' AS KPI,
    TO_DATE(CONCAT(p.PERIOD, '-01')) AS PERIOD,
    SUM(HOMES_ACQUIRED) OVER (ORDER BY PERIOD ASC) AS DATA_POINT,
    'N/A' AS TARGET_DATA_POINT,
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
        SELECT DESCRIPTION, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'CORE'
            AND FIELD_NAME = 'HOMES_UNDER_MANAGEMENT'
    ) d

UNION

-- NUMBER_OF_UNITS_ACQUIRED_PER_MONTH 
SELECT
    'ACQUISITIONS' AS CATEGORY,
    'NUMBER_OF_UNITS_ACQUIRED_PER_MONTH' AS KPI,
    TO_DATE(CONCAT(LEFT(p.ACQUISITION_DATE, 7), '-01')) AS PERIOD,
    COUNT(*) AS DATA_POINT,
    '100' AS TARGET_DATA_POINT,         -- should come from data dictionary
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,    
    d.REPORT_URL
FROM RAW_YARDI.KL_PROPERTY p
    CROSS JOIN (
        SELECT DESCRIPTION, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'HOMES_UNDER_MANAGEMENT'
            AND FIELD_NAME = 'NUMBER_OF_UNITS_ACQUIRED_PER_MONTH'
    ) d
WHERE LEFT(p.YARDI_ID, 1) = 'h'
    AND p.ACQUISITION_DATE IS NOT NULL
GROUP BY PERIOD, d.DESCRIPTION, d.REPORT_URL

UNION

-- LEASE_SIGNING_PER_MONTH
SELECT
    'LEASING' AS CATEGORY,
    'LEASE_SIGNING_PER_MONTH' AS KPI,
    TO_DATE(CONCAT(LEFT(lh.LEASE_SIGN_DATE, 7), '-01')) AS PERIOD,
    COUNT(*) AS DATA_POINT,
    '100' AS TARGET_DATA_POINT, 
    --d.DESCRIPTION AS DATA_POINT_DESCRIPTION,    -- should come from data dictionary
    'Monthly leases signed leases by residents.' AS DATA_POINT_DESCRIPTION,
    --d.REPORT_URL
    'https://app.powerbi.com/groups/me/apps/f76fac2d-44ed-43cd-bf41-619b62993dd8/reports/1857aed8-9a7f-4a3b-b928-89c1c6d023c9/ReportSectione76332033f31ee3e3a9d?experience=power-bi' AS REPORT_URL
FROM RAW_YARDI.KL_LEASE_HISTORY lh
/*
    CROSS JOIN (
        SELECT DESCRIPTION, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'LEASING'
            AND FIELD_NAME = 'LEASE_SIGNING_PER_MONTH'
    ) d
*/    
GROUP BY PERIOD, DATA_POINT_DESCRIPTION, REPORT_URL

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
    '21' AS TARGET_DATA_POINT, 
    --d.DESCRIPTION AS DATA_POINT_DESCRIPTION,    -- should come from data dictionary
    'Average vacancy duration until property becomes available.' AS DATA_POINT_DESCRIPTION,
    --d.REPORT_URL
    'https://app.powerbi.com/groups/me/apps/f76fac2d-44ed-43cd-bf41-619b62993dd8/reports/b6bd5122-fda8-4aa8-9991-335e32cc84e1/ReportSectionf59ad93daea844b71e27?experience=power-bi' AS REPORT_URL
FROM RAW_YARDI.KL_VACANCY_CYCLE vc
/*
    CROSS JOIN (
        SELECT DESCRIPTION, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'HOMES_UNDER_MANAGEMENT'
            AND FIELD_NAME = 'NUMBER_OF_UNITS_ACQUIRED_PER_MONTH'
    ) d
*/  
WHERE Vacancy_Type <> 'Occupied Acquisition'
GROUP BY PERIOD, DATA_POINT_DESCRIPTION, REPORT_URL

UNION

-- OCCUPANCY_PERCENT (calculated as physical daily occupancy)
SELECT 
    'OCCUPANCY' AS CATEGORY,
    'OCCUPANCY_PERCENT' AS KPI,
    do.FIRST_DAY_OF_MONTH AS PERIOD,
    (SUM(DAYS_IN_MONTH) - SUM(NVL(DAYS_VACANT_IN_MONTH, 0))) / SUM(DAYS_IN_MONTH) AS DATA_POINT,
    '95' AS TARGET_DATA_POINT,          -- should come from data dictionary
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
                AND vc.VACANCY_END_DATE > d.DT
    WHERE 
            --DAYS_VACANT
            CASE --WHEN Vacancy_Type = 'Occupied Acquisition' THEN NULL 	
            WHEN VACANCY_END_DATE IS NOT NULL THEN DATEDIFF(DAY, VACANCY_DATE, VACANCY_END_DATE) 
            ELSE DATEDIFF(DAY, VACANCY_DATE, GETDATE()) 
            END <> 0
    GROUP BY YARDI_ID, d.FIRST_DAY_OF_MONTH
) dv ON do.YARDI_ID = dv.YARDI_ID AND do.FIRST_DAY_OF_MONTH = dv.FIRST_DAY_OF_MONTH
    CROSS JOIN (
        SELECT DESCRIPTION, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'CORE'
            AND FIELD_NAME = 'OCCUPANCY_PERCENT'
    ) d
WHERE LEFT(do.YARDI_ID, 1) = 'h'
GROUP BY PERIOD, DATA_POINT_DESCRIPTION, REPORT_URL

UNION

-- STABILIZED_OCCUPANCY_PERCENT (calculated as stabilized daily occupancy)
SELECT 
    'OCCUPANCY' AS CATEGORY,
    'STABILIZED_OCCUPANCY_PERCENT' AS KPI,
    do.FIRST_DAY_OF_MONTH AS PERIOD,
    (SUM(DAYS_IN_MONTH) - SUM(NVL(DAYS_VACANT_IN_MONTH, 0))) / SUM(DAYS_IN_MONTH) AS DATA_POINT,
    '95' AS TARGET_DATA_POINT,          -- should come from data dictionary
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
                AND vc.VACANCY_END_DATE > d.DT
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
        SELECT DESCRIPTION, REPORT_URL
        FROM DATAHUB.DATA_DICTIONARY
        WHERE TABLE_NAME = 'OCCUPANCY'
            AND FIELD_NAME = 'AVERAGE_STABILIZED_OCCUPANCY_PERCENT'
    ) d
WHERE LEFT(do.YARDI_ID, 1) = 'h'
GROUP BY PERIOD, DATA_POINT_DESCRIPTION, REPORT_URL
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB.VW_KPI_COMPANY;