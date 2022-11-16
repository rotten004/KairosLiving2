/*CHANGE*/
CREATE OR REPLACE FUNCTION UTILITY.FN_KL_MONTHLY_DATA_TAPE_FOR_DATE_BOOKS (CalculationPeriod date, Book1 number, Book2 number, Book3 number, Book4 number, Book5 number)    
    RETURNS TABLE ("Calculation Period" date, "Last Data Refresh" datetime, "Books Selected" varchar, "Yardi ID" varchar, "Address" varchar, "Legal Entity" varchar, "Deal Name" varchar, "Acquisition Source" varchar, "Acquisition Status" varchar, "Acquisition Date" datetime, "Months Since Acquisition" number, "Stabilization Date" datetime, "Placed In Service Date" datetime, "County" varchar, "City" varchar, "State" varchar, "Zipcode" varchar, "MSA" varchar, "Property Type" varchar, "Year Built" number, "Square Feet" number, "Bedrooms" number, "Bathrooms" number, "Pool" varchar, "Actual Purchase Price" number, "Actual Acquisition Costs" number, "Prior Periods Holding Costs" number, "Current Period Holding Costs" number, "Actual Total Cost Basis (Pre-Rehab)" number, "Prior Periods CapEx" number, "Current Period CapEx" number, "Prior Periods Nonqualified Rehab Spend" number, "Current Period Nonqualified Rehab Spend" number, "Prior Periods Qualified Rehab Spend" number, "Current Period Qualified Rehab Spend" number, "Prior Periods Construction Management Fee" number, "Current Period Construction Management Fee" number, "Actual Total Investment Basis" number, "Cash Paid at Closing" number, "Total Rehab Spend" number, "Est Rehab Budget" number, "Rehab Variance to Budget" number, "Security Deposit Balance" number, "Pet Deposit Balance" number, "Last Months Rent Balance" number, "Utility Deposit Balance" number, "Occupancy Status" varchar, "Last Move Out (Vacant Properties)" datetime, "Organic or Inherited" varchar, "Subsidy or Market" varchar, "Rent (Per Month)" number, "Additional Recurring Charges (Per Month)" number, "Total Recurring Charges (Per Month)" number, "Upcoming Move Out Date" datetime, "Lease Start" datetime, "Lease End" datetime, "Lease Term (Months)" number, "Remaining Term (Months)" number, "Renewal or Original Lease" varchar, "MTM" varchar, "MTM Charges (Per Month)" number, "STL Charges (Per Month)" number, "Lease Renewal Date" datetime, "Delinquent" varchar, "In Eviction" varchar, "Rent" number, "Additional Rent" number, "Rent Adjustments and Credits" number, "Early Termination Rent" number, "Gross Rent" number, "Owner Ancillary Fees" number, "Manager Ancillary Fees" number, "Owner Ancillary Fees - Utility Income" number, "Manager Ancillary Fees - Utility Income" number, "Damages Income" number, "Other Income" number, "Gross Income" number, "Bad Debt" number, "Bad Debt (Excluded from Management Fee)" number, "Total Bad Debt" number, "Total Revenue" number, "Repairs and Maintenance" number, "Turnover" number, "Property Management Fees" number, "Lease Fees" number, "Renewal Fees" number, "Manager Ancillary Fee Expense" number, "Insurance" number, "HOA" number, "Utilities" number, "Taxes" number, "Marketing" number, "Broker Fees" number, "Administrative" number, "Other Expenses" number, "Total Property Expenses" number, "Net Operating Income" number, "Asset Management Fee" number, "Interest Income" number, "Bank Charges" number, "Misc Fund Expenses" number, "Debt Expense" number, "Net Income" number)
    
/*  SET CalculationPeriod = TO_DATE('10/31/2022','AUTO');
    SET Book1 = 1;
    SET Book2 = 999;
    SET Book3 = 999;
    SET Book4 = 999;
    SET Book5 = 999; */

    AS
    $$

