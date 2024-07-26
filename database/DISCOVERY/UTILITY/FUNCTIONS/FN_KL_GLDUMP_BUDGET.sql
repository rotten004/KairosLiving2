/*CHANGE*/

CREATE OR REPLACE FUNCTION UTILITY.FN_KL_GLDUMP_BUDGET ("StartDate" DATE, "EndDate" DATE)
RETURNS TABLE ("Account_Number" VARCHAR(16),"Account_Description" VARCHAR(16777216) ,"Financials_Category" VARCHAR(16777216) ,"Property" VARCHAR(16777216) ,"Property_Name" VARCHAR(16777216) ,"Period" DATE ,"Amount" NUMBER(38,6) ,"Book" VARCHAR(16777216) ,"Cost_Center" VARCHAR(16777216) ,"Cost_Center_Description" VARCHAR(16777216) ,"DNU_Intercompany_Segment" VARCHAR(16777216) ,"Intercompany_Segment" VARCHAR(16777216) ,"Dev_Deal" VARCHAR(16777216) ,"Dev_Deal_Description" VARCHAR(16777216),"State_Code" VARCHAR(16777216),"Financials_Subcategory" VARCHAR(16777216),"Budget_Category" VARCHAR(16777216),"Budget_Subcategory" VARCHAR(16777216))


/*  SET StartDate = TO_DATE('12/01/2022','AUTO');
    SET EndDate = TO_DATE('12/12/2022','AUTO'); */

    AS
    $$ 

SELECT 
RTRIM(ACCT.SCODE) AS "Account_Number",
ACCT.SDESC AS "Account_Description",
KL_ACCOUNT_MAP.Financials_Category AS "Financials_Category",
RTRIM(PROPERTY.SCODE) AS "Property",
PROPERTY.SADDR1 AS "Property_Name",
TO_DATE(GLTOTAL.UMONTH) AS "Period",
GLTOTAL.SBUDGET * (CASE WHEN ACCT.INORMALBALANCE = 0 THEN 1 ELSE -1 END) AS "Amount",
BOOKS.BookName AS "Book",
RTRIM(GLTOTAL.SSEGMENT4) AS "Cost_Center",
KL_Cost_Centers.Description  AS "Cost_Center_Description",
RTRIM(GLTOTAL.SSEGMENT1) AS "DNU_Intercompany_Segment",
RTRIM(GLTOTAL.SSEGMENT3) AS "Intercompany_Segment",
RTRIM(GLTOTAL.SSEGMENT5) AS "Dev_Deal",
KL_DEV_DEALS.Description AS "Dev_Deal_Description",
RTRIM(GLTOTAL.sSegment9) AS "State_Code",

/*Add additional mapping fields*/

KL_ACCOUNT_MAP.Financials_Subcategory AS "Financials_Subcategory",
KL_ACCOUNT_MAP.Budget_Category AS "Budget_Category",
KL_ACCOUNT_MAP.Budget_Subcategory AS "Budget_Subcategory"


FROM RAW_YARDI.GLTOTAL 
LEFT OUTER JOIN RAW_YARDI.PROPERTY ON GLTOTAL.Hppty = PROPERTY.hmy
LEFT OUTER JOIN RAW_YARDI.ACCT ON GLTOTAL.hACCT = ACCT.hmy
LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.HACCT = ACCT.HMY
LEFT OUTER JOIN RAW_YARDI.BOOKS ON BOOKS.BOOK = GLTOTAL.IBOOK
LEFT OUTER JOIN RAW_YARDI.KL_COST_CENTERS ON KL_COST_CENTERS.Cost_Center = RTRIM(GLTOTAL.ssegment4)
LEFT OUTER JOIN RAW_YARDI.KL_DEV_DEALS ON KL_DEV_DEALS.Dev_Deal = RTRIM(GLTOTAL.ssegment5)
where GLTOTAL.IBOOK NOT IN (0)
AND GLTOTAL.SBUDGET <> 0 
AND GLTOTAL.UMONTH >= StartDate
AND GLTOTAL.UMONTH < EndDate


    $$

    ;

    

/*ROLLBACK*/
DROP FUNCTION IF EXISTS UTILITY.FN_KL_GLDUMP_BUDGET (StartDate date, EndDate date);
            