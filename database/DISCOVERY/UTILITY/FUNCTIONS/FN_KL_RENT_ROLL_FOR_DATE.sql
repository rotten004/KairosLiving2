/*CHANGE*/
CREATE OR REPLACE FUNCTION UTILITY.FN_KL_RENT_ROLL_FOR_DATE (CalculationPeriod date)
    RETURNS TABLE ("Calculation Period" date, "Last Data Refresh" datetime, "Books Selected" varchar, "Yardi ID" varchar, "Address" varchar, "City" varchar, "State" varchar, "Zip Code" varchar, "Deal Name" varchar, "Occupancy Status" varchar, "Resident ID" varchar, "Resident Name" varchar, "Organic or Inherited" varchar, "Subsidy or Market" varchar, "Move In Date" datetime, "Upcoming Move Out Date" datetime, "Lease Start" datetime, "Lease End" datetime, "Lease Term (Months)" number(38,2), "Remaining Term (Months)" number(38,2), "Lease Renewal Date" datetime, "Responsibility Date" datetime, "MTM" varchar, "Rent (Per Month)" number(38,2), "MTM Charges (Per Month)" number(38,2), "STL Charges (Per Month)" number(38,2), "Additional Recurring Charges (Per Month)" number(38,2), "Security Deposit" number(38,2), "Pet Deposit" number(38,2), "Last Months Rent" number(38,2), "Jetty Deposit" number(38,2), "Rhino Deposit" number(38,2), "Lease Lock Deposit" number(38,2), "Total Days Occupied" number(38,2),"Base Rent Only" number(38,2),"Amenity Fee" number(38,2))


/*11.01.2022 - BO Created based on KL_RENT_ROLL
        Default Book for Deposits set to Accrual (Book 1)*/

/*11.06.2023 - BO Updated to look to "Responsibility Date" before move out date so we can capture economical occupancy vs physical vacancy. 
	Passing on updating First Lease Start Date vs Move In Date since there's only 9 occassions life to date where these differ.*/	

/*01.09.2024 - BO - Added new deposit types and base rent/amenity break out */		

/*09.30.2025 - BO - Worked in updates for Deferred deposits */	

/*05.04.2026 - BO - Added caluse for Rent / Rent Only for the midmonth lease renewals  */	

/*SET CalculationPeriod = TO_DATE('10/31/2019','AUTO');*/

AS
$$

