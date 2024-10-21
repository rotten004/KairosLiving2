/*CHANGE*/
CREATE OR REPLACE FUNCTION UTILITY.FN_KL_BUDGET_ANALYSIS_FOR_DATES(StartDate DATE, EndDate DATE)
RETURNS TABLE ("Calculation Period Start" date,"Calculation Period End" date,"Report" VARCHAR(50), "Last Data Refresh" datetime, "Yardi ID" VARCHAR(8), "Base Rental Income" NUMBER(18,2), "Initial Vacancy" NUMBER(18,2), "Vacancy" NUMBER(18,2), "Utility Chargeback Income" NUMBER(18,2), "Additional Rent" NUMBER(18,2), "Late Fee Income" NUMBER(18,2), "Move In Fee Income" NUMBER(18,2), "Damages Income" NUMBER(18,2), "Master Lease Income" NUMBER(18,2), "Other Income" NUMBER(18,2), "Bad Debt" NUMBER(18,2), "Repairs and Maintenance" NUMBER(18,2), "Turnover" NUMBER(18,2), "CapEx" NUMBER(18,2), "Property Management Fees" NUMBER(18,2), "Lease Fees" NUMBER(18,2), "Renewal Fees" NUMBER(18,2), "Locator Fees" NUMBER(18,2), "Manager Ancillary Fee Expense" NUMBER(18,2), "Insurance" NUMBER(18,2), "HOA" NUMBER(18,2), "Utilities" NUMBER(18,2), "Taxes" NUMBER(18,2), "Marketing" NUMBER(18,2), "Administrative" NUMBER(18,2), "Asset Management Fee" NUMBER(18,2), "Interest Income" NUMBER(18,2), "Bank Charges" NUMBER(18,2), "Misc Fund Expenses" NUMBER(18,2), "Misc Capital Expenses" NUMBER(18,2), "Conservice Fees" NUMBER(18,2), "Debt Expense" NUMBER(18,2), "Purchase Price" NUMBER(18,2), "Renovation Costs" NUMBER(18,2), "One Time Tech Fee" NUMBER(18,2), "Acquisition Costs" NUMBER(18,2))
LANGUAGE SQL
AS 

