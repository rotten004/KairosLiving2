/*CHANGE*/
CREATE OR REPLACE VIEW DATAHUB_ETL.VW_KPI_ACQUISITIONS
AS 

SELECT
    'KPI_ACQUISITIONS' AS CATEGORY,
    'DEED_RECIEVED_PERCENT' AS KPI,
    TO_DATE(TO_CHAR(DATE_FROM_PARTS(COALESCE(hc.MTYear, ud.LTYear), COALESCE(hc.MTMonth, ud.LTMonth), 1), 'YYYY-MM-DD')) AS PERIOD,
    ROUND(
        CASE 
            WHEN COALESCE(hc.HomesClosed, 0) = 0 THEN 0
            ELSE CAST(COALESCE(ud.Under5Days, 0) AS FLOAT) / COALESCE(hc.HomesClosed, 0)
        END, 
    4) AS DATA_POINT,
    d.KPI_TARGET AS TARGET_DATA_POINT,
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    d.REPORT_URL
FROM
(
    -- Deeds under 5 days
    SELECT 
        YEAR(HOME_CLOSING_DATE__C) AS LTYear, 
        MONTH(HOME_CLOSING_DATE__C) AS LTMonth, 
        COUNT(*) AS Under5Days
    FROM
    (
        SELECT DISTINCT name, 
                        RECORDED_DEE_DOCUMENT_UPLOAD_TIME_STAMP__C, 
                        HOME_CLOSING_DATE__C,
                        ABS(DATEDIFF(day, 
                            CASE 
                                WHEN (RECORDED_DEE_DOCUMENT_UPLOAD_TIME_STAMP__C IS NULL 
                                      AND DATEDIFF(day, HOME_CLOSING_DATE__C, GETDATE()) > 5) 
                                THEN '2025-01-01' 
                                ELSE RECORDED_DEE_DOCUMENT_UPLOAD_TIME_STAMP__C 
                            END, HOME_CLOSING_DATE__C)) AS Homes_closed_Five_days
        FROM SALESFORCE.HOMES_APPENDIX
        WHERE HOME_CLOSING_STATUS__C IN ('Closed', 'Wrapped')
    ) a
    WHERE Homes_closed_Five_days <= 5
    GROUP BY YEAR(HOME_CLOSING_DATE__C), MONTH(HOME_CLOSING_DATE__C)
) ud
FULL OUTER JOIN 
(
    -- All homes closed in the month
    SELECT 
        YEAR(HOME_CLOSING_DATE__C) AS MTYear, 
        MONTH(HOME_CLOSING_DATE__C) AS MTMonth,
        COUNT(DISTINCT name) AS HomesClosed
    FROM SALESFORCE.HOMES_APPENDIX
    WHERE HOME_CLOSING_STATUS__C IN ('Closed', 'Wrapped')
    GROUP BY YEAR(HOME_CLOSING_DATE__C), MONTH(HOME_CLOSING_DATE__C)
) hc
ON ud.LTYear = hc.MTYear AND ud.LTMonth = hc.MTMonth
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_ACQUISITIONS'
        AND FIELD_NAME = 'DEED_RECIEVED_PERCENT'
) d
--ORDER BY PERIOD DESC;

UNION

SELECT 
    'KPI_ACQUISITIONS' AS CATEGORY,
    'INITIAL_RENTS_VS_UNDERWRITING_PERCENT' AS KPI,
    TO_DATE(DATE_TRUNC('MONTH', dtleasefrom)) AS PERIOD,
    ROUND(
        CASE 
            WHEN base_rent > 0 AND GPRent > 0 THEN base_rent / GPRent
            ELSE 0
        END, 
    4) AS DATA_POINT,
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
    FROM DATAHUB.PROPERTY_UNDERWRITING pu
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
--ORDER BY PERIOD DESC;

UNION

SELECT 
    'KPI_ACQUISITIONS' AS CATEGORY,
    'NEW_ACQUISITIONS_AVERAGE_DAYS_ON_MARKET' AS KPI,
    TO_DATE(DATE_TRUNC('MONTH', acquisition_date)) AS PERIOD,
    ROUND(AVG(DATEDIFF(day, acquisition_date, first_lease)), 2) AS DATA_POINT,
    d.KPI_TARGET AS TARGET_DATA_POINT,
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    d.REPORT_URL
FROM (
    SELECT 
        DISTINCT p.property_id,
        p.acquisition_date,
        MIN(l.move_in_date) OVER (PARTITION BY p.property_id ORDER BY l.move_in_date) AS first_lease
    FROM DATAHUB.PROPERTY p
    INNER JOIN DATAHUB.lease l 
        ON p.property_id = l.property_id 
    WHERE p.acquisition_date IS NOT NULL
      AND l.move_in_date IS NOT NULL
) a
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_ACQUISITIONS'
      AND FIELD_NAME = 'NEW_ACQUISITIONS_AVERAGE_DAYS_ON_MARKET'
) d
GROUP BY DATE_TRUNC('MONTH', acquisition_date), d.KPI_TARGET, d.DESCRIPTION, d.REPORT_URL
--ORDER BY PERIOD;


UNION