SELECT 
	 CalculationPeriod AS "Calculation Period"
    ,TO_TIMESTAMP_NTZ(DataRefresh.LAST_ALTERED) AS "Last Data Refresh" 
	,'Accrual (Default)' AS "Books Selected"
    ,PROPERTY.SCODE AS "Yardi ID"
	,PROPERTY.SADDR1 AS "Address"
	,PROPERTY.SCITY AS "City"
	,PROPERTY.SSTATE AS "State"
	,PROPERTY.SZIPCODE AS "Zip Code"
	,PROPBUT_UNDERWRITING.dealName AS "Deal Name"
	,CASE WHEN OccupiedOnly."Occupancy Status On Date" = 'Occupied' THEN 'Occupied'
		ELSE 'Vacant' End AS "Occupancy Status"
	,"Tenant ID" AS "Resident ID"
	,CASE WHEN "Tenant ID" IS NULL THEN NULL ELSE CONCAT("SFIRSTNAME",' ',"SLASTNAME") END AS "Resident Name"
	,CASE WHEN TENANT.SFIELDS9 IS NULL AND OccupiedOnly."Occupancy Status On Date" = 'Occupied'  
		THEN 'Organic' ELSE TENANT.SFIELDS9 END AS "Organic or Inherited"
	,CASE WHEN "Subsidy or Market" IS NOT NULL AND OccupiedOnly."Occupancy Status On Date" = 'Occupied' THEN "Subsidy or Market"
		WHEN "Subsidy or Market" IS NULL AND OccupiedOnly."Occupancy Status On Date" = 'Occupied' THEN 'Market'
		ELSE NULL END AS "Subsidy or Market"
	,TENANT.DTMOVEIN AS "Move In Date"
	,CASE WHEN TENANT.ISTATUS = 3 THEN NULL ELSE TENANT.DTMOVEOUT END AS "Upcoming Move Out Date" -- Adjusted 1.10.2022


	,CASE WHEN "Tenant ID" IS NULL THEN NULL 
		  WHEN LeaseAtDate."Lease Start" IS NOT NULL THEN LeaseAtDate."Lease Start" 
		  ELSE MostRecentLease.dtLeaseFrom END AS "Lease Start" -- Updated 8.05.2021 to include lease terms for MTM tenants 
	,CASE WHEN "Tenant ID" IS NULL THEN NULL 
		  WHEN LeaseAtDate."Lease End" IS NOT NULL THEN LeaseAtDate."Lease End" -- Updated 8.05.2021 to include lease terms for MTM tenants 
		  ELSE MostRecentLease.dtLeaseTo END AS "Lease End"
		

	,CASE WHEN "Tenant ID" IS NULL THEN NULL 
		  WHEN LeaseAtDate."Lease Start" IS NOT NULL THEN ROUND((DATEDIFF(DAY,LeaseAtDate."Lease Start",LeaseAtDate."Lease End")/30),0.00)  -- Updated 8.05.2021 to include lease terms for MTM tenants 
		  ELSE  ROUND((DATEDIFF(DAY,MostRecentLease.dtLeaseFrom,MostRecentLease.dtLeaseTo)/30),0.00) END AS  "Lease Term (Months)"

		  		   		   
	,CASE WHEN "Tenant ID" IS NULL THEN NULL
		WHEN LeaseAtDate."Lease End" < CalculationPeriod THEN 0
		WHEN LeaseAtDate."Lease End" IS NULL THEN 0 -- Updated 8.05.2021 to include lease terms for MTM tenants  
		ELSE ROUND((DATEDIFF(DAY,LAST_DAY(CalculationPeriod),LeaseAtDate."Lease End")/30),0.00)  
		END AS "Remaining Term (Months)"
	
	
	,Renewals."Renewal Date" AS "Lease Renewal Date" -- anything renewed before the calculation period date
	,TENANT.dtResponsibility AS "Responsibility Date"
	,CASE WHEN OccupiedOnly."Occupancy Status On Date" IS NULL THEN NULL 
		  WHEN LEFT(PROPERTY.SCODE,1) = 'c' THEN NULL 
		  WHEN LeaseAtDate."Lease Start" IS NULL AND OccupiedOnly."Occupancy Status On Date" = 'Occupied' THEN 'Yes' 
		  WHEN LeaseAtDate."Lease End" < DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY((CalculationPeriod))) AND OccupiedOnly."Occupancy Status On Date" = 'Occupied' THEN 'Yes'
		  ELSE 'No' END AS "MTM"
	,CASE WHEN  b."Total Days Occupied" > 0 AND Renewals."Renewal Date" IS NOT NULL AND LAST_DAY(LeaseAtDate."Lease Start",'MONTH') = LAST_DAY(CalculationPeriod,'MONTH') AND LeaseAtDate."Lease Start" < LAST_DAY(CalculationPeriod,'MONTH') THEN IFNULL(MostRecentLease.cRENT,0) + IFNULL(Amenity_Fee,0)
	      	/*^^05.04.2026 - Added clause for if a renewal happens mid month. Want to grab the latest rent, not the mixed rent from the ledger*/
		  WHEN  b."Total Days Occupied" > 0 THEN ROUND(IFNULL(LeaseMonthRentCharges."Rent",0.00)  / b."Total Days Occupied" * DATEDIFF(DAY,LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)),DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod)))),0.00)  
		  ELSE 0.00 END AS "Rent (Per Month)"
	,CASE WHEN IFNULL(MTMCharges."MTM Charges",0.00) < 0 THEN 0 -- Added 7.7.2021 
		  WHEN  b."Total Days Occupied" > 0 THEN ROUND(IFNULL(MTMCharges."MTM Charges",0.00)  / b."Total Days Occupied" * DATEDIFF(DAY,LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)),DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod)))),0.00)  
		  ELSE 0.00 END AS "MTM Charges (Per Month)"	
	,CASE WHEN IFNULL(STLCharges."STL Charges",0.00) < 0 THEN 0 -- Added 7.7.2021 
		  WHEN  b."Total Days Occupied" > 0 THEN ROUND(IFNULL(STLCharges."STL Charges",0.00)  / b."Total Days Occupied" * DATEDIFF(DAY,LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)),DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod)))),0.00)  
		  ELSE 0.00 END AS "STL Charges (Per Month)"	
	,CASE WHEN IFNULL(LeaseMonthAdditionalCharges."Additional Rent",0.00) < 0 THEN 0 -- Added 7.7.2021 
		  WHEN  b."Total Days Occupied" > 0 THEN ROUND(IFNULL(LeaseMonthAdditionalCharges."Additional Rent",0.00)  / b."Total Days Occupied" * DATEDIFF(DAY,LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)),DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod)))),0.00)  
		  ELSE 0.00 END AS "Additional Recurring Charges (Per Month)"
	,IFNULL(sd."Security Deposit",0.00) + IFNULL(Installments.Deposit_Installments,0.00) AS "Security Deposit"
	,IFNULL(pd."Pet Deposit",0.00) AS "Pet Deposit"
	,IFNULL(lmr."Last Months Rent",0.00) AS "Last Months Rent"
	,CASE WHEN GUESTCARD_APPROVAL.deposit_type IN('Jetty Bond','Multiple','Traditional & Jetty Bond','Traditional & Other Deposit Alternative','The Guarantors','Traditonal & The Guarantors') AND GUESTCARD_APPROVAL.sd_jetty IS NOT NULL AND GUESTCARD_APPROVAL.sd_jetty <> 0 THEN GUESTCARD_APPROVAL.sd_jetty
		  WHEN GUESTCARD_APPROVAL.deposit_type = 'Jetty Bond' THEN GUESTCARD_APPROVAL.sd_actual
		  WHEN GUESTCARD_APPROVAL.deposit_type = 'Other Deposit Alternative' AND GUESTCARD_APPROVAL.sd_jetty IS NOT NULL AND GUESTCARD_APPROVAL.sd_jetty <> 0 THEN GUESTCARD_APPROVAL.sd_jetty
		  WHEN GUESTCARD_APPROVAL.deposit_type = 'Other Deposit Alternative' THEN GUESTCARD_APPROVAL.sd_actual
		  WHEN GUESTCARD_APPROVAL.deposit_type IN('Multiple','Traditional & Jetty Bond','Traditional & Other Deposit Alternative') THEN GUESTCARD_APPROVAL.sd_actual
		  WHEN GUESTCARD_APPROVAL.deposit_type LIKE 'Deferred &%' AND GUESTCARD_APPROVAL.deposit_type <> 'Deferred & Traditional' THEN GUESTCARD_APPROVAL.sd_jetty
		  ELSE 0.00 END AS "Jetty Deposit"
	,CASE WHEN GUESTCARD_APPROVAL.deposit_type IN('Rhino','Traditional & Rhino') AND GUESTCARD_APPROVAL.sd_jetty IS NOT NULL AND GUESTCARD_APPROVAL.sd_jetty <> 0 THEN GUESTCARD_APPROVAL.sd_jetty
		  WHEN GUESTCARD_APPROVAL.deposit_type = 'Rhino' THEN GUESTCARD_APPROVAL.sd_actual
		  ELSE 0.00 END AS "Rhino Deposit"
	,CASE WHEN GUESTCARD_APPROVAL.deposit_type IN('Lease Lock','Traditional & Lease Lock') AND GUESTCARD_APPROVAL.sd_jetty IS NOT NULL AND GUESTCARD_APPROVAL.sd_jetty <> 0 THEN GUESTCARD_APPROVAL.sd_jetty
		  WHEN GUESTCARD_APPROVAL.deposit_type = 'Lease Lock' THEN GUESTCARD_APPROVAL.sd_actual
		  ELSE 0.00 END AS "Lease Lock Deposit"

		  ,"Total Days Occupied"

	,CASE WHEN  b."Total Days Occupied" > 0 AND Renewals."Renewal Date" IS NOT NULL AND LAST_DAY(LeaseAtDate."Lease Start",'MONTH') = LAST_DAY(CalculationPeriod,'MONTH') AND  LeaseAtDate."Lease Start" < LAST_DAY(CalculationPeriod,'MONTH') THEN IFNULL(MostRecentLease.cRENT,0) 
	      	/*^^05.04.2026 - Added clause for if a renewal happens mid month. Want to grab the latest rent, not the mixed rent from the ledger*/
		  WHEN  b."Total Days Occupied" > 0 THEN ROUND(IFNULL(LeaseMonthRentOnlyCharges.Rent_Only,0.00)  / b."Total Days Occupied" * DATEDIFF(DAY,LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)),DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod)))),0.00)  
		  ELSE 0.00 END AS "Base Rent Only"		
	,CASE WHEN  b."Total Days Occupied" > 0 THEN ROUND(IFNULL(LeaseMonthAmenityOnlyCharges.Amenity_Fee,0.00)  / b."Total Days Occupied" * DATEDIFF(DAY,LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)),DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod)))),0.00)  
		  ELSE 0.00 END AS "Amenity Fee"				    
            

