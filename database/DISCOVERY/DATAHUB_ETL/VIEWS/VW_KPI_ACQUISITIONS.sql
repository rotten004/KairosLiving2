/*CHANGE*/
CREATE OR REPLACE VIEW DATAHUB_ETL.VW_KPI_ACQUISITIONS
AS 

--DEED_RECIEVED_PERCENT

SELECT
    'KPI_ACQUISITIONS' AS CATEGORY,
    'DEED_RECIEVED_PERCENT' AS KPI,
    TO_DATE(TO_CHAR(DATE_FROM_PARTS(COALESCE(hc.AllClosedYear, ud.FiveDaysYear), COALESCE(hc.AllClosedMonth, ud.FiveDaysMonth), 1), 'YYYY-MM-DD')) AS PERIOD,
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
    -- All homes closed in the month
    SELECT 
        YEAR(HOME_CLOSING_DATE__C) AS AllClosedYear, 
        MONTH(HOME_CLOSING_DATE__C) AS AllClosedMonth,
        COUNT(DISTINCT name) AS HomesClosed
    FROM SALESFORCE.HOMES_APPENDIX
    WHERE HOME_CLOSING_STATUS__C IN ('Closed', 'Wrapped')
    GROUP BY YEAR(HOME_CLOSING_DATE__C), MONTH(HOME_CLOSING_DATE__C)
) hc
left outer join
(
Select distinct year(HOME_CLOSING_DATE__C) FiveDaysYear , month(HOME_CLOSING_DATE__C) FiveDaysMonth, count(*) Under5Days
from
(
SELECT distinct  ABS(DATEDIFF(DAY, CASE
                         WHEN (First_Recording IS NULL
                             AND DeedExists ='Yes' )
                        THEN last_modified
                        WHEN First_Recording IS NOT NULL THEN First_Recording
                             ELSE '1/1/2020'
                         END, HOME_CLOSING_DATE__C)) Elapsed,*
FROM
  (SELECT distinct name,ID,
          case when recorded_deed__c is null then 'No' Else 'Yes' End DeedExists,
          HOME_CLOSING_DATE__C,
          last_value(lastmodifieddate) OVER (PARTITION BY ID
                                             ORDER BY lastmodifieddate DESC) AS Last_Modified,
        last_value(RECORDED_DEE_DOCUMENT_UPLOAD_TIME_STAMP__C) OVER (PARTITION BY ID
                                             ORDER BY RECORDED_DEE_DOCUMENT_UPLOAD_TIME_STAMP__C DESC) AS First_Recording
   FROM SALESFORCE.HOMES_APPENDIX
   WHERE recorded_deed__c IS NOT NULL
     OR RECORDED_DEE_DOCUMENT_UPLOAD_TIME_STAMP__C IS NOT NULL order by name--name ='100 Santiago Ct Lafayette LA 70507' and
) Homes_With_Deeds
where Elapsed <=5
) a
group by year(HOME_CLOSING_DATE__C), month(HOME_CLOSING_DATE__C)


) ud


ON ud.FiveDaysYear = hc.AllClosedYear AND ud.FiveDaysMonth = hc.AllClosedMonth
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_ACQUISITIONS'
        AND FIELD_NAME = 'DEED_RECIEVED_PERCENT'
) d


UNION

--INITIAL_RENTS_VS_UNDERWRITING_PERCENT


SELECT 
    'KPI_ACQUISITIONS' AS CATEGORY,
    'INITIAL_RENTS_VS_UNDERWRITING_PERCENT' AS KPI,
    TO_DATE(DATE_TRUNC('MONTH', dtleasefrom)) AS PERIOD,
    AVG(
        CASE 
            WHEN base_rent > 0 AND GPRent > 0 THEN base_rent / GPRent
            ELSE 0
        END
    ) AS DATA_POINT,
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
  Group by CATEGORY, KPI, Period, TARGET_DATA_POINT, DATA_POINT_DESCRIPTION,REPORT_URL


UNION

---NEW_ACQUISITIONS_AVERAGE_DAYS_ON_MARKET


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
      and p.acquisition_type ='New Build'
) a
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_ACQUISITIONS'
      AND FIELD_NAME = 'NEW_ACQUISITIONS_AVERAGE_DAYS_ON_MARKET'
) d
GROUP BY DATE_TRUNC('MONTH', acquisition_date), d.KPI_TARGET, d.DESCRIPTION, d.REPORT_URL


