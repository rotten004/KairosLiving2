/*CHANGE*/

CREATE OR REPLACE FUNCTION UTILITY.FN_KL_UNDERWRITING_FOR_DATE(CalculationPeriod DATE)
RETURNS TABLE ("HPROPERTY" NUMBER(18,0),  "Calculation Period" date,"Last Data Refresh" datetime, "Yardi ID" VARCHAR(8),  "Advance Rate" NUMBER(18,4),  "Debt Funding at Closing" NUMBER(18,2),  "Equity Funding at Closing" NUMBER(18,2),  "U/W Purchase Price" NUMBER(18,2),  "One Time Marketing & Technology Cost" NUMBER(18,2),  "Acquisition Costs" NUMBER(18,2),  "Total Cost Basis (Pre-Rehab)" NUMBER(18,2),  "Rehab Budget" NUMBER(18,2),  "Construction Fee" NUMBER(18,2),  "Projected Rehab Time to Complete (Days)" NUMBER(18,0),  "Total Investment Basis" NUMBER(18,2),  "Fully Levered Debt" NUMBER(18,2),  "Equity Invested" NUMBER(18,2),  "Kairos Living As Is Value" NUMBER(18,2),  "Kairos Living ARV" NUMBER(18,2),  "3rd Party As Is Value" NUMBER(18,2),  "3rd Party ARV" NUMBER(18,2),  "3rd Party Appraisal Date" DATE,  "Acquisition Discount" NUMBER(18,4),  "Current In-Place Rent" NUMBER(18,2),  "U/W Stabilized Gross Potential Rent" NUMBER(18,2),  "U/W Gross Potential Rent" NUMBER(18,2),  "U/W Vacancy Loss Estimate" NUMBER(18,2),  "U/W Gross Rent" NUMBER(18,2),  "U/W Bad Debt Expense" NUMBER(18,2),  "U/W Net Rent" NUMBER(18,2),  "U/W Property Management Fee" NUMBER(18,2),  "U/W Lease Fee" NUMBER(18,2),  "U/W Tax Estimate" NUMBER(18,2),  "U/W R&M Estimate" NUMBER(18,2),  "U/W Turn Cost Estimate" NUMBER(18,2),  "U/W CapEx Reserve" NUMBER(18,2),  "U/W HOA Estimate" NUMBER(18,2),  "U/W Insurance Estimate" NUMBER(18,2),  "U/W Utilities Estimate" NUMBER(18,2),  "U/W Net Cash Flow After PM & Leasing Fees" NUMBER(18,2),  "U/W Net Cash Flow After PM & Leasing Fees & CapEx" NUMBER(18,2),  "U/W Net Yield" NUMBER(18,4),  "U/W Gross Yield" NUMBER(18,4),  "Purchase Price" NUMBER(18,2),  "Closing Costs" NUMBER(18,2),  "Rent Proration" NUMBER(18,2),  "Security Deposit Proration" NUMBER(18,2),  "Taxes Proration" NUMBER(18,2),  "HOA Proration" NUMBER(18,2),  "Utilities Proration" NUMBER(18,2),  "Other Proration" NUMBER(18,2)
)
LANGUAGE SQL
AS 

$$ 

