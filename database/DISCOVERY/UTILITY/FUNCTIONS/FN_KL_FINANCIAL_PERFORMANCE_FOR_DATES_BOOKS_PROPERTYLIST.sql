/*CHANGE*/
CREATE OR REPLACE FUNCTION UTILITY.FN_KL_FINANCIAL_PERFORMANCE_FOR_DATES_BOOKS_PROPERTYLIST (StartDate date, EndDate date, Book1 number, Book2 number, Book3 number, Book4 number, Book5 number, PropertyList varchar)
    RETURNS TABLE ("Calculation Period Start" date, "Calculation Period End" date, "Last Data Refresh" datetime, "Books Selected" varchar, "Yardi ID" varchar, "Rent" number(38,2), "Additional Rent" number(38,2), "Rent Adjustments and Credits" number(38,2), "Early Termination Rent" number(38,2), "Accelerated Rent" number(38,2), "Gross Rent" number(38,2), "Owner Ancillary Fees" number(38,2), "Owner Ancillary Fees - Utility Income" number(38,2), "Manager Ancillary Fees" number(38,2), "Manager Ancillary Fees - Utility Income" number(38,2), "Damages Income" number(38,2), "Other Income" number(38,2), "Gross Income" number(38,2), "Bad Debt" number(38,2), "Bad Debt (Excluded from Management Fee)" number(38,2), "Total Revenue" number(38,2), "Repairs and Maintenance" number(38,2), "Turnover" number(38,2), "Property Management Fees" number(38,2), "Lease Fees" number(38,2), "Renewal Fees" number(38,2), "Manager Ancillary Fee Expense" number(38,2), "Insurance" number(38,2), "HOA" number(38,2), "Utilities" number(38,2), "Taxes" number(38,2), "Marketing" number(38,2), "Broker Fees" number(38,2), "Administrative" number(38,2), "Other Expenses" number(38,2), "Total Property Expenses" number(38,2), "Net Operating Income" number(38,2), "Asset Management Fee" number(38,2), "Interest Income" number(38,2), "Bank Charges" number(38,2), "Misc Fund Expenses" number(38,2), "Debt Expense" number(38,2), "Net Income" number(38,2))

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
	,IFNULL(a."Rent",0.00) AS "Rent"
	,IFNULL(b."Additional Rent",0.00) AS "Additional Rent"
	,IFNULL(c."Rent Adjustments and Credits",0.00) AS "Rent Adjustments and Credits"
	,IFNULL(cc."Early Termination Rent",0.00) AS "Early Termination Rent"
	,IFNULL(ccc."Accelerated Rent",0.00) AS "Accelerated Rent"
	,IFNULL(a."Rent",0.00) 
		+ IFNULL(b."Additional Rent",0.00) 
		+ IFNULL(c."Rent Adjustments and Credits",0.00) 
		+ IFNULL(cc."Early Termination Rent",0.00) 
		+ IFNULL(ccc."Accelerated Rent",0.00) 
		AS "Gross Rent"
	,IFNULL(d."Owner Ancillary Fees",0.00) AS "Owner Ancillary Fees"
	,IFNULL(aa."Owner Utility Chargeback",0.00) AS "Owner Ancillary Fees - Utility Income"
	,IFNULL(e."Manager Ancillary Fees",0.00) AS "Manager Ancillary Fees"
	,IFNULL(bb."Manager Utility Chargeback",0.00) AS "Manager Ancillary Fees - Utility Income"
	,IFNULL(dd."Catch All Damages",0.00) AS "Damages Income" -- Added Damages in its own bucket 10.13.2021, -- 12.3.2021 brought in damanges catch all account instead of charges to catch j/es. 
	,IFNULL(z."Catch All Other Income",0.00)
			- IFNULL(dd."Catch All Damages",0.00)-- 12.3.2021 brought in damanges catch all account instead of charges to catch j/es.
			- IFNULL(e."Manager Ancillary Fees",0.00) 
			- IFNULL(d."Owner Ancillary Fees",0.00) 
			- IFNULL(a."Rent",0.00)
			- IFNULL(b."Additional Rent",0.00) 
			- IFNULL(c."Rent Adjustments and Credits",0.00) 
			- IFNULL(cc."Early Termination Rent",0.00)
			- IFNULL(ccc."Accelerated Rent",0.00) 
			- IFNULL(aa."Owner Utility Chargeback",0.00)
			- IFNULL(bb."Manager Utility Chargeback",0.00) 
			--- IFNULL(x."Damages Income",0.00) -- 12.3.2021 brought in damanges catch all account instead of charges to catch j/es.
			- IFNULL("Market Value Adjustment",0.00) AS "Other Income" --Adding in MVA for Reconiling Purposes  -- Catch all other income to capture income that doesn't flow through ledgers
	,IFNULL(z."Catch All Other Income",0.00) - IFNULL("Market Value Adjustment",0.00) AS "Gross Income"
	,IFNULL(f."Bad Debt",0.00) AS "Bad Debt"
	,IFNULL(ff."Excluded Bad Debt",0.00) AS "Bad Debt (Excluded from Management Fee)"
	,IFNULL(z."Catch All Other Income",0.00) + IFNULL(f."Bad Debt",0.00) + IFNULL(ff."Excluded Bad Debt",0.00) - IFNULL("Market Value Adjustment",0.00) AS "Total Revenue"
	,IFNULL(g."RandM",0.00) AS "Repairs and Maintenance"
	,IFNULL(h."Turnover",0.00) AS "Turnover"
	,IFNULL(i."Property Management Fees",0.00) AS "Property Management Fees"
	,IFNULL(j."Lease Fees",0.00) AS "Lease Fees"
	,IFNULL(k."Renewal Fees",0.00) AS "Renewal Fees"
	,IFNULL(y."Manager Ancillary Expense",0.00) AS "Manager Ancillary Fee Expense"
	,IFNULL(l."Insurance",0.00) AS "Insurance"
	,IFNULL(m."HOA",0.00) AS "HOA"
	,IFNULL(o."Utilities",0.00) AS "Utilities"
	,IFNULL(p."Taxes",0.00) AS "Taxes"
	,IFNULL(q."Marketing",0.00) AS "Marketing"
	,IFNULL(brokerfee."Broker Fee",0.00) AS "Broker Fees"
	,IFNULL(r."Administrative",0.00) AS "Administrative"
	,IFNULL(tt."Other Expenses",0.00) AS "Other Expenses" -- Added 11.22.2021
	,IFNULL(g."RandM",0.00) + IFNULL(h."Turnover",0.00) + IFNULL(i."Property Management Fees",0.00) + IFNULL(j."Lease Fees",0.00) + IFNULL(k."Renewal Fees",0.00) + 
		IFNULL(y."Manager Ancillary Expense",0.00) + IFNULL(l."Insurance",0.00) + 
		IFNULL(m."HOA",0.00) + IFNULL(o."Utilities",0.00) +  IFNULL(p."Taxes",0.00) + IFNULL(q."Marketing",0.00) + IFNULL(brokerfee."Broker Fee",0.00) +  IFNULL(r."Administrative",0.00) 
		+ IFNULL(tt."Other Expenses",0.00) -- Added 11.22.2021
		AS "Total Property Expenses"
	,IFNULL(z."Catch All Other Income",0.00) + IFNULL(f."Bad Debt",0.00) + IFNULL(ff."Excluded Bad Debt",0.00) + 
		IFNULL(g."RandM",0.00) + IFNULL(h."Turnover",0.00) + IFNULL(i."Property Management Fees",0.00) + IFNULL(j."Lease Fees",0.00) + IFNULL(k."Renewal Fees",0.00) + 
		IFNULL(y."Manager Ancillary Expense",0.00) + IFNULL(l."Insurance",0.00) + 
		IFNULL(m."HOA",0.00) + IFNULL(o."Utilities",0.00) +  IFNULL(p."Taxes",0.00) + IFNULL(q."Marketing",0.00)+ IFNULL(brokerfee."Broker Fee",0.00) +  IFNULL(r."Administrative",0.00) -- + IFNULL(x."Other Income",0.00) removing this 6.30.2021
		+ IFNULL(tt."Other Expenses",0.00) -- Added 11.22.2021
		- IFNULL("Market Value Adjustment",0.00) AS "Net Operating Income"
	,IFNULL(u."Asset Management Fee",0.00) AS "Asset Management Fee"
	,IFNULL(w."Interest Income",0.00) AS "Interest Income"
	,IFNULL(v."Bank Charges",0.00) AS "Bank Charges"
	,IFNULL(s."Misc Fund Expenses",0.00) AS "Misc Fund Expenses"
	,IFNULL(t."Interest",0.00) AS "Debt Expense"
	,IFNULL(z."Catch All Other Income",0.00) + IFNULL(f."Bad Debt",0.00) + IFNULL(ff."Excluded Bad Debt",0.00) + 
		IFNULL(g."RandM",0.00) + IFNULL(h."Turnover",0.00) + IFNULL(i."Property Management Fees",0.00) + IFNULL(j."Lease Fees",0.00) + 
		IFNULL(k."Renewal Fees",0.00) + IFNULL(y."Manager Ancillary Expense",0.00) + IFNULL(l."Insurance",0.00) + 		IFNULL(m."HOA",0.00) + IFNULL(o."Utilities",0.00) +  
		IFNULL(p."Taxes",0.00) + IFNULL(q."Marketing",0.00) + IFNULL(brokerfee."Broker Fee",0.00) +  IFNULL(r."Administrative",0.00) + IFNULL(s."Misc Fund Expenses",0.00) + 
		IFNULL(t."Interest",0.00) + IFNULL(u."Asset Management Fee",0.00) + IFNULL(v."Bank Charges",0.00) + IFNULL(w."Interest Income",0.00) - IFNULL("Market Value Adjustment",0.00) 
		+ IFNULL(tt."Other Expenses",0.00) -- Added 11.22.2021
		AS "Net Income"