UNION

--PORTFOLIO_NET_YIELD_PG


SELECT 
    'KPI_ACQUISITIONS' AS CATEGORY,
    'PORTFOLIO_NET_YIELD_PG' AS KPI,
    TO_DATE(POST_MONTH) AS PERIOD,
    ROUND(-SUM(Annualized_Net_Income) / SUM(INVESTMENT_BASIS), 4) AS DATA_POINT,
    d.KPI_TARGET AS TARGET_DATA_POINT,
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    d.REPORT_URL
FROM (
    SELECT 
        b.Post_Month,
        b.Annualized_Net_Income,
        KL_BALANCE_SHEET.INVESTMENT_BASIS AS INVESTMENT_BASIS,
        IFNULL(KL_FORTRESS_ENDING_BASIS.PURCHASE_PRICE, KL_BALANCE_SHEET.PURCHASE_PRICE) 
            + IFNULL(KL_BALANCE_SHEET.ACQUISITION_COSTS, 0)
            + IFNULL(KL_FORTRESS_ENDING_BASIS.ACQUISITION_COSTS, 0)
            + IFNULL(KL_BALANCE_SHEET.HOLDING_COSTS, 0)
            + IFNULL(KL_FORTRESS_ENDING_BASIS.HOLDING_COSTS, 0)
            + IFNULL(KL_BALANCE_SHEET.non_qualified_renovation, 0)
            + IFNULL(KL_FORTRESS_ENDING_BASIS.NONQUALIFIED_RENOVATION, 0)
            + IFNULL(KL_BALANCE_SHEET.QUALIFIED_RENOVATION, 0)
            + IFNULL(KL_FORTRESS_ENDING_BASIS.QUALIFIED_RENOVATION, 0)
            + IFNULL(KL_BALANCE_SHEET.construction_management_fee, 0)
            + IFNULL(KL_FORTRESS_ENDING_BASIS.CONSTRUCTION_MANAGEMENT_FEE, 0)
            + IFNULL(KL_BALANCE_SHEET.CAPEX, 0)
            + IFNULL(KL_FORTRESS_ENDING_BASIS.CAPEX, 0) AS INITIAL_PURCHASE_PRICE_BASIS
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
                AND GLTOTAL.IBOOK <> 0 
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
        GROUP BY a.Hppty, a.umonth, a.BookName
    ) b 
    LEFT JOIN RAW_YARDI.KL_PROPERTY ON KL_PROPERTY.HPROPERTY = b.hProperty 
    LEFT JOIN RAW_YARDI.KL_BALANCE_SHEET ON KL_BALANCE_SHEET.hproperty = b.hProperty 
        AND TO_DATE(KL_BALANCE_SHEET.POST_MONTH) = TO_DATE(b.Post_Month) 
        AND KL_BALANCE_SHEET.BOOK = 'Accrual'  
    LEFT JOIN RAW_YARDI.KL_FORTRESS_ENDING_BASIS ON KL_FORTRESS_ENDING_BASIS.YARDI_ID = KL_PROPERTY.YARDI_ID 
    WHERE 
        acquisition_date IS NOT NULL
        AND ITYPE = 3
        AND KL_PROPERTY.yardi_id LIKE 'h%'
        AND b.book = 'Accrual'
) fin
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_ACQUISITIONS'
      AND FIELD_NAME = 'PORTFOLIO_NET_YIELD_PG'
) d
GROUP BY TO_DATE(POST_MONTH), d.KPI_TARGET, d.DESCRIPTION, d.REPORT_URL


UNION

--PORTFOLIO_NET_YIELD_FIG


SELECT 
    'KPI_ACQUISITIONS' AS CATEGORY,
    'PORTFOLIO_NET_YIELD_FIG' AS KPI,
    TO_DATE(POST_MONTH) AS PERIOD,
    ROUND((SUM(ANNUALIZED_NET_YIELD) / COUNT(*)) * 12, 4) AS DATA_POINT,
    d.KPI_TARGET AS TARGET_DATA_POINT,
    d.DESCRIPTION AS DATA_POINT_DESCRIPTION,
    d.REPORT_URL