SELECT 
	KL_PROPERTY.HPROPERTY AS hProperty,
	CalculationPeriod AS "Calculation Period",
	TO_TIMESTAMP_NTZ(DataRefresh.LAST_ALTERED) AS "Last Data Refresh",
	KL_PROPERTY.YARDI_ID AS "Yardi ID",
	--assetEligible AS "Eligible/Ineligible Asset",
	--CASE WHEN purchaseOccupied = 'Y' THEN 'Occupied' WHEN purchaseOccupied = 'Yes' THEN 'Occupied' WHEN purchaseOccupied = 'Occupied' THEN 'Occupied'  ELSE 'Vacant' END AS "Occupancy at Purchase",
	--CASE WHEN purchaseStabilized = 'Y' THEN 'Yes' WHEN purchaseStabilized = 'N' THEN 'No' else purchaseStabilized END AS "Stabilized (Y/N) at Purchase",
	IFNULL(advanceRate,0) AS "Advance Rate",
	IFNULL(debtFunding,0) AS "Debt Funding at Closing",
	IFNULL(equityFunding,0) AS "Equity Funding at Closing",
	IFNULL(purchasePrice,0) AS "U/W Purchase Price",
	IFNULL(marketingTechCosts,0) AS "One Time Marketing & Technology Cost",
	IFNULL(acquisitionCosts,0) AS "Acquisition Costs",
	IFNULL(preRehabCostBasis,0) AS "Total Cost Basis (Pre-Rehab)",
	IFNULL(rehabBudget,0) AS "Rehab Budget",
	IFNULL(constructionFee,0) AS "Construction Fee",
	IFNULL(projectedRehabDays,0) AS "Projected Rehab Time to Complete (Days)",
	IFNULL(totalInvestmentBasis,0) AS "Total Investment Basis",
	IFNULL(fullyLeveredDebt,0) AS "Fully Levered Debt",
	IFNULL(equityInvested,0) AS "Equity Invested",
	IFNULL(internalAsIsValue,0) AS "Kairos Living As Is Value",
	IFNULL(internalARV,0) AS "Kairos Living ARV",
	CASE WHEN IFNULL(thirdpartyAsIsValue,0) = 0 THEN IFNULL(internalAsIsValue,0) ELSE IFNULL(thirdpartyAsIsValue,0) END AS "3rd Party As Is Value", -- 7.13.2021, added intenral amount when we don't have third party amount -- IFNULL(PROPBUT_VALUATIONS.asisvalue,0) AS "3rd Party As Is Value", 
	IFNULL(thirdpartyARV,0) AS "3rd Party ARV", --IFNULL(PROPBUT_VALUATIONS.repairedvalue,0) AS "3rd Party ARV",
	to_Date(thirdpartyAppraisalDate) AS "3rd Party Appraisal Date",--PROPBUT_VALUATIONS.valuationdt AS "3rd Party Appraisal Date",
	IFNULL(acquisitionDiscount,0) AS "Acquisition Discount",
	IFNULL(rentInPlace,0) AS "Current In-Place Rent",
	IFNULL(stabilizedGrossPotentialRent,0) AS "U/W Stabilized Gross Potential Rent",
	IFNULL(grossPotentialRent,0) AS "U/W Gross Potential Rent",
	-IFNULL(estimatedVacancyLoss,0) AS "U/W Vacancy Loss Estimate",
	IFNULL(grossRent,0) AS "U/W Gross Rent",
	-IFNULL(badDebtExpense,0) AS "U/W Bad Debt Expense",
	IFNULL(netRent,0) AS "U/W Net Rent",
	-IFNULL(managementFee,0) AS "U/W Property Management Fee",
	-IFNULL(leasingFee,0) AS "U/W Lease Fee",
	-IFNULL(taxEstimate,0) AS "U/W Tax Estimate",
	-IFNULL(rmEstimate,0) AS "U/W R&M Estimate",
	-IFNULL(turnEstimate,0) AS "U/W Turn Cost Estimate",
	-IFNULL(capexReserve,0) AS "U/W CapEx Reserve",
	-IFNULL(hoaEstimate,0) AS "U/W HOA Estimate",
	-IFNULL(insuranceEstimate,0) AS "U/W Insurance Estimate",
	-IFNULL(utilitiesEstimate,0) AS "U/W Utilities Estimate",
	IFNULL(netCashFlow,0) AS "U/W Net Cash Flow After PM & Leasing Fees",
	IFNULL(netCashFlow,0) -IFNULL(capexReserve,0) AS "U/W Net Cash Flow After PM & Leasing Fees & CapEx",
	IFNULL(netYield,0) AS "U/W Net Yield",
	IFNULL(grossYield,0) AS "U/W Gross Yield"
	,IFNULL(actualpurchasePrice,0) AS "Purchase Price"
	,IFNULL(closingCostsPaid,0) AS "Closing Costs"
	,IFNULL(rentProration,0) AS "Rent Proration"
	,IFNULL(securitydepositproration,0) AS "Security Deposit Proration"
	,IFNULL(taxesProration,0) AS "Taxes Proration"
	,IFNULL(hoaproration,0) AS "HOA Proration"
	,IFNULL(utilitiesproration,0) AS "Utilities Proration"
	,IFNULL(otherproration,0) AS "Other Proration"
FROM RAW_YARDI.KL_PROPERTY 
LEFT OUTER JOIN RAW_YARDI.PROPBUT_UNDERWRITING ON PROPBUT_UNDERWRITING.HCODE = KL_PROPERTY.HPROPERTY 
LEFT OUTER JOIN
    (SELECT MAX(LAST_ALTERED) AS LAST_ALTERED
              FROM INFORMATION_SCHEMA."TABLES"
              WHERE TABLE_CATALOG = CURRENT_DATABASE()
              AND TABLE_SCHEMA = 'RAW_YARDI') DataRefresh ON 1=1  
WHERE 
	KL_PROPERTY.ACQUISITION_DATE IS NOT NULL AND 
	KL_PROPERTY.ACQUISITION_DATE <= CalculationPeriod AND
    (KL_PROPERTY.sale_date IS NULL OR KL_PROPERTY.sale_date >= CalculationPeriod) AND 
	LEFT(KL_PROPERTY.YARDI_ID,1) = 'h'

 $$;


/*ROLLBACK*/
DROP FUNCTION IF EXISTS UTILITY.FN_KL_UNDERWRITING_FOR_DATE(DATE);