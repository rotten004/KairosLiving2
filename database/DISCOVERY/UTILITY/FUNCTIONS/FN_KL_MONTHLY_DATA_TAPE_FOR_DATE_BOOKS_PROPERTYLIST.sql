/*CHANGE*/
CREATE OR REPLACE FUNCTION UTILITY.FN_KL_MONTHLY_DATA_TAPE_FOR_DATE_BOOKS_PROPERTYLIST (CalculationPeriod date, Book1 number, Book2 number, Book3 number, Book4 number, Book5 number, PropertyList varchar)    
    RETURNS TABLE ("Calculation Period" date, "Last Data Refresh" datetime, "Books Selected" varchar, "Yardi ID" varchar, "Address" varchar, "Legal Entity" varchar, "Deal Name" varchar, "Acquisition Source" varchar, "Acquisition Status" varchar, "Acquisition Date" datetime, "Months Since Acquisition" number(38,2), "Stabilization Date" datetime, "Placed In Service Date" datetime, "County" varchar, "City" varchar, "State" varchar, "Zipcode" varchar, "MSA" varchar, "Property Type" varchar, "Year Built" number(38,0), "Square Feet" number(38,2), "Bedrooms" number(38,2), "Bathrooms" number(38,2), "Pool" varchar, "Actual Purchase Price" number(38,2), "Actual Acquisition Costs" number(38,2), "Prior Periods Holding Costs" number(38,2), "Current Period Holding Costs" number(38,2), "Actual Total Cost Basis (Pre-Rehab)" number(38,2), "Prior Periods CapEx" number(38,2), "Current Period CapEx" number(38,2), "Prior Periods Nonqualified Rehab Spend" number(38,2), "Current Period Nonqualified Rehab Spend" number(38,2), "Prior Periods Qualified Rehab Spend" number(38,2), "Current Period Qualified Rehab Spend" number(38,2), "Prior Periods Construction Management Fee" number(38,2), "Current Period Construction Management Fee" number(38,2), "Actual Total Investment Basis" number(38,2), "Cash Paid at Closing" number(38,2), "Total Rehab Spend" number(38,2), "Est Rehab Budget" number(38,2), "Rehab Variance to Budget" number(38,2), "Security Deposit Balance" number(38,2), "Pet Deposit Balance" number(38,2), "Last Months Rent Balance" number(38,2), "Utility Deposit Balance" number(38,2), "Occupancy Status" varchar, "Last Move Out (Vacant Properties)" datetime, "Organic or Inherited" varchar, "Subsidy or Market" varchar, "Rent (Per Month)" number(38,2), "Additional Recurring Charges (Per Month)" number(38,2), "Total Recurring Charges (Per Month)" number(38,2), "Upcoming Move Out Date" datetime, "Lease Start" datetime, "Lease End" datetime, "Lease Term (Months)" number(38,2), "Remaining Term (Months)" number(38,2), "Renewal or Original Lease" varchar, "MTM" varchar, "MTM Charges (Per Month)" number(38,2), "STL Charges (Per Month)" number(38,2), "Lease Renewal Date" datetime, "Delinquent" varchar, "In Eviction" varchar, "Rent" number(38,2), "Additional Rent" number(38,2), "Rent Adjustments and Credits" number(38,2), "Early Termination Rent" number(38,2), "Accelerated Rent" number(38,2),  "Gross Rent" number(38,2), "Owner Ancillary Fees" number(38,2), "Manager Ancillary Fees" number(38,2), "Owner Ancillary Fees - Utility Income" number(38,2), "Manager Ancillary Fees - Utility Income" number(38,2), "Damages Income" number(38,2), "Other Income" number(38,2), "Gross Income" number(38,2), "Bad Debt" number(38,2), "Bad Debt (Excluded from Management Fee)" number(38,2), "Total Bad Debt" number(38,2), "Total Revenue" number(38,2), "Repairs and Maintenance" number(38,2), "Turnover" number(38,2), "Property Management Fees" number(38,2), "Lease Fees" number(38,2), "Renewal Fees" number(38,2), "Manager Ancillary Fee Expense" number(38,2), "Insurance" number(38,2), "HOA" number(38,2), "Utilities" number(38,2), "Taxes" number(38,2), "Marketing" number(38,2), "Broker Fees" number(38,2), "Administrative" number(38,2), "Other Expenses" number(38,2), "Total Property Expenses" number(38,2), "Net Operating Income" number(38,2), "Asset Management Fee" number(38,2), "Interest Income" number(38,2), "Bank Charges" number(38,2), "Misc Fund Expenses" number(38,2), "Debt Expense" number(38,2), "Net Income" number(38,2))
    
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
	,ROUND(DATEDIFF(DAY,KL_PROPERTY."ACQUISITION_DATE", CalculationPeriod)/30,0.00) AS "Months Since Acquisition"
	,KL_PROPERTY."STABILIZATION_DATE" AS "Stabilization Date"
	,KL_PROPERTY."IN_SERVICE_DATE" AS "Placed In Service Date"
	,KL_PROPERTY."COUNTY" AS "County"
	,KL_PROPERTY."CITY" AS "City"
	,KL_PROPERTY."STATE" AS "State"
	,KL_PROPERTY."ZIPCODE" AS "Zipcode"
	,KL_PROPERTY."MARKET_MSA" AS "MSA"
	,KL_PROPERTY."PROPERTY_TYPE" AS "Property Type"
	,IFNULL(KL_PROPERTY."YEAR_BUILT",0) AS "Year Built"
	,IFNULL(KL_PROPERTY."SQUARE_FEET",0.00) AS "Square Feet"
	,IFNULL(KL_PROPERTY."BEDROOMS",0.00) AS "Bedrooms"
	,IFNULL(ROUND(KL_PROPERTY."BATHROOMS",1),0.00) AS "Bathrooms"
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
	,IFNULL(KL_RENT_ROLL."Rent (Per Month)",0.00) AS "Rent (Per Month)"
	,IFNULL(KL_RENT_ROLL."Additional Recurring Charges (Per Month)",0.00) + IFNULL(KL_RENT_ROLL."MTM Charges (Per Month)",0.00) + IFNULL(KL_RENT_ROLL."STL Charges (Per Month)",0.00) AS "Additional Recurring Charges (Per Month)"
	,IFNULL(KL_RENT_ROLL."Rent (Per Month)",0.00) + IFNULL(KL_RENT_ROLL."Additional Recurring Charges (Per Month)",0.00) + IFNULL(KL_RENT_ROLL."MTM Charges (Per Month)",0.00) + IFNULL(KL_RENT_ROLL."STL Charges (Per Month)",0.00)  "Total Recurring Charges (Per Month)"
	,KL_RENT_ROLL."Upcoming Move Out Date"
	,KL_RENT_ROLL."Lease Start"
	,KL_RENT_ROLL."Lease End"
	,IFNULL(KL_RENT_ROLL."Lease Term (Months)",0.00) AS "Lease Term (Months)"
	,IFNULL(KL_RENT_ROLL."Remaining Term (Months)",0.00) AS "Remaining Term (Months)"
	,CASE WHEN KL_RENT_ROLL."Occupancy Status" = 'Vacant' THEN NULL 
		 WHEN KL_RENT_ROLL."Occupancy Status" IS NULL THEN NULL 	
		  WHEN KL_RENT_ROLL."Lease Start" IS NULL THEN 'Month to Month'
		  WHEN DATEDIFF(DAY,KL_RENT_ROLL."Move In Date","Lease Start") > 30 THEN 'Renewal' 
		  ELSE 'Original Lease' END AS "Renewal or Original Lease"
	,CASE WHEN KL_RENT_ROLL."Occupancy Status" = 'Vacant' THEN NULL 
		  ELSE KL_RENT_ROLL."MTM" END AS "MTM"
	,IFNULL(KL_RENT_ROLL."MTM Charges (Per Month)",0.00) AS "MTM Charges (Per Month)"
	,IFNULL(KL_RENT_ROLL."STL Charges (Per Month)",0.00) AS "STL Charges (Per Month)"
	,KL_RENT_ROLL."Lease Renewal Date"
	,CASE WHEN Balance.Balance > 500 THEN 'Yes' ELSE 'No' END AS "Delinquent" --KL_RENT_ROLL."Delinquent"
	--,CASE WHEN m3.SACTIVITY = 'Evictions' THEN 'Yes' ELSE NULL END AS "In Eviction" --,KL_RENT_ROLL."In Eviction"
	,CASE WHEN "Occupancy Status" = 'Vacant' THEN NULL
	  WHEN Eviction_Date IS NULL THEN NULL
	  WHEN Eviction_Date IS NOT NULL AND Cancel_Eviction_Date IS NULL THEN 'Yes'
	  WHEN Cancel_Eviction_Date >= Eviction_Date THEN NULL
	  WHEN Eviction_Date IS NOT NULL THEN 'Yes'
	  END AS "In Eviction"
	,KL_FINANCIAL_PERFORMANCE."Rent"
	,KL_FINANCIAL_PERFORMANCE."Additional Rent"
	,KL_FINANCIAL_PERFORMANCE."Rent Adjustments and Credits"
	,KL_FINANCIAL_PERFORMANCE."Early Termination Rent"
	,KL_FINANCIAL_PERFORMANCE."Accelerated Rent"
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
	,IFNULL(KL_FINANCIAL_PERFORMANCE."Bad Debt",0.00) + IFNULL(KL_FINANCIAL_PERFORMANCE."Bad Debt (Excluded from Management Fee)",0.00) AS "Total Bad Debt" -- Added 11.10.2021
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
LEFT OUTER JOIN TABLE(UTILITY.FN_KL_INVESTMENT_BASIS_FOR_DATES_BOOKS_PROPERTYLIST(date_trunc('MONTH', CalculationPeriod)::date,CalculationPeriod::date,Book1::number,Book2::number,Book3::number,Book4::number,Book5::number,PropertyList::varchar)) KL_INVESTMENT_BASIS ON KL_PROPERTY.Yardi_ID = KL_INVESTMENT_BASIS."Yardi ID"
LEFT OUTER JOIN TABLE(UTILITY.FN_KL_RENT_ROLL_FOR_DATE((CalculationPeriod)::date)) KL_RENT_ROLL ON KL_PROPERTY.Yardi_ID = KL_RENT_ROLL."Yardi ID"
LEFT OUTER JOIN TABLE(UTILITY.FN_KL_FINANCIAL_PERFORMANCE_FOR_DATES_BOOKS_PROPERTYLIST(date_trunc('MONTH', CalculationPeriod)::date,CalculationPeriod::date,Book1::number,Book2::number,Book3::number,Book4::number,Book5::number,PropertyList::varchar)) KL_FINANCIAL_PERFORMANCE ON KL_PROPERTY.Yardi_ID = KL_FINANCIAL_PERFORMANCE."Yardi ID"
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
		LEFT OUTER JOIN RAW_YARDI.KL_CHARGE_MAP_TEMP ON KL_CHARGE_MAP_TEMP.hCharge = tenantaging_charge.hChargeCode
		WHERE MONTH(dtPeriod) = MONTH(CalculationPeriod) AND YEAR(dtperiod) = YEAR(CalculationPeriod)
		AND iAgingDays > 30 
		AND KL_CHARGE_MAP_TEMP.Category = 'Base Rent'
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
    (SELECT MAX(LAST_ALTERED) AS LAST_ALTERED
              FROM INFORMATION_SCHEMA."TABLES"
              WHERE TABLE_CATALOG = CURRENT_DATABASE()
              AND TABLE_SCHEMA = 'RAW_YARDI') DataRefresh ON 1=1  		