FROM (
    SELECT 
        b.Post_Month,
        CASE 
            WHEN IFNULL(KL_BALANCE_SHEET.INVESTMENT_BASIS, 0) = 0 THEN NULL 
            ELSE b.Annualized_Net_Income / KL_BALANCE_SHEET.INVESTMENT_BASIS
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
            LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLTOTAL.HACCT = KL_ACCOUNT_MAP.hAcct
            LEFT OUTER JOIN RAW_YARDI.ACCTTREEDETAIL ON TRIM(KL_ACCOUNT_MAP.ACCOUNT_ID) = TRIM(ACCTTREEDETAIL.SCODE)
            LEFT OUTER JOIN RAW_YARDI.ACCTTREE ON ACCTTREE.HMY = ACCTTREEDETAIL.HTREE
            LEFT OUTER JOIN RAW_YARDI.Books ON Books.Book = GLTOTAL.IBOOK
            WHERE 
                ACCTTREE.SCODE = 'ysi_is'
                AND KL_ACCOUNT_MAP.BUDGET = 1
                AND GLTOTAL.IBOOK <> 0 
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
        GROUP BY a.Hppty, a.umonth, a.BookName
    ) b 
    LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY ON KL_PROPERTY.HPROPERTY = b.hProperty 
    LEFT OUTER JOIN RAW_YARDI.KL_BALANCE_SHEET ON KL_BALANCE_SHEET.hproperty = b.hProperty 
        AND TO_DATE(KL_BALANCE_SHEET.POST_MONTH) = TO_DATE(b.Post_Month) 
        AND KL_BALANCE_SHEET.BOOK = 'Accrual'                          
    WHERE 
        acquisition_date IS NOT NULL
        AND ITYPE = 3
        AND KL_PROPERTY.yardi_id LIKE 'h%'
        AND b.book = 'Accrual'
) net_yield
CROSS JOIN (
    SELECT DESCRIPTION, KPI_TARGET, REPORT_URL
    FROM DATAHUB.DATA_DICTIONARY
    WHERE TABLE_NAME = 'KPI_ACQUISITIONS'
      AND FIELD_NAME = 'PORTFOLIO_NET_YIELD_FIG'
) d
GROUP BY TO_DATE(POST_MONTH), d.KPI_TARGET, d.DESCRIPTION, d.REPORT_URL

UNION

--PROJECTED_CLOSINGS_PER_MONTH


SELECT 
    'KPI_ACQUISITIONS' AS CATEGORY,
    'PROJECTED_CLOSINGS_PER_MONTH' AS KPI,
   DATE_TRUNC('MONTH', h.home_closing_date__c) AS PERIOD,
   COUNT(DISTINCT h.name) AS DATA_POINT,
    -- h.home_closing_date__c,
    -- h.name,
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
 WHERE home_closing_date__c > CURRENT_DATE
  and home_closing_status__c in ('Closed', 'Under Contract','Closing Date Confirmed')
  and opportunity_stage__c <>'Deal Lost'
  and is_current=TRUE
  and name not in ('Test','TEST','test')
GROUP BY PERIOD, d.KPI_TARGET, d.DESCRIPTION, d.REPORT_URL


UNION

--RENEWAL_RENTS_VS_UNDERWRITING_PERCENT

SELECT 
    'KPI_ACQUISITIONS' AS CATEGORY,
    'INITIAL_RENTS_VS_UNDERWRITING_PERCENT' AS KPI,
    TO_DATE(DATE_TRUNC('MONTH', dtleasefrom)) AS PERIOD,
    AVG(ROUND(
        CASE 
            WHEN base_rent > 0 AND GPRent > 0 THEN base_rent / GPRent
            ELSE 0
        END, 
    4)) AS DATA_POINT,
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
WHERE lh.rnk >1
  AND dtleasefrom IS NOT NULL
   group by CATEGORY, KPI, PERIOD, TARGET_DATA_POINT, DATA_POINT_DESCRIPTION, REPORT_URL
ORDER BY CATEGORY,PERIOD; 
  

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_KPI_ACQUISITIONS;