FROM RAW_YARDI.PROPERTY
LEFT OUTER JOIN RAW_YARDI.SFHHome ON SFHHome.HPROPERTY = PROPERTY.HMY 
LEFT OUTER JOIN RAW_YARDI.ATTRIBUTES ON ATTRIBUTES.HPROP = PROPERTY.HMY 
LEFT OUTER JOIN RAW_YARDI.PROPBUT_UNDERWRITING ON PROPBUT_UNDERWRITING.HCODE = PROPERTY.HMY
LEFT OUTER JOIN RAW_YARDI.UNIT ON UNIT.HPROPERTY = PROPERTY.HMY
LEFT OUTER JOIN 
(SELECT 
		 PROPERTY.HMY AS Property
		,"Occupancy Status On Date"
		,Tenant
		,"Tenant ID"
		,"DTMOVEIN"
	FROM RAW_YARDI.PROPERTY
	LEFT OUTER JOIN -- below code is to determine the occupancy of a property ON a date in time. 
		(SELECT  
				 PROPERTY.HMY AS Property
				,PROPERTY.SCODE AS "Yardi ID"
				,TENANT.HMYPERSON AS Tenant
				,TENANT.SCODE AS "Tenant ID"
				,TENANT."DTMOVEIN"
					,CASE 
						WHEN (TENANT.SFIELDS9 IN ('Organic') OR TENANT.SFIELDS9 IS NULL) AND TENANT.DTMOVEIN > CalculationPeriod THEN 'Vacant'
						WHEN TENANT.SFIELDS9 IN ('Inherited') AND dtPurchase <= CalculationPeriod AND TENANT.DTMOVEIN <= CalculationPeriod AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NULL THEN 'Occupied'
						WHEN (TENANT.SFIELDS9 IN ('Organic') OR TENANT.SFIELDS9 IS NULL) AND TENANT.DTMOVEIN <= CalculationPeriod and COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NULL THEN 'Occupied'
						WHEN (TENANT.SFIELDS9 IN ('Organic') OR TENANT.SFIELDS9 IS NULL) AND TENANT.DTMOVEIN <= CalculationPeriod AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) >= CalculationPeriod THEN 'Occupied'
						WHEN TENANT.SFIELDS9 IN ('Inherited') AND dtPurchase <= CalculationPeriod AND TENANT.DTMOVEIN <= CalculationPeriod AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) >= CalculationPeriod THEN 'Occupied'
						WHEN COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) < DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),1) THEN 'Vacant'
						END AS "Occupancy Status On Date"
			FROM RAW_YARDI.TENANT 
			LEFT OUTER JOIN RAW_YARDI.PROPERTY ON PROPERTY.HMY = TENANT.HPROPERTY
			LEFT OUTER JOIN RAW_YARDI.SFHHome ON SFHHome.hProperty = PROPERTY.HMY 
            LEFT OUTER JOIN RAW_YARDI.TENANT NextResident ON NextResident.HPROPERTY = TENANT.HPROPERTY AND NextResident.DTMOVEIN > TENANT.DTMOVEIN
                                    AND NextResident.ISTATUS IN (0,1,3,4) AND NextResident.DTMOVEIN <= TENANT.dtResponsibility 
			                        AND NextResident.DTMOVEIN <= CalculationPeriod /*Added 6.18.2024 so make sure we capture period in between lease take over*/
			WHERE TENANT.ISTATUS IN (0,1,3,4) 
                AND NextResident.HMYPERSON IS NULL /*No One took Over the Lease*/
                AND SFHHOME.dtpurchase IS NOT NULL 
				AND SFHHOME.dtpurchase <= CalculationPeriod AND 
			(((TENANT.SFIELDS9 = 'Organic' OR TENANT.SFIELDS9 IS NULL) AND TENANT.DTMOVEIN <= CalculationPeriod) OR (TENANT.SFIELDS9 = 'Inherited' AND TENANT.DTMOVEIN <= CalculationPeriod AND dtPurchase <=CalculationPeriod)) AND 
			(COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NULL OR COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) >= CalculationPeriod)) OccupancyOnADay ON PROPERTY.HMY = OccupancyOnADay.Property -- END OF OCCUPANCY ON A DATE QUERY 
	WHERE OccupancyOnADay."Occupancy Status On Date" = 'Occupied') OccupiedOnly ON OccupiedOnly.Property = PROPERTY.HMY -- JOIN ON PROPERTY HERE. Only care about occupied, If not occupied, its vacant