SELECT 
    'KPI_ACQUISITIONS' AS CATEGORY,
    'PORTFOLIO_NET_YIELD' AS KPI,
    TO_DATE(POST_MONTH) AS PERIOD,
    ROUND((SUM(ANNUALIZED_NET_YIELD) / COUNT(*)) * 12, 4) AS DATA_POINT,
    d.KPI_TARGET AS TARGET_DATA_POINT,
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    d.REPORT_URL
FROM (
    SELECT 
        b.Post_Month,
        CASE 
            WHEN IFNULL(bs.INVESTMENT_BASIS, 0) = 0 THEN NULL 
            ELSE b.Annualized_Net_Income / bs.INVESTMENT_BASIS
        END AS ANNUALIZED_NET_YIELD
    FROM (
        SELECT 
            a.Hppty AS hProperty,
            a.umonth AS Post_Month,
            a.BookName AS Book,
            SUM(a.Balance) * 12 AS Annualized_Net_Income 
        FROM (
            SELECT
                GLTOTAL.Hppty,
                GLTOTAL.umonth,
                Books.BookName,
                IFNULL(SUM(SMTD), 0) AS Balance
            FROM RAW_YARDI.GLTOTAL
            LEFT JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLTOTAL.HACCT = KL_ACCOUNT_MAP.hAcct
            LEFT JOIN RAW_YARDI.ACCTTREEDETAIL ON TRIM(KL_ACCOUNT_MAP.ACCOUNT_ID) = TRIM(ACCTTREEDETAIL.SCODE)
            LEFT JOIN RAW_YARDI.ACCTTREE ON ACCTTREE.HMY = ACCTTREEDETAIL.HTREE
            LEFT JOIN RAW_YARDI.Books ON Books.Book = GLTOTAL.IBOOK
            WHERE 
                ACCTTREE.SCODE = 'ysi_is'
                AND KL_ACCOUNT_MAP.BUDGET = 1
                AND GLTOTAL.IBOOK = 1
            GROUP BY 
                GLTOTAL.HACCT,
                GLTOTAL.umonth,
                KL_ACCOUNT_MAP.Financials_Category,
                KL_ACCOUNT_MAP.Financials_Subcategory,
                Books.BookName,
                GLTOTAL.Hppty
        ) a
        WHERE a.Balance <> 0
        GROUP BY 
            a.Hppty,
            a.umonth,
            a.BookName
    ) b
    LEFT JOIN RAW_YARDI.KL_PROPERTY p ON p.HPROPERTY = b.hProperty 
    LEFT JOIN RAW_YARDI.KL_BALANCE_SHEET bs 
        ON bs.hproperty = b.hProperty 
       AND TO_DATE(bs.POST_MONTH) = TO_DATE(b.Post_Month)
       AND bs.BOOK = 'Accrual'
    WHERE 
        p.acquisition_date IS NOT NULL
        AND p.ITYPE = 3
        AND p.yardi_id LIKE 'h%'
        AND b.Book = 'Accrual'
) yield_data
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_ACQUISITIONS'
      AND FIELD_NAME = 'PORTFOLIO_NET_YIELD'
) d
GROUP BY POST_MONTH, d.KPI_TARGET, d.DESCRIPTION, d.REPORT_URL
--ORDER BY PERIOD DESC;


UNION



SELECT 
    'KPI_ACQUISITIONS' AS CATEGORY,
    'PROJECTED_CLOSINGS_PER_MONTH' AS KPI,
    DATE_TRUNC('MONTH', h.home_closing_date__c) AS PERIOD,
    COUNT(DISTINCT h.name) AS DATA_POINT,
    d.KPI_TARGET AS TARGET_DATA_POINT,
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    d.REPORT_URL
FROM SALESFORCE.HOMES h
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_ACQUISITIONS'
      AND FIELD_NAME = 'PROJECTED_CLOSINGS_PER_MONTH'
) d
WHERE h.home_closing_date__c > CURRENT_DATE
GROUP BY PERIOD, d.KPI_TARGET, d.DESCRIPTION, d.REPORT_URL
--ORDER BY PERIOD;

UNION


SELECT 
    'KPI_ACQUISITIONS' AS CATEGORY,
    'RENEWAL_RENTS_VS_UNDERWRITING_PERCENT' AS KPI,
    DATE_TRUNC('MONTH', lr.dtleasefrom) AS PERIOD,
    ROUND(AVG(
        CASE 
            WHEN lr.base_rent > 0 AND (lr.GPRent) > 0 
                THEN lr.base_rent / lr.GPRent
            ELSE 0
        END
    ), 4) AS DATA_POINT,
    d.KPI_TARGET AS TARGET_DATA_POINT,
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    d.REPORT_URL
FROM (
    SELECT 
        pu.property_id,
        lh.lease_status,
        lh.base_rent,
        lh.dtleasefrom,
        (pu.GROSS_POTENTIAL_RENT / 12) AS GPRent,
        RANK() OVER (PARTITION BY pu.property_id ORDER BY lh.dtleasefrom ASC) AS rnk
    FROM DATAHUB.PROPERTY_UNDERWRITING pu
    INNER JOIN RAW_YARDI.KL_LEASE_HISTORY_TEMP lh 
        ON lh.hproperty = pu.property_id
    WHERE lh.lease_status = 'Current'
) lr
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_ACQUISITIONS'
      AND FIELD_NAME = 'RENEWAL_RENTS_VS_UNDERWRITING_PERCENT'
) d
WHERE lr.rnk > 1
  AND lr.dtleasefrom IS NOT NULL
GROUP BY PERIOD, d.KPI_TARGET, d.DESCRIPTION, d.REPORT_URL
ORDER BY CATEGORY,PERIOD;  

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_KPI_ACQUISITIONS;

