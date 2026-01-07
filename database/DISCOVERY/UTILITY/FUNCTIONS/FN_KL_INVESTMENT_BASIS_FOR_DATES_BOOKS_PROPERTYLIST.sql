/*CHANGE*/

CREATE OR REPLACE FUNCTION UTILITY.FN_KL_INVESTMENT_BASIS_FOR_DATES_BOOKS_PROPERTYLIST (StartDate date, EndDate date, Book1 number, Book2 number, Book3 number, Book4 number, Book5 number, PropertyList varchar)
    RETURNS TABLE ("Calculation Period Start" date, "Calculation Period End" date, "Last Data Refresh" datetime, "Books Selected" varchar, "Yardi ID" varchar, "Actual Purchase Price" number(38,2), "Actual Acquisition Costs" number(38,2), "Prior Periods Holding Costs" number(38,2), "Current Period Holding Costs" number(38,2), "Actual Total Cost Basis (Pre-Rehab)" number(38,2), "Prior Periods CapEx" number(38,2), "Current Period CapEx" number(38,2), "Prior Periods Nonqualified Rehab Spend" number(38,2), "Current Period Nonqualified Rehab Spend" number(38,2), "Prior Periods Qualified Rehab Spend" number(38,2), "Current Period Qualified Rehab Spend" number(38,2), "Prior Periods Construction Management Fee" number(38,2), "Current Period Construction Management Fee" number(38,2), "Actual Total Investment Basis" number(38,2), "Cash Paid at Closing" number(38,2), "Total Rehab Spend" number(38,2), "Rehab Complete Date" datetime, "Est Rehab Budget" number(38,2), "Rehab Variance to Budget" number(38,2), "Security Deposit Balance" number(38,2), "Pet Deposit Balance" number(38,2), "Last Months Rent Balance" number(38,2), "Utility Deposit Balance" number(38,2), "Bad Debt Reserve" number(38,2), "Debt Outstanding" number(38,2), "Financed" varchar)



/*  SET StartDate = TO_DATE('10/01/2022','AUTO');
    SET EndDate = TO_DATE('10/31/2022','AUTO');
    SET Book1 = 1;
    SET Book2 = 999;
    SET Book3 = 999;
    SET Book4 = 999;
    SET Book5 = 999; */

    AS
    $$    