FROM RAW_YARDI.PROPERTY
LEFT OUTER JOIN RAW_YARDI.UNIT ON PROPERTY.HMY = UNIT.HPROPERTY
LEFT OUTER JOIN RAW_YARDI.ATTRIBUTES ON PROPERTY.HMY = ATTRIBUTES.HPROP
LEFT OUTER JOIN RAW_YARDI.SFHHome ON PROPERTY.HMY = SFHHome.hProperty
LEFT OUTER JOIN RAW_YARDI.PROPBUT_UNDERWRITING ON PROPBUT_UNDERWRITING.HCODE = PROPERTY.HMY 
LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY ON KL_PROPERTY.HPROPERTY = PROPERTY.HMY 
LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Rent", HPROP
			FROM RAW_YARDI.GLDETAIL 
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Subcategory = 'Base Rental Income' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP) a ON PROPERTY.HMY = a.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Additional Rent" , HPROP
			FROM RAW_YARDI.GLDETAIL 
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Subcategory = 'Additional Rent' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP)  b ON PROPERTY.HMY = b.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Rent Adjustments and Credits" , HPROP
			FROM RAW_YARDI.GLDETAIL 
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Subcategory = 'Rent Adjustments and Credits' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP)  c ON PROPERTY.HMY = c.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Early Termination Rent" , HPROP
			FROM RAW_YARDI.GLDETAIL 
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Subcategory = 'Early Termination Rent' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP) cc ON PROPERTY.HMY = cc.HPROP
LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Accelerated Rent" , HPROP
			FROM RAW_YARDI.GLDETAIL 
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Subcategory = 'Accelerated Rent' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP) ccc ON PROPERTY.HMY = ccc.HPROP		

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Owner Ancillary Fees" , HPROP
			FROM RAW_YARDI.GLDETAIL 
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Subcategory = 'Owner Ancillary Income' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP) d ON PROPERTY.HMY = d.HPROP
			
LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Owner Utility Chargeback" , HPROP
			FROM RAW_YARDI.GLDETAIL 
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Subcategory = 'Owner Ancillary Utility Chargeback Income' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP) aa ON PROPERTY.HMY = aa.HPROP
			
LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Manager Ancillary Fees" , HPROP
			FROM RAW_YARDI.GLDETAIL 
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Subcategory = 'Manager Ancillary Income' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP) e ON PROPERTY.HMY = e.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Manager Utility Chargeback" , HPROP
			FROM RAW_YARDI.GLDETAIL 
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Subcategory = 'Manager Ancillary Utility Chargeback Income' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP) bb ON PROPERTY.HMY = bb.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Damages Income" , HPROP
			FROM RAW_YARDI.GLDETAIL 
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Subcategory = 'Damages Income' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP) x ON PROPERTY.HMY = x.HPROP
	   
LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Bad Debt", HPROP
			FROM RAW_YARDI.GLDETAIL 
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Bad Debt Expense' AND
				  KL_ACCOUNT_MAP.Account_ID <> '431051000' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP) f ON PROPERTY.HMY = f.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Excluded Bad Debt", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Bad Debt Expense' AND
				  KL_ACCOUNT_MAP.Account_ID = '431051000' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP) ff ON PROPERTY.HMY = ff.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "RandM", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'R&M' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP) g ON PROPERTY.HMY = g.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Turnover", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Turnover' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP) h ON PROPERTY.HMY = h.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Property Management Fees", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Property Management Fee' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP) i ON PROPERTY.HMY = i.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Lease Fees", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Lease Fee' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP) j ON PROPERTY.HMY = j.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Renewal Fees", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Renewal Fee' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 
			GROUP BY HPROP) k ON PROPERTY.HMY = k.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Insurance", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Insurance Expense' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) l ON PROPERTY.HMY = l.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "HOA", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'HOA Expense' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) m ON PROPERTY.HMY = m.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Utilities", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Utility Expense' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) o ON PROPERTY.HMY = o.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Taxes", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Property Taxes' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) p ON PROPERTY.HMY = p.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Marketing", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Marketing Expense' AND

				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) q ON PROPERTY.HMY = q.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Broker Fee", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Broker Fee' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) brokerfee ON PROPERTY.HMY = brokerfee.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Administrative", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Admin Fee' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) r ON PROPERTY.HMY = r.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Asset Management Fee", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Asset Management Fee' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) u ON PROPERTY.HMY = u.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Interest Income", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Interest Income' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) w ON PROPERTY.HMY = w.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Bank Charges", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Bank Charge' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) v ON PROPERTY.HMY = v.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Misc Fund Expenses", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Misc Fund Expenses' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) s ON PROPERTY.HMY = s.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Interest", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Interest Expense' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) t ON PROPERTY.HMY = t.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Other Expenses", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Other Expenses' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) tt ON PROPERTY.HMY = tt.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Manager Ancillary Expense", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Manager Ancilliary Expense' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) y ON PROPERTY.HMY = y.HPROP