LEFT OUTER JOIN 
	(SELECT hTent, MAX(dtOccurred) AS Eviction_Date 
			FROM RAW_YARDI.tenant_history
			WHERE sEvent = 'Eviction'
			AND dtOccurred <= CalculationPeriod
			GROUP BY hTent) Eviction on Eviction.hTent = TENANT.HMYPERSON
LEFT OUTER JOIN 
	(SELECT hTent, MAX(dtOccurred) AS Cancel_Eviction_Date 
			FROM RAW_YARDI.tenant_history
			WHERE sEvent = 'Cancel Eviction'
			AND dtOccurred <= CalculationPeriod
			GROUP BY hTent) CancelEviction on CancelEviction.hTent = TENANT.HMYPERSON			  

LEFT OUTER JOIN (SELECT BOOKNAME FROM RAW_YARDI.BOOKS WHERE BOOK = Book1) Book1
LEFT OUTER JOIN (SELECT CONCAT('^',BOOKNAME) AS BOOKNAME FROM RAW_YARDI.BOOKS WHERE BOOK = Book2) Book2
LEFT OUTER JOIN (SELECT CONCAT('^',BOOKNAME) AS BOOKNAME FROM RAW_YARDI.BOOKS WHERE BOOK = Book3) Book3
LEFT OUTER JOIN (SELECT CONCAT('^',BOOKNAME) AS BOOKNAME FROM RAW_YARDI.BOOKS WHERE BOOK = Book4) Book4
LEFT OUTER JOIN (SELECT CONCAT('^',BOOKNAME) AS BOOKNAME FROM RAW_YARDI.BOOKS WHERE BOOK = Book5) Book5			  
			  
		
WHERE 
	(KL_PROPERTY.ITYPE = 3
        AND KL_PROPERTY.HPROPERTY IN (SELECT DISTINCT HPROPERTY FROM RAW_YARDI.LISTPROP2 WHERE HPROPLIST IN (SELECT hmy FROM RAW_YARDI.PROPERTY WHERE RTRIM(SCODE) = RTRIM(PropertyList)))
        AND ((KL_PROPERTY.Acquisition_Date <= CalculationPeriod AND LEFT(KL_PROPERTY.YARDI_ID,1) ='h')
            OR  (IFNULL(KL_PROPERTY.INVESTMENT_TYPE,'Entity') <> 'Rent' AND KL_PROPERTY.Acquisition_Date IS NULL))
		AND IFNULL(KL_PROPERTY.SALE_DATE,'12/31/2999') > CalculationPeriod
	)
    
    $$;

/*ROLLBACK*/
DROP FUNCTION IF EXISTS UTILITY.FN_KL_MONTHLY_DATA_TAPE_FOR_DATE_BOOKS_PROPERTYLIST (CalculationPeriod date, Book1 number, Book2 number, Book3 number, Book4 number, Book5 number, PropertyList varchar)
;

	