SELECT
	 StartDate AS "Calculation Period Start"
    ,EndDate AS "Calculation Period End"
	,TO_TIMESTAMP_NTZ(DataRefresh.LAST_ALTERED) AS "Last Data Refresh" 
    ,CONCAT(Book1.BOOKNAME,Book2.BOOKNAME,Book3.BOOKNAME,Book4.BOOKNAME,Book5.BOOKNAME) AS "Books Selected"
	,PROPERTY.SCODE AS "Yardi ID"

	,IFNULL(EndingBalance."Purchase Price",0.00) AS "Actual Purchase Price"
	,IFNULL(EndingBalance."Acquisition Costs",0.00) AS "Actual Acquisition Costs"
    
	,IFNULL(BeginingBalance."Holding Costs",0.00) AS "Prior Periods Holding Costs"
	,IFNULL(EndingBalance."Holding Costs",0.00) - IFNULL(BeginingBalance."Holding Costs",0.00) AS "Current Period Holding Costs"
    
	,IFNULL(EndingBalance."Purchase Price",0.00) 
		+ IFNULL(EndingBalance."Acquisition Costs",0.00) 
		+ IFNULL(EndingBalance."Holding Costs",0.00) 
		AS "Actual Total Cost Basis (Pre-Rehab)"

	,IFNULL(BeginingBalance."CapEx",0.00) AS "Prior Periods CapEx"
	,IFNULL(EndingBalance."CapEx",0.00) - IFNULL(BeginingBalance."CapEx",0.00) AS "Current Period CapEx"

	
	,IFNULL(BeginingBalance."Non Qualified Renovation",0.00) AS "Prior Periods Nonqualified Rehab Spend"
	,IFNULL(EndingBalance."Non Qualified Renovation",0.00) - IFNULL(BeginingBalance."Non Qualified Renovation",0.00) AS "Current Period Nonqualified Rehab Spend"


	,IFNULL(BeginingBalance."Qualified Renovation",0.00) AS "Prior Periods Qualified Rehab Spend"
	,IFNULL(EndingBalance."Qualified Renovation",0.00) - IFNULL(BeginingBalance."Qualified Renovation",0.00) AS "Current Period Qualified Rehab Spend"


	,IFNULL(BeginingBalance."Construction Management Fee",0.00) AS "Prior Periods Construction Management Fee"
	,IFNULL(EndingBalance."Construction Management Fee",0.00) - IFNULL(BeginingBalance."Construction Management Fee",0.00) AS "Current Period Construction Management Fee"

	,IFNULL(EndingBalance."Purchase Price",0.00) 
		+ IFNULL(EndingBalance."Acquisition Costs",0.00) 
		+ IFNULL(EndingBalance."Holding Costs",0.00)
		+ IFNULL(EndingBalance."CapEx",0.00)
		+ IFNULL(EndingBalance."Non Qualified Renovation",0.00)
		+ IFNULL(EndingBalance."Qualified Renovation",0.00)
		+ IFNULL(EndingBalance."Construction Management Fee",0.00)
		AS "Actual Total Investment Basis"

	,IFNULL(PROPBUT_Underwriting.CashPaid,0.00) AS "Cash Paid at Closing"

	,IFNULL(EndingBalance."Non Qualified Renovation",0.00)
		+ IFNULL(EndingBalance."Qualified Renovation",0.00)
		+ IFNULL(EndingBalance."Construction Management Fee",0.00)
		 AS "Total Rehab Spend"

	,KL_PROPERTY.Initial_Rehab_Completion AS "Rehab Complete Date"
	,IFNULL(PROPBUT_UNDERWRITING."REHABBUDGET",0.00) 
		+ IFNULL(PROPBUT_UNDERWRITING."CONSTRUCTIONFEE",0.00) 
		+ IFNULL(PROPBUT_UNDERWRITING."MARKETINGTECHCOSTS",0.00) 
		AS "Est Rehab Budget"
	,IFNULL(PROPBUT_UNDERWRITING."REHABBUDGET",0.00) 
		+ IFNULL(PROPBUT_UNDERWRITING."CONSTRUCTIONFEE",0.00) 
		+ IFNULL(PROPBUT_UNDERWRITING."MARKETINGTECHCOSTS",0.00)  
		- IFNULL(EndingBalance."Non Qualified Renovation",0.00)
		- IFNULL(EndingBalance."Qualified Renovation",0.00)
		- IFNULL(EndingBalance."Construction Management Fee",0.00)		
		AS "Rehab Variance to Budget"

	,CASE WHEN LEFT(PROPERTY.SCODE,1) NOT IN('h','u') THEN 0 ELSE IFNULL(EndingBalance."Security Deposit",0.00) END AS "Security Deposit Balance" -- Updated 7.7.2021 to make entities = 0  
	,CASE WHEN LEFT(PROPERTY.SCODE,1) NOT IN('h','u') THEN 0 ELSE IFNULL(EndingBalance."Pet Deposit",0.00) END AS "Pet Deposit Balance" -- Updated 7.7.2021 to make entities = 0 
	,CASE WHEN LEFT(PROPERTY.SCODE,1) NOT IN('h','u') THEN 0 ELSE IFNULL(EndingBalance."Last Months Rent",0.00) END  AS "Last Months Rent Balance" -- Updated 7.7.2021 to make entities = 0 
	,CASE WHEN LEFT(PROPERTY.SCODE,1) NOT IN('h','u') THEN 0 ELSE IFNULL(EndingBalance."Utility Deposit",0.00) END AS "Utility Deposit Balance" -- Updated 7.7.2021 to make entities = 0 
	,IFNULL(EndingBalance."Allowance for Doubtful Accounts",0.00) AS "Bad Debt Reserve"
	,IFNULL(EndingBalance."Debt Outstanding",0.00) AS "Debt Outstanding"
	,CASE WHEN LINE.HMY IS NULL THEN 'Not Financed' ELSE 'Financed' END AS "Financed"