LEFT OUTER JOIN 
		(SELECT HPERSON, SUM(STOTALAMOUNT) AS "Rent"
			FROM RAW_YARDI.TRANS 
			LEFT OUTER JOIN RAW_YARDI.KL_Charge_Map ON KL_Charge_Map.hCharge = TRANS.HRETENTIONACCT
			WHERE ITYPE = 7 AND 
			KL_Charge_Map.Rent = 1 AND 
			UPOSTDATE  >= DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),1) AND 
			UPOSTDATE <= CalculationPeriod 
			GROUP BY HPERSON) AS LeaseMonthRentCharges ON LeaseMonthRentCharges.HPERSON = Tenant -- associating charges to the person, not the property 
LEFT OUTER JOIN 
		(SELECT HPERSON, SUM(STOTALAMOUNT) AS "Additional Rent"
			FROM RAW_YARDI.TRANS 
			LEFT OUTER JOIN RAW_YARDI.KL_Charge_Map ON KL_Charge_Map.hCharge = TRANS.HRETENTIONACCT
			WHERE ITYPE = 7 AND 
			KL_Charge_Map.Additional_Rent = 1 AND 
			KL_CHARGE_MAP.hCharge <> 26 AND
			KL_Charge_Map.MTM = 0 AND 
			KL_CHARGE_MAP.STL = 0 AND
			UPOSTDATE  >= DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) AND 
			UPOSTDATE  >= DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),1) AND 
			UPOSTDATE <= CalculationPeriod 
			GROUP BY HPERSON) AS LeaseMonthAdditionalCharges ON LeaseMonthAdditionalCharges.HPERSON = Tenant -- associating charges to the person, not the property 