SELECT 
	CalculationPeriod AS "Calculation Period"
	,TO_TIMESTAMP_NTZ(DataRefresh.LAST_ALTERED) AS "Last Data Refresh" 
    ,CONCAT(Book1.BOOKNAME,Book2.BOOKNAME,Book3.BOOKNAME,Book4.BOOKNAME,Book5.BOOKNAME) AS "Books Selected"
	,KL_PROPERTY."YARDI_ID" AS "Yardi ID"
	,KL_PROPERTY."ADDRESS" AS "Address"
	,KL_PROPERTY."LEGAL_ENTITY" AS "Legal Entity"
	,KL_PROPERTY."DEAL_NAME" AS "Deal Name"
	,KL_PROPERTY."ACQUISITION_SOURCE" AS "Acquisition Source"
	,KL_PROPERTY."ACQUISITION_STATUS" AS "Acquisition Status"
	,KL_PROPERTY."ACQUISITION_DATE" AS "Acquisition Date"
	,ROUND(DATEDIFF(DAY,KL_PROPERTY."ACQUISITION_DATE", CalculationPeriod)/30,0) AS "Months Since Acquisition"
	,KL_PROPERTY."STABILIZATION_DATE" AS "Stabilization Date"
	,KL_PROPERTY."IN_SERVICE_DATE" AS "Placed In Service Date"
	,KL_PROPERTY."COUNTY" AS "County"
	,KL_PROPERTY."CITY" AS "City"
	,KL_PROPERTY."STATE" AS "State"
	,KL_PROPERTY."ZIPCODE" AS "Zipcode"
	,KL_PROPERTY."MARKET_MSA" AS "MSA"
	,KL_PROPERTY."PROPERTY_TYPE" AS "Property Type"
	,IFNULL(KL_PROPERTY."YEAR_BUILT",0) AS "Year Built"
	,IFNULL(KL_PROPERTY."SQUARE_FEET",0) AS "Square Feet"
	,IFNULL(KL_PROPERTY."BEDROOMS",0) AS "Bedrooms"
	,IFNULL(KL_PROPERTY."BATHROOMS",0) AS "Bathrooms"
	,KL_PROPERTY."POOL" AS "Pool"
	,KL_INVESTMENT_BASIS."Actual Purchase Price"
	,KL_INVESTMENT_BASIS."Actual Acquisition Costs"
	,KL_INVESTMENT_BASIS."Prior Periods Holding Costs"
	,KL_INVESTMENT_BASIS."Current Period Holding Costs"
	,KL_INVESTMENT_BASIS."Actual Total Cost Basis (Pre-Rehab)"
	,KL_INVESTMENT_BASIS."Prior Periods CapEx"
	,KL_INVESTMENT_BASIS."Current Period CapEx"
	,KL_INVESTMENT_BASIS."Prior Periods Nonqualified Rehab Spend"
	,KL_INVESTMENT_BASIS."Current Period Nonqualified Rehab Spend"
	,KL_INVESTMENT_BASIS."Prior Periods Qualified Rehab Spend"
	,KL_INVESTMENT_BASIS."Current Period Qualified Rehab Spend"
	,KL_INVESTMENT_BASIS."Prior Periods Construction Management Fee"
	,KL_INVESTMENT_BASIS."Current Period Construction Management Fee"
	,KL_INVESTMENT_BASIS."Actual Total Investment Basis"
	,KL_INVESTMENT_BASIS."Cash Paid at Closing"
	,KL_INVESTMENT_BASIS."Total Rehab Spend"
	,KL_INVESTMENT_BASIS."Est Rehab Budget"
	,KL_INVESTMENT_BASIS."Rehab Variance to Budget"
	,KL_INVESTMENT_BASIS."Security Deposit Balance"
	,KL_INVESTMENT_BASIS."Pet Deposit Balance"
	,KL_INVESTMENT_BASIS."Last Months Rent Balance"
	,KL_INVESTMENT_BASIS."Utility Deposit Balance"
	,KL_RENT_ROLL."Occupancy Status"
	,PastTenants."Last Move Out" AS "Last Move Out (Vacant Properties)"
	,KL_RENT_ROLL."Organic or Inherited"
	,KL_RENT_ROLL."Subsidy or Market"
	,IFNULL(KL_RENT_ROLL."Rent (Per Month)",0) AS "Rent (Per Month)"
	,IFNULL(KL_RENT_ROLL."Additional Recurring Charges (Per Month)",0) + IFNULL(KL_RENT_ROLL."MTM Charges (Per Month)",0) + IFNULL(KL_RENT_ROLL."STL Charges (Per Month)",0) AS "Additional Recurring Charges (Per Month)"
	,IFNULL(KL_RENT_ROLL."Rent (Per Month)",0) + IFNULL(KL_RENT_ROLL."Additional Recurring Charges (Per Month)",0) + IFNULL(KL_RENT_ROLL."MTM Charges (Per Month)",0) + IFNULL(KL_RENT_ROLL."STL Charges (Per Month)",0)  "Total Recurring Charges (Per Month)"
	,KL_RENT_ROLL."Upcoming Move Out Date"
	,KL_RENT_ROLL."Lease Start"
	,KL_RENT_ROLL."Lease End"
	,IFNULL(KL_RENT_ROLL."Lease Term (Months)",0) AS "Lease Term (Months)"
	,IFNULL(KL_RENT_ROLL."Remaining Term (Months)",0) AS "Remaining Term (Months)"
	,CASE WHEN KL_RENT_ROLL."Occupancy Status" = 'Vacant' THEN NULL 
		 WHEN KL_RENT_ROLL."Occupancy Status" IS NULL THEN NULL 	
		  WHEN KL_RENT_ROLL."Lease Start" IS NULL THEN 'Month to Month'
		  WHEN DATEDIFF(DAY,KL_RENT_ROLL."Move In Date","Lease Start") > 30 THEN 'Renewal' 
		  ELSE 'Original Lease' END AS "Renewal or Original Lease"
	,CASE WHEN KL_RENT_ROLL."Occupancy Status" = 'Vacant' THEN NULL 
		  ELSE KL_RENT_ROLL."MTM" END AS "MTM"
	,IFNULL(KL_RENT_ROLL."MTM Charges (Per Month)",0) AS "MTM Charges (Per Month)"
	,IFNULL(KL_RENT_ROLL."STL Charges (Per Month)",0) AS "STL Charges (Per Month)"
	,KL_RENT_ROLL."Lease Renewal Date"
	,Balance.Delqinquent AS "Delinquent" --KL_RENT_ROLL."Delinquent"
	,CASE WHEN m3.SACTIVITY = 'Evictions' THEN 'Yes' ELSE NULL END AS "In Eviction" --,KL_RENT_ROLL."In Eviction"
	,KL_FINANCIAL_PERFORMANCE."Rent"
	,KL_FINANCIAL_PERFORMANCE."Additional Rent"
	,KL_FINANCIAL_PERFORMANCE."Rent Adjustments and Credits"
	,KL_FINANCIAL_PERFORMANCE."Early Termination Rent"
	,KL_FINANCIAL_PERFORMANCE."Gross Rent"
	,KL_FINANCIAL_PERFORMANCE."Owner Ancillary Fees"
	,KL_FINANCIAL_PERFORMANCE."Manager Ancillary Fees"
	,KL_FINANCIAL_PERFORMANCE."Owner Ancillary Fees - Utility Income"
	,KL_FINANCIAL_PERFORMANCE."Manager Ancillary Fees - Utility Income"
	,KL_FINANCIAL_PERFORMANCE."Damages Income" -- Added 10.13.2021
	,KL_FINANCIAL_PERFORMANCE."Other Income"
	,KL_FINANCIAL_PERFORMANCE."Gross Income"
	,KL_FINANCIAL_PERFORMANCE."Bad Debt"
	,KL_FINANCIAL_PERFORMANCE."Bad Debt (Excluded from Management Fee)" -- Added 10.13.2021
	,IFNULL(KL_FINANCIAL_PERFORMANCE."Bad Debt",0) + IFNULL(KL_FINANCIAL_PERFORMANCE."Bad Debt (Excluded from Management Fee)",0) AS "Total Bad Debt" -- Added 11.10.2021
	,KL_FINANCIAL_PERFORMANCE."Total Revenue"
	,KL_FINANCIAL_PERFORMANCE."Repairs and Maintenance"
	,KL_FINANCIAL_PERFORMANCE."Turnover"
	,KL_FINANCIAL_PERFORMANCE."Property Management Fees"
	,KL_FINANCIAL_PERFORMANCE."Lease Fees"
	,KL_FINANCIAL_PERFORMANCE."Renewal Fees"
	,KL_FINANCIAL_PERFORMANCE."Manager Ancillary Fee Expense"
	,KL_FINANCIAL_PERFORMANCE."Insurance"
	,KL_FINANCIAL_PERFORMANCE."HOA"
	,KL_FINANCIAL_PERFORMANCE."Utilities"
	,KL_FINANCIAL_PERFORMANCE."Taxes"
	,KL_FINANCIAL_PERFORMANCE."Marketing"
	,KL_FINANCIAL_PERFORMANCE."Broker Fees"
	,KL_FINANCIAL_PERFORMANCE."Administrative"
	,KL_FINANCIAL_PERFORMANCE."Other Expenses"
	,KL_FINANCIAL_PERFORMANCE."Total Property Expenses"
	,KL_FINANCIAL_PERFORMANCE."Net Operating Income"
	,KL_FINANCIAL_PERFORMANCE."Asset Management Fee"
	,KL_FINANCIAL_PERFORMANCE."Interest Income"
	,KL_FINANCIAL_PERFORMANCE."Bank Charges"
	,KL_FINANCIAL_PERFORMANCE."Misc Fund Expenses"
	,KL_FINANCIAL_PERFORMANCE."Debt Expense"
	,KL_FINANCIAL_PERFORMANCE."Net Income"