FROM RAW_YARDI.PROPERTY
LEFT OUTER JOIN RAW_YARDI.UNIT ON PROPERTY.HMY = UNIT.HPROPERTY
LEFT OUTER JOIN RAW_YARDI.ATTRIBUTES ON PROPERTY.HMY = ATTRIBUTES.HPROP
LEFT OUTER JOIN RAW_YARDI.SFHHome ON PROPERTY.HMY = SFHHome.hProperty
LEFT OUTER JOIN RAW_YARDI.PROPBUT_UNDERWRITING ON PROPERTY.HMY = PROPBUT_UNDERWRITING.HCODE
LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY ON KL_PROPERTY.Yardi_ID = PROPERTY.SCODE
LEFT OUTER JOIN 
	(SELECT 
			 a.Hppty
			,SUM(CASE WHEN a.Financials_Category = 'Purchase Price' THEN a.Balance ELSE 0 END) AS "Purchase Price"
			,SUM(CASE WHEN a.Financials_Category = 'Acquisition Cost' THEN a.Balance ELSE 0 END) AS "Acquisition Costs"
			,SUM(CASE WHEN a.Financials_Category = 'Holding Costs' THEN a.Balance ELSE 0 END) AS "Holding Costs"
			,SUM(CASE WHEN a.Financials_Subcategory = 'Qualified Renovation' THEN a.Balance ELSE 0 END) AS "Qualified Renovation"
			,SUM(CASE WHEN a.Financials_Subcategory = 'Non Qualified Renovation' THEN a.Balance ELSE 0 END) AS "Non Qualified Renovation"
			,SUM(CASE WHEN a.Financials_Subcategory = 'Construction Management Fee' THEN a.Balance ELSE 0 END) AS "Construction Management Fee"
			,SUM(CASE WHEN a.Financials_Subcategory = 'Security Deposit' THEN a.Balance ELSE 0 END) AS "Security Deposit"
			,SUM(CASE WHEN a.Financials_Subcategory = 'Pet Deposit' THEN a.Balance ELSE 0 END) AS "Pet Deposit"
			,SUM(CASE WHEN a.Financials_Subcategory = 'Utility Deposit' THEN a.Balance ELSE 0 END) AS "Utility Deposit"
			,SUM(CASE WHEN a.HACCT = 507 THEN a.Balance ELSE 0 END) AS "Last Months Rent" /*Prepaid Last Months Rent*/
			,SUM(CASE WHEN a.Financials_Category = 'CapEx' THEN a.Balance ELSE 0 END) AS "CapEx"
			,SUM(CASE WHEN a.Financials_Subcategory = 'Allowance for Doubtful Accounts' THEN a.Balance ELSE 0 END) AS "Allowance for Doubtful Accounts"
			,SUM(CASE WHEN a.Financials_Category = 'Debt Outstanding' THEN a.Balance ELSE 0 END) AS "Debt Outstanding"
			,SUM(CASE WHEN a.Financials_Category = 'Market Value Adjustment' THEN a.Balance ELSE 0 END) AS "Market Value Adjustment"
		FROM 
			(SELECT

					 GLTOTAL.Hppty
					,GLTOTAL.HACCT
					,KL_ACCOUNT_MAP.Financials_Category
					,KL_ACCOUNT_MAP.Financials_Subcategory
					,(IFNULL(SUM(SBEGIN),0.00) + IFNULL(SUM(SMTD),0.00)) * MAX(KL_ACCOUNT_MAP.Balance) AS Balance
				FROM RAW_YARDI.GLTOTAL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLTOTAL.HACCT = KL_ACCOUNT_MAP.hAcct
				WHERE IBOOK IN (Book1, Book2, Book3, Book4, Book5)
				AND UMONTH IN (SELECT MAX(umonth) FROM RAW_YARDI.GLTOTAL WHERE UMONTH <= EndDate)
				AND (KL_ACCOUNT_MAP.Financials_Category IN ('Purchase Price', 'Acquisition Cost', 'Holding Costs', 'CapEx', 'Debt Outstanding', 'Market Value Adjustment', 'Renovation', 'Deposit') 
					OR KL_ACCOUNT_MAP.Financials_Subcategory IN('Allowance for Doubtful Accounts') OR KL_ACCOUNT_MAP.HACCT = 507)
				GROUP BY 
					 GLTOTAL.HACCT
					,KL_ACCOUNT_MAP.Financials_Category
					,KL_ACCOUNT_MAP.Financials_Subcategory
					,GLTOTAL.Hppty) a
		GROUP BY a.Hppty) EndingBalance ON EndingBalance.Hppty = PROPERTY.HMY
