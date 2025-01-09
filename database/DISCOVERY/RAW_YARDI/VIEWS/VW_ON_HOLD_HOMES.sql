/*CREATE*/
CREATE OR REPLACE VIEW RAW_YARDI.VW_ON_HOLD_HOMES AS (
SELECT
	 CURRENT_DATE                                  AS Report_Date
	,KL_PROPERTY.Yardi_ID                           AS Yardi_ID
	,KL_property.Address                            AS Address
	,UNIT.HMY                                       AS hUnit
	,KL_PROPERTY.hProperty                          AS hProperty
	,KL_property.Acquisition_Date                   AS Acquisition_Date
	,PROPBUT_UNDERWRITING.dealName                  AS Deal_Name
	,KL_PROPERTY.City                               AS City            
	,KL_PROPERTY.State                              AS State  
	,KL_PROPERTY.ZIPCODE                            AS Zip  
    ,KL_PROPERTY.market_MSA                         AS Market_MSA
	,KL_PROPERTY.BEDROOMS                           AS Bedrooms
	,KL_PROPERTY.Bathrooms                          AS Bathrooms
	,kl_PROPERTY.SQUARE_FEET                        AS Square_Feet
	,CASE WHEN KL_property.Acquisition_Date IS NULL THEN NULL 
		  WHEN LEFT(KL_CURRENT_STATUS.UNIT_Status,3) = 'Occ' AND TENANT.SLASTNAME NOT LIKE 'MasterLease%' THEN NULL	
		  WHEN LEFT(KL_CURRENT_STATUS.UNIT_Status,3) = 'Occ' AND TENANT.SLASTNAME LIKE 'MasterLease%' THEN KL_property.Acquisition_Date	
		  WHEN LEFT(KL_CURRENT_STATUS.UNIT_Status,3) = 'Not' THEN TENANT.DTMOVEOUT 
		  WHEN LEFT(KL_CURRENT_STATUS.UNIT_Status,3) = 'Vac' AND PastTenant.HPROPERTY IS NULL THEN KL_property.Acquisition_Date
		  ELSE PastTenant.Last_Move_Out 
		  END                                       AS Vacancy_Date

	,CASE WHEN KL_property.Acquisition_Date IS NULL THEN NULL 
	      WHEN LEFT(KL_CURRENT_STATUS.UNIT_Status,3) = 'Occ' THEN 0  
		  WHEN LEFT(KL_CURRENT_STATUS.UNIT_Status,3) = 'Not' THEN DATEDIFF(DAY,TENANT.DTMOVEOUT,GETDATE())
		  WHEN LEFT(KL_CURRENT_STATUS.UNIT_Status,3) = 'Vac' AND PastTenant.HPROPERTY IS NULL THEN DATEDIFF(DAY,KL_property.Acquisition_Date,GETDATE())
		  ELSE DATEDIFF(DAY,PastTenant.Last_Move_Out,GETDATE()) 
		  END                                       AS Days_Vacant		
	,MM2WO.dtDue                                    AS Open_Turn_Due_Date
	,CASE WHEN MM2WO.dtDue IS NOT NULL THEN DATEDIFF(DAY,GETDATE(),MM2WO.dtDue) 
          ELSE NULL END                             AS Days_to_Complete
	,FUTURETENANT.HMYPERSON                         AS FUTURETENANT_HMY
	,FUTURETENANT.DTMOVEIN                          AS Upcoming_Move_In_Date
	,CASE WHEN KL_PROPERTY.Acquisition_Date IS NULL THEN 'Not Yet Purchased' 
        ELSE KL_CURRENT_STATUS.UNIT_Status END      AS Unit_Status
	,KL_CURRENT_STATUS.MASTER_STATUS                AS Master_Status
	,KL_CURRENT_STATUS.MASTER_STATUS_Start_Date     AS Master_Status_Start_Date
	,KL_CURRENT_STATUS.CONSTRUCTION_CERT_DATE       AS Construction_Cert_Date
	,KL_CURRENT_STATUS.Marketing_Cert_Date          AS Marketing_Cert_Date
	,KL_CURRENT_STATUS.Marketing_Cert_By            AS Marketing_Cert_By
	,CASE WHEN KL_CURRENT_STATUS.Master_Status LIKE '%Marketing%' THEN DATEDIFF(DAY,KL_CURRENT_STATUS.Master_Status_Start_Date, GETDATE()) 
            ELSE 0 END                              AS Days_In_Marketing
	,KL_CURRENT_STATUS.On_Hold
	,CONCAT(holds.HoldReason, ': ',holds.NotesComments) AS Hold_Notes
	,KL_CURRENT_STATUS.Hold_Start_Date              AS Hold_Start_Date
	,CASE WHEN KL_CURRENT_STATUS.On_Hold = 'Yes' THEN CONCAT('Yes - ',KL_CURRENT_STATUS.Hold_Reason) 
        ELSE 'No' END                               AS Hold_Reason
	,KL_CURRENT_STATUS.Construction_Job             AS Construction_Job
	,CASE WHEN MM2WO.SCATEGORY = 'Make Ready' AND KL_CURRENT_STATUS.Master_Status LIKE '%Stabilized%' THEN 'Turnover'
		  WHEN MM2WO.SCATEGORY = 'Make Ready' AND KL_PROPERTY.Acquisition_Source LIKE '%Homebuilder%' THEN 'New Build'
		  WHEN MM2WO.SCATEGORY = 'Make Ready' AND KL_PROPERTY.Acquisition_Source NOT LIKE '%Homebuilder%' THEN 'Initial Repair'
		  ELSE MM2WO.SCATEGORY 
		  END                                       AS Job_Type
	,WOBUT_MARKETING.dtprelease                     AS Prelease_Date
	,WOBUT_MARKETING.preleasenotes                  AS Prelease_Notes
	,WOBUT_MARKETING.dtAutoShow                     AS Auto_Show_Date
	,WOBUT_MARKETING.autoshownotes                  AS Auto_Show_Notes
	,CASE 
		WHEN FUTURETENANT.HMYPERSON IS NOT NULL THEN 'Lease In Place'
		WHEN KL_CURRENT_STATUS.Auto_Show_Date IS NOT NULL THEN 'In Auto Showing' 
		WHEN KL_CURRENT_STATUS.Master_Status LIKE '%Marketing%' AND KL_CURRENT_STATUS.Pre_Lease_Date IS NOT NULL THEN 'In Preleasing Need to List'
		WHEN KL_CURRENT_STATUS.Pre_Lease_Date IS NOT NULL THEN 'In Preleasing'
		WHEN KL_CURRENT_STATUS.Master_Status LIKE '%Marketing%' AND KL_CURRENT_STATUS.Auto_Show_Date IS NULL THEN 'Need to List'
		ELSE NULL
		END                                         AS Marketed_Status
	,WOBUT_MARKETING.LEASINGNOTES                   AS Leasing_Notes    	
	,UNIT.SRENT                                     AS Rent
	,29                                             AS Amenity_Fee  -- THIS IS WRONG
	,PROPBUT_UNDERWRITING.stabilizedGrossPotentialRent/12 AS Underwritten_Rent
	,UNIT.SRENT + 29 - (PROPBUT_UNDERWRITING.stabilizedGrossPotentialRent/12) AS Variance_to_UW
	,CASE WHEN BudgetRent.Budget IS NULL THEN PROPBUT_UNDERWRITING.stabilizedGrossPotentialRent/12
		  WHEN BudgetRent.Budget < (PROPBUT_UNDERWRITING.stabilizedGrossPotentialRent/12) THEN PROPBUT_UNDERWRITING.stabilizedGrossPotentialRent/12
		  ELSE BudgetRent.Budget  END               AS Target_Rent
	,IFNULL(PastTenant.SRENT,0)                     AS Previous_Rent

FROM RAW_YARDI.KL_PROPERTY
LEFT OUTER JOIN RAW_YARDI.KL_CURRENT_STATUS ON KL_PROPERTY.HPROPERTY = KL_CURRENT_STATUS.HPROPERTY
LEFT OUTER JOIN RAW_YARDI.UNIT ON KL_PROPERTY.HPROPERTY = UNIT.HPROPERTY
LEFT OUTER JOIN RAW_YARDI.PROPBUT_UNDERWRITING ON KL_PROPERTY.HPROPERTY = PROPBUT_UNDERWRITING.HCODE
--LEFT OUTER JOIN RAW_YARDI.PROPBUT_HOTSHEET ON KL_PROPERTY.HPROPERTY = PROPBUT_HOTSHEET.HCODE
LEFT OUTER JOIN (SELECT * FROM RAW_YARDI.PROPBUT_HOLDREASONS WHERE EndDate IS NULL) holds on holds.hcode = KL_CURRENT_STATUS.hProperty
LEFT OUTER JOIN 
	(SELECT hppty, MAX(Budget) AS Budget
		FROM
			(SELECT 
			 GLTOTAL.Hppty
			,GLTOTAL.umonth
			,SUM(GLTOTAL.SBUDGET) AS Budget
			FROM RAW_YARDI.GLTOTAL
			LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLTOTAL.HACCT = KL_ACCOUNT_MAP.hAcct
			WHERE KL_ACCOUNT_MAP.Financials_Subcategory = 'Base Rental Income'
			AND IBOOK = 1 
			AND YEAR(GLTOTAL.umonth) = YEAR(GETDATE())
			AND IFNULL(GLTOTAL.SBUDGET,0) <> 0 
			GROUP BY GLTOTAL.umonth, GLTOTAL.Hppty) a
		GROUP BY hppty) BudgetRent ON BudgetRent.Hppty = KL_PROPERTY.HPROPERTY

-- Tenant Information 

LEFT OUTER JOIN -- Current 
	(SELECT TENANT.*, CASE WHEN SFIELDS9 IS NULL THEN 'Organic' ELSE SFIELDS9 END AS Inherited_or_Organic 
		FROM RAW_YARDI.TENANT
		WHERE ISTATUS IN (0,3,4)) TENANT ON TENANT.HPROPERTY = KL_PROPERTY.HPROPERTY 

LEFT OUTER JOIN -- Future
	(SELECT TENANT.HPROPERTY, TENANT.HMYPERSON, TENANT.SFIRSTNAME, TENANT.SLASTNAME, TENANT.ISTATUS, PROSPECT.sStatus, GUESTCARD_APPROVAL.type, 
		CASE WHEN TENANT.iStatus = 2 THEN TENANT.DTSIGNDATE ELSE prospect.dtApprove END AS DTSIGNDATE, TENANT.DTMOVEIN
		FROM RAW_YARDI.TENANT
		LEFT OUTER JOIN RAW_YARDI.prospect ON TENANT.hProspect = prospect.hMy
		LEFT OUTER JOIN RAW_YARDI.GUESTCARD_APPROVAL ON TENANT.hProspect = GUESTCARD_APPROVAL.HCODE
		WHERE ISTATUS IN (2) OR (prospect.sStatus = 'Approved' AND TENANT.ISTATUS = 6)) FUTURETENANT ON FUTURETENANT.HPROPERTY = KL_PROPERTY.HPROPERTY 

LEFT OUTER JOIN -- Past 
	(SELECT 
		HPROPERTY
		,DTMOVEOUT AS Last_Move_Out
		,CASE WHEN SFIELDS9 IS NULL THEN 'Organic' ELSE SFIELDS9 END AS Inherited_or_Organic
		,SRENT
		FROM RAW_YARDI.TENANT
		WHERE HMYPERSON IN(SELECT 
						MAX(HMYPERSON) AS HMYPERSON
						FROM TENANT
						WHERE ISTATUS IN (1)
						GROUP BY HPROPERTY)) PastTenant ON PastTenant.HPROPERTY = KL_PROPERTY.HPROPERTY 

-- Turn Information 

LEFT OUTER JOIN RAW_YARDI.MM2WO on MM2WO.HMY  = kl_CURRENT_STATUS.Construction_Job
LEFT OUTER JOIN RAW_YARDI.WOBUT_MARKETING ON WOBUT_MARKETING.HCODE = MM2WO.HMY

WHERE UNIT.EXCLUDE = 0
AND LEFT(KL_PROPERTY.Yardi_ID,1) = 'h' 
AND PROPBUT_UNDERWRITING.DTSOLD IS NULL 
AND KL_Current_Status.On_Hold = 'Yes'
ORDER BY Construction_Cert_Date ASC
);

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_YARDI.VW_ON_HOLD_HOMES;