LEFT OUTER JOIN 
		(SELECT HPERSON, SUM(STOTALAMOUNT) AS "MTM Charges"
			FROM RAW_YARDI.TRANS 
			LEFT OUTER JOIN RAW_YARDI.KL_Charge_Map ON KL_Charge_Map.hCharge = TRANS.HRETENTIONACCT
			WHERE ITYPE = 7 AND 
			KL_Charge_Map.MTM = 1 AND 
			UPOSTDATE  >= DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) AND 
			UPOSTDATE  >= DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),1) AND 
			UPOSTDATE <= CalculationPeriod 
			GROUP BY HPERSON) AS MTMCharges ON MTMCharges.HPERSON = Tenant -- associating charges to the person, not the property 
LEFT OUTER JOIN 
		(SELECT HPERSON, SUM(STOTALAMOUNT) AS "STL Charges"
			FROM RAW_YARDI.TRANS 
			LEFT OUTER JOIN RAW_YARDI.KL_Charge_Map ON KL_Charge_Map.hCharge = TRANS.HRETENTIONACCT
			WHERE ITYPE = 7 AND 
			KL_Charge_Map.STL = 1 AND 
			UPOSTDATE  >= DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) AND 
			UPOSTDATE  >= DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),1) AND 
			UPOSTDATE <= CalculationPeriod 
			GROUP BY HPERSON) AS STLCharges ON STLCharges.HPERSON = Tenant -- associating charges to the person, not the property 
LEFT OUTER JOIN RAW_YARDI.TENANT ON Tenant.HMYPERSON = OccupiedOnly.Tenant
LEFT OUTER JOIN RAW_YARDI.GUESTCARD_APPROVAL ON TENANT.hProspect = GUESTCARD_APPROVAL.HCODE
LEFT OUTER JOIN 
		(SELECT 
				hTent
				,MAX(dtLeaseFrom) AS "Lease Start"
				,MAX(dtLeaseTo) AS "Lease End"
				,MAX(dtOccurred) as "Date Occured" 
				FROM RAW_YARDI.Lease_History
				WHERE Lease_History.sStatus in ('Past', 'Current') 
				AND iInactiveProposal = 0 -- Only Active records
				AND dtLeaseFrom <= CalculationPeriod
				AND dtLeaseTo > DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),1)
				GROUP BY hTent
			) LeaseAtDate ON LeaseAtDate.hTent = Tenant
LEFT OUTER JOIN
		(SELECT 
				hTent
				,MAX(dtScheduled) AS "Renewal Date"
				FROM RAW_YARDI.Lease_History
				WHERE Lease_History.sStatus IN ('Past', 'Current','Scheduled')
				AND dtScheduled IS NOT NULL 
				AND iInactiveProposal = 0
				GROUP BY hTent
		) Renewals ON Renewals.hTent = Tenant