LEFT OUTER JOIN 
	(SELECT 
			 a.Hppty
			,SUM(CASE WHEN a.Financials_Category = 'Purchase Price' THEN a.Balance ELSE 0 END) AS "Purchase Price"
			,SUM(CASE WHEN a.Financials_Category = 'Acquisition Cost' THEN a.Balance ELSE 0 END) AS "Acquisition Costs"
			,SUM(CASE WHEN a.Financials_Category = 'Holding Costs' THEN a.Balance ELSE 0 END) AS "Holding Costs"
			,SUM(CASE WHEN a.Financials_Subcategory = 'Qualified Renovation' THEN a.Balance ELSE 0 END) AS "Qualified Renovation"
			,SUM(CASE WHEN a.Financials_Subcategory = 'Non Qualified Renovation' THEN a.Balance ELSE 0 END) AS "Non Qualified Renovation"
			,SUM(CASE WHEN a.Financials_Subcategory = 'Construction Management Fee' THEN a.Balance ELSE 0 END) AS "Construction Management Fee"
			,SUM(CASE WHEN a.Financials_Subcategory = 'Security Deposit' THEN a.Balance ELSE 0 END) AS "Security Deposit"
			,SUM(CASE WHEN a.Financials_Subcategory = 'Pet Deposit' THEN a.Balance ELSE 0 END) AS "Pet Deposit"
			,SUM(CASE WHEN a.Financials_Subcategory = 'Utility Deposit' THEN a.Balance ELSE 0 END) AS "Utility Deposit"
			,SUM(CASE WHEN a.HACCT = 507 THEN a.Balance ELSE 0 END) AS "Last Months Rent" /*Prepaid Last Months Rent*/
			,SUM(CASE WHEN a.Financials_Category = 'CapEx' THEN a.Balance ELSE 0 END) AS "CapEx"
			,SUM(CASE WHEN a.Financials_Subcategory = 'Allowance for Doubtful Accounts' THEN a.Balance ELSE 0 END) AS "Allowance for Doubtful Accounts"
			,SUM(CASE WHEN a.Financials_Category = 'Debt Outstanding' THEN a.Balance ELSE 0 END) AS "Debt Outstanding"
			,SUM(CASE WHEN a.Financials_Category = 'Market Value Adjustment' THEN a.Balance ELSE 0 END) AS "Market Value Adjustment"
		FROM 
			(SELECT

					 GLTOTAL.Hppty
					,GLTOTAL.HACCT
					,KL_ACCOUNT_MAP.Financials_Category
					,KL_ACCOUNT_MAP.Financials_Subcategory
					,(IFNULL(SUM(SBEGIN),0.00) + IFNULL(SUM(SMTD),0.00)) * MAX(KL_ACCOUNT_MAP.Balance) AS Balance
				FROM RAW_YARDI.GLTOTAL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLTOTAL.HACCT = KL_ACCOUNT_MAP.hAcct
				WHERE IBOOK IN (Book1, Book2, Book3, Book4, Book5)
				AND UMONTH IN (SELECT MAX(umonth) FROM RAW_YARDI.GLTOTAL WHERE UMONTH < StartDate)
				AND (KL_ACCOUNT_MAP.Financials_Category IN ('Purchase Price', 'Acquisition Cost', 'Holding Costs', 'CapEx', 'Debt Outstanding', 'Market Value Adjustment', 'Renovation', 'Deposit') 
					OR KL_ACCOUNT_MAP.Financials_Subcategory IN('Allowance for Doubtful Accounts') OR KL_ACCOUNT_MAP.HACCT = 507)
				GROUP BY 
					 GLTOTAL.HACCT
					,KL_ACCOUNT_MAP.Financials_Category
					,KL_ACCOUNT_MAP.Financials_Subcategory
					,GLTOTAL.Hppty) a
		GROUP BY a.Hppty) BeginingBalance ON BeginingBalance.Hppty = PROPERTY.HMY