$$ 


	SELECT
		 StartDate AS "Calculation Period Start"
		,EndDate AS "Calculation Period End"
        ,'Budget' AS "Report"
        ,TO_TIMESTAMP_NTZ(DataRefresh.LAST_ALTERED) AS "Last Data Refresh"
		,KL_PROPERTY.Yardi_ID AS "Yardi ID"
		,IFNULL(a."Rental Income",0) AS "Base Rental Income"
		,IFNULL(VL2."Vacancy Loss - Initial Vacancy",0) AS "Initial Vacancy"
		,IFNULL(VL1."Vacancy Loss",0) AS "Vacancy"
		,IFNULL(b."Utility Chargeback",0) AS "Utility Chargeback Income"
		,IFNULL(c5."Additional Rent",0) AS "Additional Rent"
		,IFNULL(c1."Late Fee Income",0) AS "Late Fee Income"
		,IFNULL(c2."Move In Fee Income",0) AS "Move In Fee Income"
		,IFNULL(c3."Damages Income",0) AS "Damages Income"
		,IFNULL(c4."Market Value Adjustment",0) AS "Master Lease Income"
		,IFNULL(c."Other Income",0) AS "Other Income" 
		,-IFNULL(f."Bad Debt",0) AS "Bad Debt"
		,IFNULL(g."RandM",0) AS "Repairs and Maintenance"
		,IFNULL(h."Turnover",0) AS "Turnover"
		,IFNULL(d."CapEx",0) AS "CapEx"
		,IFNULL(i."Property Management Fees",0) AS "Property Management Fees"
		,IFNULL(j."Lease Fees",0) AS "Lease Fees"
		,IFNULL(k."Renewal Fees",0) AS "Renewal Fees"
		,IFNULL(qq."Locator Fees",0) AS "Locator Fees"
		,IFNULL(y."Manager Ancillary Expense",0) AS "Manager Ancillary Fee Expense"
		,IFNULL(l."Insurance",0) AS "Insurance"
		,IFNULL(m."HOA",0) AS "HOA"
		,IFNULL(o."Utilities",0) AS "Utilities"
		,IFNULL(p."Taxes",0) AS "Taxes"
		,IFNULL(q."Marketing",0) AS "Marketing"
		,IFNULL(r."Administrative",0) AS "Administrative"
		,IFNULL(u."Asset Management Fee",0) AS "Asset Management Fee"
		,IFNULL(w."Interest Income",0) AS "Interest Income"
		,IFNULL(v."Bank Charges",0) AS "Bank Charges"
		,IFNULL(s."Misc Fund Expenses",0) AS "Misc Fund Expenses"
		,IFNULL(yy."Misc Capital Expense",0) AS "Misc Capital Expenses"
		,IFNULL(cf."Conservice Fees",0) AS "Conservice Fees"
		,IFNULL(t."Interest",0) AS "Debt Expense"
		,IFNULL(ww."Purchase Price",0) AS "Purchase Price"
		,IFNULL(z."Renovation Costs",0) AS "Renovation Costs"
		,IFNULL(zz."One Time Tech Fee",0) AS "One Time Tech Fee"
		,IFNULL(xx."Acquistion Costs",0) AS "Acquisition Costs"

	FROM RAW_YARDI.KL_PROPERTY 
	LEFT OUTER JOIN 
			(SELECT  SUM(SBUDGET) AS "Rental Income", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Base Rental Income' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) a ON KL_PROPERTY.HPROPERTY = a.Hppty
	LEFT OUTER JOIN 
			(SELECT  SUM(SBUDGET) AS "Vacancy Loss", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Vacancy Loss' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) VL1 ON KL_PROPERTY.HPROPERTY = VL1.Hppty
	LEFT OUTER JOIN 
			(SELECT  SUM(SBUDGET) AS "Vacancy Loss - Initial Vacancy", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Vacancy Loss - Initial Vacancy' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) VL2 ON KL_PROPERTY.HPROPERTY = VL2.Hppty
	LEFT OUTER JOIN 
			(SELECT  SUM(SBUDGET) AS "Utility Chargeback", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Utility Income' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) b ON KL_PROPERTY.HPROPERTY = b.Hppty

	LEFT OUTER JOIN 
			(SELECT  SUM(SBUDGET) AS "Late Fee Income", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory = 'Late Fee Income' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) c1 ON KL_PROPERTY.HPROPERTY = c1.Hppty
	LEFT OUTER JOIN 
			(SELECT  SUM(SBUDGET) AS "Move In Fee Income", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory = 'Move In Fee Income' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) c2 ON KL_PROPERTY.HPROPERTY = c2.Hppty
	LEFT OUTER JOIN 
			(SELECT  SUM(SBUDGET) AS "Damages Income", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory = 'Damages Income' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) c3 ON KL_PROPERTY.HPROPERTY = c3.Hppty
	LEFT OUTER JOIN 
			(SELECT  SUM(SBUDGET) AS "Market Value Adjustment", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory = 'Market Value Adjustment' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) c4 ON KL_PROPERTY.HPROPERTY = c4.Hppty
	LEFT OUTER JOIN 
			(SELECT  SUM(SBUDGET) AS "Additional Rent", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Additional Rent' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) c5 ON KL_PROPERTY.HPROPERTY = c5.Hppty
	LEFT OUTER JOIN 
			(SELECT  SUM(SBUDGET) AS "Other Income", Hppty 
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category IN('Other Income')
					  AND KL_ACCOUNT_MAP.Budget_Subcategory <> 'Market Value Adjustment' 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory <> 'Damages Income' 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory <> 'Move In Fee Income' 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory <> 'Late Fee Income'
					  AND KL_ACCOUNT_MAP.Budget_Subcategory <> 'Utility Chargeback Income' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) c ON KL_PROPERTY.HPROPERTY = c.Hppty

	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "CapEx", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'CapEx' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) d ON KL_PROPERTY.HPROPERTY = d.Hppty

	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Bad Debt", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Bad Debt Expense' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) f ON KL_PROPERTY.HPROPERTY = f.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "RandM", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'R&M' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) g ON KL_PROPERTY.HPROPERTY = g.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Turnover", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Turnover' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) h ON KL_PROPERTY.HPROPERTY = h.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Property Management Fees", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Property Management Fee' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) i ON KL_PROPERTY.HPROPERTY = i.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Lease Fees", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory = 'Lease Fee' AND 
					  KL_ACCOUNT_MAP.HACCT <> 136 AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) j ON KL_PROPERTY.HPROPERTY = j.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Renewal Fees", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory = 'Renewal Fee' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) k ON KL_PROPERTY.HPROPERTY = k.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Insurance", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Insurance Expense' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) l ON KL_PROPERTY.HPROPERTY = l.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "HOA", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'HOA Expense' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) m ON KL_PROPERTY.HPROPERTY = m.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Utilities", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Utility Expense' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 
				GROUP BY Hppty) o ON KL_PROPERTY.HPROPERTY = o.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Taxes", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Property Taxes' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 	
				GROUP BY Hppty) p ON KL_PROPERTY.HPROPERTY = p.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Marketing", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Marketing Expense' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 	
				GROUP BY Hppty) q ON KL_PROPERTY.HPROPERTY = q.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Locator Fees", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.hAcct = 136 AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 	
				GROUP BY Hppty) qq ON KL_PROPERTY.HPROPERTY = qq.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Administrative", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory = 'Admin Fee' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 	
				GROUP BY Hppty) r ON KL_PROPERTY.HPROPERTY = r.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Asset Management Fee", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory = 'Asset Management Fee' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 		
				GROUP BY Hppty) u ON KL_PROPERTY.HPROPERTY = u.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Interest Income", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory = 'Interest Income' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 		
				GROUP BY Hppty) w ON KL_PROPERTY.HPROPERTY = w.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Bank Charges", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory = 'Bank Charge' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 		
				GROUP BY Hppty) v ON KL_PROPERTY.HPROPERTY = v.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Misc Fund Expenses", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory = 'Misc Fund Expenses' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 		
				GROUP BY Hppty) s ON KL_PROPERTY.HPROPERTY = s.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Interest", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory = 'Interest Expense' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 	
				GROUP BY Hppty) t ON KL_PROPERTY.HPROPERTY = t.Hppty

	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Manager Ancillary Expense", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory = 'Manager Ancilliary Expense' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 	
				GROUP BY Hppty) y ON KL_PROPERTY.HPROPERTY = y.Hppty

	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Renovation Costs", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Renovation' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 	
				GROUP BY Hppty) z ON KL_PROPERTY.HPROPERTY = z.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "One Time Tech Fee", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'One Time Marketing' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 	
				GROUP BY Hppty) zz ON KL_PROPERTY.HPROPERTY =zz.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Misc Capital Expense", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Other Costs' AND 
					   KL_ACCOUNT_MAP.Budget_Subcategory <> 'Bank Charge' AND 
					   KL_ACCOUNT_MAP.Budget_Subcategory <> 'Asset Management Fee' AND 
					   KL_ACCOUNT_MAP.Budget_Subcategory <> 'Admin Fee' AND 
					   KL_ACCOUNT_MAP.Budget_Subcategory <> 'Conservice Fees' AND 
					   KL_ACCOUNT_MAP.Budget_Subcategory <> 'Interest Expense' AND 
					   KL_ACCOUNT_MAP.Budget_Subcategory <> 'Interest Income' AND 
					   KL_ACCOUNT_MAP.Budget_Subcategory <> 'Manager Ancilliary Expense' AND 
					   KL_ACCOUNT_MAP.Budget_Subcategory <> 'Misc Fund Expenses' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 	
				GROUP BY Hppty) yy ON KL_PROPERTY.HPROPERTY = yy.Hppty

	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Acquistion Costs", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Acquisition Cost' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 	
				GROUP BY Hppty) xx ON KL_PROPERTY.HPROPERTY = xx.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Purchase Price", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Category = 'Purchase Price' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 	
				GROUP BY Hppty) ww ON KL_PROPERTY.HPROPERTY = ww.Hppty
	LEFT OUTER JOIN 
			(SELECT  -SUM(SBUDGET) AS "Conservice Fees", Hppty
				FROM RAW_YARDI.GLTOTAL
					JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLTOTAL.HACCT
				WHERE IBOOK = 1 
					  AND KL_ACCOUNT_MAP.Budget_Subcategory = 'Conservice Fees' AND 
					  umonth >= StartDate AND 
					  umonth <= EndDate 		
				GROUP BY Hppty) cf ON KL_PROPERTY.HPROPERTY = cf.Hppty

    LEFT OUTER JOIN
    (SELECT MAX(LAST_ALTERED) AS LAST_ALTERED
              FROM INFORMATION_SCHEMA."TABLES"
              WHERE TABLE_CATALOG = CURRENT_DATABASE()
              AND TABLE_SCHEMA = CURRENT_SCHEMA()) DataRefresh ON 1=1

WHERE 
	KL_PROPERTY.ACQUISITION_DATE IS NOT NULL AND 
	KL_PROPERTY.ACQUISITION_DATE <= EndDate AND
    (KL_PROPERTY.sale_date IS NULL OR KL_PROPERTY.sale_date >= EndDate) AND 
	LEFT(KL_PROPERTY.YARDI_ID,1) = 'h'

$$; 


/*ROLLBACK*/
DROP FUNCTION IF EXISTS UTILITY.FN_KL_BUDGET_ANALYSIS_FOR_DATES(DATE, DATE);