LEFT OUTER JOIN 
		(SELECT HPROPERTY, MAX(COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT)) AS "Last Move Out"
			FROM RAW_YARDI.TENANT
			WHERE ISTATUS IN (1) 
			AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) <= DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),1)
			AND TENANT.SLASTNAME <> 'Test'
			GROUP BY HPROPERTY) PASTTENANT ON PROPERTY.HMY = PASTTENANT.HPROPERTY

LEFT OUTER JOIN
	(SELECT 
		HPERSON
		,CASE WHEN HRETENTIONACCT = 2 THEN 'Market' 
			  WHEN HRETENTIONACCT IN (3,4) THEN 'Subsidy'
			  END AS "Subsidy or Market"
		FROM RAW_YARDI.TRANS 
		WHERE HMY IN(SELECT MAX(HMY)
					FROM RAW_YARDI.TRANS 
					WHERE HRETENTIONACCT IN (2,3,4)
					AND STOTALAMOUNT > 0 -- Want to capture the latest charge that isn't a reversal
					GROUP BY HPERSON)) SubsidyOrMarket ON SubsidyOrMarket.HPERSON = Tenant

LEFT OUTER JOIN 
		(SELECT a.HPROPERTY, SUM(a."Days Occupied") as "Total Days Occupied"
			FROM	
			(SELECT 
						TENANT.HPROPERTY
						,CASE
							WHEN (TENANT.SFIELDS9 = 'Organic' or TENANT.SFIELDS9 IS NULL) AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NOT NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) <= TENANT.DTMOVEIN AND DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))) <= COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) THEN DATEDIFF(DAY,DTMOVEIN,DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod)))) + 1
							WHEN (TENANT.SFIELDS9 = 'Organic' or TENANT.SFIELDS9 IS NULL) AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NOT NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) > TENANT.DTMOVEIN AND DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))) <= COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) THEN DATEDIFF(DAY,DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))),DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))))
							WHEN (TENANT.SFIELDS9 = 'Organic' or TENANT.SFIELDS9 IS NULL) AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NOT NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) > TENANT.DTMOVEIN AND DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))) > COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) THEN DATEDIFF(DAY,DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))),COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT))
							WHEN (TENANT.SFIELDS9 = 'Organic' or TENANT.SFIELDS9 IS NULL) AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NOT NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) <= TENANT.DTMOVEIN AND DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))) > COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) THEN DATEDIFF(DAY,DTMOVEIN,COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT)) + 1
							WHEN (TENANT.SFIELDS9 = 'Organic' or TENANT.SFIELDS9 IS NULL) AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) < TENANT.DTMOVEIN THEN DATEDIFF(DAY,DTMOVEIN,DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod)))) + 1
							WHEN (TENANT.SFIELDS9 = 'Organic' or TENANT.SFIELDS9 IS NULL) AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) = TENANT.DTMOVEIN THEN DATEDIFF(DAY,DTMOVEIN,DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))))
							WHEN (TENANT.SFIELDS9 = 'Organic' or TENANT.SFIELDS9 IS NULL) AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) > TENANT.DTMOVEIN THEN DATEDIFF(DAY,DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))),DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))))
							WHEN TENANT.SFIELDS9 IN ('Inherited', 'Potential CFK') AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NOT NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) <= dtPurchase AND TENANT.DTMOVEIN <= dtPurchase AND DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))) <= COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) THEN DATEDIFF(DAY,dtPurchase,DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod)))) + 1 -- Adjusted for Inherited Move Ins After Purchase
							WHEN TENANT.SFIELDS9 IN ('Inherited', 'Potential CFK') AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NOT NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) <= dtPurchase AND TENANT.DTMOVEIN > dtPurchase AND DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))) <= COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) THEN DATEDIFF(DAY,DTMOVEIN,DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod)))) + 1
							WHEN TENANT.SFIELDS9 IN ('Inherited', 'Potential CFK') AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NOT NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) > dtPurchase AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) > TENANT.DTMOVEIN AND DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))) <= COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) THEN DATEDIFF(DAY,DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))),DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))))
							WHEN TENANT.SFIELDS9 IN ('Inherited', 'Potential CFK') AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NOT NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) > dtPurchase AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) > TENANT.DTMOVEIN AND DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))) > COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) THEN DATEDIFF(DAY,DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))),COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT))
							WHEN TENANT.SFIELDS9 IN ('Inherited', 'Potential CFK') AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NOT NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) < dtPurchase AND TENANT.DTMOVEIN <= dtPurchase AND DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))) > COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) THEN DATEDIFF(DAY,dtPurchase,COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT)) + 1						
							WHEN TENANT.SFIELDS9 IN ('Inherited', 'Potential CFK') AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NOT NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) < dtPurchase AND TENANT.DTMOVEIN > dtPurchase AND DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))) > COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) THEN DATEDIFF(DAY,DTMOVEIN,COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT)) + 1
							WHEN TENANT.SFIELDS9 IN ('Inherited', 'Potential CFK') AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NOT NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) = dtPurchase AND TENANT.DTMOVEIN <= dtPurchase AND DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))) > COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) THEN DATEDIFF(DAY,dtPurchase,COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT))
							WHEN TENANT.SFIELDS9 IN ('Inherited', 'Potential CFK') AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NOT NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) = dtPurchase AND TENANT.DTMOVEIN > dtPurchase AND DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))) > COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) THEN DATEDIFF(DAY,DTMOVEIN,COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT))
							WHEN TENANT.SFIELDS9 IN ('Inherited', 'Potential CFK') AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) < dtPurchase AND TENANT.DTMOVEIN <= dtPurchase THEN DATEDIFF(DAY,dtPurchase,DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod)))) + 1
							WHEN TENANT.SFIELDS9 IN ('Inherited', 'Potential CFK') AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) < dtPurchase AND TENANT.DTMOVEIN > dtPurchase THEN DATEDIFF(DAY,DTMOVEIN,DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod)))) + 1
							WHEN TENANT.SFIELDS9 IN ('Inherited', 'Potential CFK') AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) >= dtPurchase AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) >= TENANT.DTMOVEIN THEN DATEDIFF(DAY,DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))),DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod))))
							WHEN TENANT.SFIELDS9 IN ('Inherited', 'Potential CFK') AND COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NULL AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) >= dtPurchase AND DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) < TENANT.DTMOVEIN THEN DATEDIFF(DAY,DTMOVEIN,DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),DAY(LAST_DAY(CalculationPeriod)))) + 1
							ELSE 0.00 END AS "Days Occupied"
			FROM RAW_YARDI.TENANT 
			LEFT OUTER JOIN RAW_YARDI.SFHHome on TENANT.HPROPERTY = SFHHome.hProperty
			JOIN  -- This is for when there are two tenants occupying the property in the same month
				(SELECT HPROPERTY, MAX(DTMOVEIN) AS LASTDTMOVEIN
					FROM RAW_YARDI.TENANT 
					WHERE TENANT.ISTATUS IN (0,1,3,4) 
						AND (COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) > DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) OR COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NULL)
						AND TENANT.DTMOVEIN <= CalculationPeriod
						AND TENANT.SLASTNAME <> 'Test'
					GROUP BY HPROPERTY) latesttenant ON TENANT.DTMOVEIN = latesttenant.LASTDTMOVEIN AND TENANT.HPROPERTY = latesttenant.HPROPERTY
			WHERE TENANT.ISTATUS IN (0,1,3,4) 
				AND (COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) > DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) OR COALESCE(TENANT.dtResponsibility,TENANT.DTMOVEOUT) IS NULL)
				AND TENANT.DTMOVEIN <= CalculationPeriod
				AND SFHHOME.dtpurchase IS NOT NULL 
				AND SFHHOME.dtpurchase <= CalculationPeriod
				AND TENANT.SLASTNAME <> 'Test') a
			GROUP BY HPROPERTY) b on b.HPROPERTY = PROPERTY.HMY 
LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Security Deposit", HPROP
			FROM RAW_YARDI.GLDETAIL 
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
				  WHERE (IBOOK = 1) AND 
				  KL_ACCOUNT_MAP.Financials_Subcategory = 'Security Deposit' AND 
				  DTPOST <= CalculationPeriod 	
			GROUP BY HPROP) sd ON PROPERTY.HMY = sd.HPROP
LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Pet Deposit", HPROP
			FROM RAW_YARDI.GLDETAIL 
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
				  WHERE (IBOOK = 1) AND 
				  KL_ACCOUNT_MAP.Financials_Subcategory = 'Pet Deposit' AND 
				  DTPOST <= CalculationPeriod 	
			GROUP BY HPROP) pd ON PROPERTY.HMY = pd.HPROP
LEFT OUTER JOIN 
		(SELECT  -SUM(DAMOUNT) AS "Last Months Rent", HPROP
			FROM RAW_YARDI.GLDETAIL 
				LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLDETAIL.HACCT = KL_ACCOUNT_MAP.hAcct
				  WHERE (IBOOK = 1) AND 
				  KL_ACCOUNT_MAP.Financials_Subcategory = 'Last Months Rent' AND 
				  DTPOST <= CalculationPeriod 	
			GROUP BY HPROP) lmr ON PROPERTY.HMY = lmr.HPROP