LEFT OUTER JOIN 
		(SELECT  SUM(DAMOUNT) AS "Market Value Adjustment", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Market Value Adjustment' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) bbb ON PROPERTY.HMY = bbb.HPROP


/*06.03.2022 - Since we're now using the accounts vs charges, these aren't relevant, but going to keep anyway*/


LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Catch All Other Income", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Category = 'Gross Income' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) z ON PROPERTY.HMY = z.HPROP

LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Catch All Damages", HPROP
			FROM RAW_YARDI.GLDETAIL
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE (IBOOK = Book1 OR IBOOK = Book2 OR IBOOK = Book3 OR IBOOK = Book4 OR IBOOK = Book5) AND 
				  KL_ACCOUNT_MAP.Financials_Subcategory = 'Damages Income' AND
				  DTPOST >= StartDate AND 
				  DTPOST <= EndDate 	
			GROUP BY HPROP) dd ON PROPERTY.HMY = dd.HPROP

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
	(PROPERTY.ITYPE = 3 AND IFNULL(KL_PROPERTY.SALE_DATE,'12/31/2999') > EndDate
        AND PROPERTY.HMY IN (SELECT DISTINCT HPROPERTY FROM RAW_YARDI.LISTPROP2 WHERE HPROPLIST IN (SELECT hmy FROM RAW_YARDI.PROPERTY WHERE RTRIM(SCODE) = RTRIM(PropertyList)))
        AND ((KL_PROPERTY.ACQUISITION_DATE <= EndDate AND LEFT(PROPERTY.SCODE,1) ='h')
            OR  (IFNULL(KL_PROPERTY.INVESTMENT_TYPE,'Entity') <> 'Rent' AND KL_PROPERTY.ACQUISITION_DATE IS NULL))
	)
    
    $$;

/*ROLLBACK*/
DROP FUNCTION IF EXISTS UTILITY.FN_KL_FINANCIAL_PERFORMANCE_FOR_DATES_BOOKS_PROPERTYLIST (StartDate date, EndDate date, Book1 number, Book2 number, Book3 number, Book4 number, Book5 number, PropertyList varchar)
  