FROM RAW_YARDI.KL_PROPERTY 
LEFT OUTER JOIN TABLE(UTILITY.FN_KL_INVESTMENT_BASIS_FOR_DATES_BOOKS(date_trunc('MONTH', CalculationPeriod)::date,CalculationPeriod::date,Book1::number,Book2::number,Book3::number,Book4::number,Book4::number)) KL_INVESTMENT_BASIS ON KL_PROPERTY.Yardi_ID = KL_INVESTMENT_BASIS."Yardi ID"
LEFT OUTER JOIN TABLE(UTILITY.FN_KL_RENT_ROLL_FOR_DATE((CalculationPeriod)::date)) KL_RENT_ROLL ON KL_PROPERTY.Yardi_ID = KL_RENT_ROLL."Yardi ID"
LEFT OUTER JOIN TABLE(UTILITY.FN_KL_FINANCIAL_PERFORMANCE_FOR_DATES_BOOKS(date_trunc('MONTH', CalculationPeriod)::date,CalculationPeriod::date,Book1::number,Book2::number,Book3::number,Book4::number,Book5::number)) KL_FINANCIAL_PERFORMANCE ON KL_PROPERTY.Yardi_ID = KL_FINANCIAL_PERFORMANCE."Yardi ID"
LEFT OUTER JOIN 
	(SELECT HPROPERTY
			,MAX(DTMOVEOUT) "Last Move Out"
			FROM RAW_YARDI.TENANT 
			WHERE ISTATUS = 1
			AND SLASTNAME <> 'Test'
			AND DTMOVEOUT <= CalculationPeriod
			GROUP BY HPROPERTY) PastTenants ON PastTenants.HPROPERTY = KL_PROPERTY.hProperty 