LEFT OUTER JOIN -- Added 8.5.2021 to include lease terms for MTM leases 
		(SELECT 
			*
			FROM RAW_YARDI.Lease_History
			WHERE HMY IN (SELECT MAX(HMY) 
						FROM RAW_YARDI.Lease_History
						WHERE Lease_History.sStatus in ('Past', 'Current')  
						AND dtLeaseFrom <= CalculationPeriod
						GROUP BY hTent)) MostRecentLease ON MostRecentLease.hTent = Tenant

/* 1.29.2024 - Added for break out of Rent and Amenity Fee*/

LEFT OUTER JOIN 
		(SELECT HPERSON, SUM(STOTALAMOUNT) AS Rent_Only
			FROM RAW_YARDI.TRANS 
			LEFT OUTER JOIN RAW_YARDI.KL_Charge_Map ON KL_Charge_Map.hCharge = TRANS.HRETENTIONACCT
			WHERE ITYPE = 7 AND 
			KL_Charge_Map.Rent = 1 AND 
			KL_Charge_Map.hCharge <> 47 AND 
			UPOSTDATE  >= DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) AND 
			UPOSTDATE  >= DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),1) AND 
			UPOSTDATE <= CalculationPeriod 
			GROUP BY HPERSON) AS LeaseMonthRentOnlyCharges ON LeaseMonthRentOnlyCharges.HPERSON = Tenant 
LEFT OUTER JOIN 
		(SELECT HPERSON, SUM(STOTALAMOUNT) AS Amenity_Fee
			FROM RAW_YARDI.TRANS 
			LEFT OUTER JOIN RAW_YARDI.KL_Charge_Map ON KL_Charge_Map.hCharge = TRANS.HRETENTIONACCT
			WHERE ITYPE = 7 AND 
			KL_Charge_Map.hCharge = 47 AND 
			UPOSTDATE  >= DATEFROMPARTS(Year(DATEADD(MONTH,-1,CalculationPeriod)),MONTH(DATEADD(MONTH,-1,CalculationPeriod)),DAY(LAST_DAY(DATEADD(MONTH,-1,CalculationPeriod)))) AND 
			UPOSTDATE  >= DATEFROMPARTS(Year(CalculationPeriod),MONTH(CalculationPeriod),1) AND 
			UPOSTDATE <= CalculationPeriod 
			GROUP BY HPERSON) AS LeaseMonthAmenityOnlyCharges ON LeaseMonthAmenityOnlyCharges.HPERSON = Tenant 


LEFT OUTER JOIN 
	(SELECT
			 hTenant
			,hproperty
			,SUM(Receipt_Amount) AS Deposit_Installments
		FROM RAW_YARDI.KL_TRANSACTIONS_RECEIPTS 
		WHERE Charge_Code = 'sdinstal'
		and Transaction_Type = 'Receipt'
		AND Charge_Post_Month <= CalculationPeriod
		GROUP BY hTenant,hproperty) Installments ON Installments.hproperty = PROPERTY.HMY 
												AND Installments.hTenant = Tenant.HMYPERSON			

      
LEFT OUTER JOIN
    (SELECT MAX(LAST_ALTERED) AS LAST_ALTERED
              FROM INFORMATION_SCHEMA."TABLES"
              WHERE TABLE_CATALOG = CURRENT_DATABASE()
              AND TABLE_SCHEMA = CURRENT_SCHEMA()) DataRefresh ON 1=1

WHERE LEFT(PROPERTY.SCODE,1) = 'h'
AND SFHHome.dtPurchase <= CalculationPeriod
AND IFNULL(PROPBUT_UNDERWRITING.dtSold,'12/31/2999') > CalculationPeriod
AND UNIT.EXCLUDE = 0

$$;


/*ROLLBACK*/
DROP FUNCTION IF EXISTS UTILITY.FN_KL_RENT_ROLL_FOR_DATE (CalculationPeriod date)
;