LEFT OUTER JOIN 
		(SELECT 
				HCODE
				,MAX(HMY) AS HMY
				FROM RAW_YARDI.PROPBUT_FINANCING 
			WHERE 
			amountFinanced > 0 
			AND (dtPayOff IS NULL OR dtPayOff > EndDate)
			AND dtFinanced <= EndDate
			GROUP BY HCODE) LINE ON LINE.HCODE = PROPERTY.HMY
LEFT OUTER JOIN
    (SELECT MAX(LAST_ALTERED) AS LAST_ALTERED
              FROM INFORMATION_SCHEMA."TABLES"
              WHERE TABLE_CATALOG = CURRENT_DATABASE()
              AND TABLE_SCHEMA = 'RAW_YARDI') DataRefresh ON 1=1     

LEFT OUTER JOIN (SELECT BOOKNAME FROM RAW_YARDI.BOOKS WHERE BOOK = Book1) Book1
LEFT OUTER JOIN (SELECT CONCAT('^',BOOKNAME) AS BOOKNAME FROM RAW_YARDI.BOOKS WHERE BOOK = Book2) Book2
LEFT OUTER JOIN (SELECT CONCAT('^',BOOKNAME) AS BOOKNAME FROM RAW_YARDI.BOOKS WHERE BOOK = Book3) Book3
LEFT OUTER JOIN (SELECT CONCAT('^',BOOKNAME) AS BOOKNAME FROM RAW_YARDI.BOOKS WHERE BOOK = Book4) Book4
LEFT OUTER JOIN (SELECT CONCAT('^',BOOKNAME) AS BOOKNAME FROM RAW_YARDI.BOOKS WHERE BOOK = Book5) Book5
			  
WHERE 
	(PROPERTY.ITYPE = 3
		AND IFNULL(KL_PROPERTY.SALE_DATE,'12/31/2999') > EndDate
        AND PROPERTY.HMY IN (SELECT DISTINCT HPROPERTY FROM RAW_YARDI.LISTPROP2 WHERE HPROPLIST IN (SELECT hmy FROM RAW_YARDI.PROPERTY WHERE RTRIM(SCODE) = RTRIM(PropertyList)))
        AND ((KL_PROPERTY.ACQUISITION_DATE <= EndDate AND LEFT(PROPERTY.SCODE,1) ='h')
            OR  (IFNULL(KL_PROPERTY.INVESTMENT_TYPE,'Entity') <> 'Rent' AND KL_PROPERTY.ACQUISITION_DATE IS NULL))
	)
    
    $$
    
    ;
    
/*ROLLBACK*/
DROP FUNCTION IF EXISTS UTILITY.FN_KL_INVESTMENT_BASIS_FOR_DATES_BOOKS_PROPERTYLIST (StartDate date, EndDate date, Book1 number, Book2 number, Book3 number, Book4 number, Book5 number, PropertyList varchar);
    
    