LEFT OUTER JOIN RAW_YARDI.TENANT ON KL_RENT_ROLL."Resident ID" = TENANT.SCODE
LEFT OUTER JOIN 
		(SELECT  
			hPerson
			,dtPeriod AS Period
			,SUM(cAmountOwed) AS Balance
			,'Yes' AS Delqinquent 
		FROM RAW_YARDI.tenantaging_charge
		WHERE MONTH(dtPeriod) = MONTH(CalculationPeriod) AND YEAR(dtperiod) = YEAR(CalculationPeriod)
		AND cAmountOwed > 0
		GROUP BY hPerson, dtPeriod) Balance ON Balance.hPerson = TENANT.HMYPERSON
LEFT OUTER JOIN 
	(select m.hmy, 
	   m.hfilercd as hfilercdx, 
	   m.stext,
	   m.udate,
	   m.sactivity,	
	   m.sresult 
	   from RAW_YARDI.memo m
	   inner join (select max(hmy) m1hmy, 
					hfilercd 
					from RAW_YARDI.memo m1 
					where ifiletype = 1 AND 
					sactivity IN ('Collections', 'Billing - Non Collections', 'Evictions', 'Promise to Pay', 'Payment Plan', 'HAP Collections','NOE Served', 'Hunter Warfield')
					AND m1.udate <= CalculationPeriod
		group by hfilercd) collect_memo on m.hmy = collect_memo.m1hmy) m3 on m3.hfilercdx = TENANT.HMYPERSON
LEFT OUTER JOIN
    (SELECT MIN(LAST_ALTERED) AS LAST_ALTERED
              FROM INFORMATION_SCHEMA."TABLES"
              WHERE TABLE_CATALOG = CURRENT_DATABASE()
              AND TABLE_SCHEMA = 'RAW_YARDI') DataRefresh ON 1=1  		
			  
LEFT OUTER JOIN (SELECT BOOKNAME FROM RAW_YARDI.BOOKS WHERE BOOK = Book1) Book1
LEFT OUTER JOIN (SELECT CONCAT('^',BOOKNAME) AS BOOKNAME FROM RAW_YARDI.BOOKS WHERE BOOK = Book2) Book2
LEFT OUTER JOIN (SELECT CONCAT('^',BOOKNAME) AS BOOKNAME FROM RAW_YARDI.BOOKS WHERE BOOK = Book3) Book3
LEFT OUTER JOIN (SELECT CONCAT('^',BOOKNAME) AS BOOKNAME FROM RAW_YARDI.BOOKS WHERE BOOK = Book4) Book4
LEFT OUTER JOIN (SELECT CONCAT('^',BOOKNAME) AS BOOKNAME FROM RAW_YARDI.BOOKS WHERE BOOK = Book5) Book5			  
			  
		
WHERE (LEFT(KL_PROPERTY.Yardi_ID,1) IN('h') AND KL_PROPERTY.Acquisition_Date <= CalculationPeriod)
	OR KL_PROPERTY.Yardi_ID IN ('cfklcorp','cfkl191 ','cfklgseo','cfkl201 ','cfklhoa ','cfkl192 ','cfkl212 ','cfklsfr ','cfkldep ','sfrkljv ','cfmseo  ','cfpurch ','cfklfort')
	OR LEFT(KL_PROPERTY.Yardi_ID,1) IN('u')
    
    $$;

/*ROLLBACK*/
DROP FUNCTION IF EXISTS UTILITY.FN_KL_MONTHLY_DATA_TAPE_FOR_DATE_BOOKS (CalculationPeriod date, Book1 number, Book2 number, Book3 number, Book4 number, Book5 number)
;

	

