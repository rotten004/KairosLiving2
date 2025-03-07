/*CHANGE*/

CREATE OR REPLACE FUNCTION UTILITY.FN_KL_GLDUMP_WO_DETAILS ("StartDate" DATE, "EndDate" DATE)
RETURNS TABLE ("Account_Number" VARCHAR(16),"Account_Description" VARCHAR(16777216) ,"Financials_Category" VARCHAR(16777216) ,"Property" VARCHAR(16777216) ,"Property_Name" VARCHAR(16777216) ,"Date" DATE ,"Period" DATE ,"Person" VARCHAR(16777216) ,"Person_ID" VARCHAR(16777216) ,"Control" VARCHAR(16777216) ,"Reference" VARCHAR(16777216) ,"Debit" NUMBER(38,6) ,"Credit" NUMBER(38,6) ,"Amount" NUMBER(38,6) ,"Remarks" VARCHAR(16777216) ,"Notes" VARCHAR(16777216) ,"Book" VARCHAR(16777216) ,"Cost_Center" VARCHAR(16777216) ,"Cost_Center_Description" VARCHAR(16777216) ,"DNU_Intercompany_Segment" VARCHAR(16777216) ,"Intercompany_Segment" VARCHAR(16777216) ,"Dev_Deal" VARCHAR(16777216) ,"Dev_Deal_Description" VARCHAR(16777216),"State_Code" VARCHAR(16777216) ,"Created_Date" TIMESTAMP_NTZ(9) ,"Created_By" VARCHAR(16777216) ,"Modified_Date" TIMESTAMP_NTZ(9) ,"Modified_By" VARCHAR(16777216) ,"WO" NUMBER(21,0) ,"WO_Category" VARCHAR(16777216) ,"WO_Subcategory" VARCHAR(16777216) ,"WO_Expense_Type" VARCHAR(16777216) ,"Invoice_Control" NUMBER(18,0) ,"Invoice_From_Date" DATE,"Invoice_To_Date" DATE ,"WO_Occupant_ID" VARCHAR(16777216) ,"WO_Call_Date" TIMESTAMP_NTZ(9) , "WO_KL_Assigned_Date" TIMESTAMP_NTZ(9), "WO_Schedule_Date" TIMESTAMP_NTZ(9), "WO_In_Progress_Date" TIMESTAMP_NTZ(9) ,"WO_Work_Completed_Date" TIMESTAMP_NTZ(9) ,"MS_at_WO_Call_Date" VARCHAR(16777216) ,"MS_at_WO_Call_Date_Start" DATE ,"MS_Prior_to_MS_at_WO_Call_Date" VARCHAR(16777216) ,"MS_Prior_to_MS_at_WO_Call_Date_Start" DATE ,"MS_After_MS_at_WO_Call_Date" VARCHAR(16777216) ,"MS_After_MS_at_WO_Call_Date_Start" DATE, "MS_at_Assigned_Date" VARCHAR(16777216), "MS_at_In_Progress_Date" VARCHAR(16777216), "Financials_Subcategory" VARCHAR(16777216),"Budget_Category" VARCHAR(16777216),"Budget_Subcategory" VARCHAR(16777216),"Fund" VARCHAR(16777216),"Legal_Entity" VARCHAR(16777216))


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
TO_DATE(GLDETAIL.DTDATE) AS "Date",
TO_DATE(GLDETAIL.DTPost) AS "Period",
CASE WHEN PER.personname is not null THEN per.personname
	ELSE TRANS.SNOTES END AS "Person",
RTRIM(per.personcode) AS "Person_ID",
GLDETAIL.strannum AS "Control",
REPLACE(GLDETAIL.sref,',','_') AS "Reference",
CASE WHEN GLDETAIL.DAMOUNT >= 0 THEN GLDETAIL.DAMOUNT ELSE 0 END AS "Debit",
CASE WHEN GLDETAIL.DAMOUNT <= 0 THEN -1 * GLDETAIL.DAMOUNT ELSE 0 END AS "Credit",
GLDETAIL.DAMOUNT AS "Amount",
GLDETAIL.SNOTES AS "Remarks",
TRANS.SNOTES AS "Notes",
--REPLACE(REPLACE(REPLACE(REPLACE(GLDETAIL.snotes,',',''),'''',''),'-',''),'\','') AS Remarks,
--REPLACE(REPLACE(REPLACE(REPLACE(TRANS.snotes,',',''),'''',''),'-',''),'\','') AS Notes,
BOOKS.BookName AS "Book",
RTRIM(GLDETAIL.SSEGMENT4) AS "Cost_Center",
KL_Cost_Centers.Description  AS "Cost_Center_Description",
RTRIM(GLDETAIL.SSEGMENT1) AS "DNU_Intercompany_Segment",
RTRIM(GLDETAIL.SSEGMENT3) AS "Intercompany_Segment",
RTRIM(GLDETAIL.SSEGMENT5) AS "Dev_Deal",
KL_DEV_DEALS.Description AS "Dev_Deal_Description",
RTRIM(GLDETAIL.SSEGMENT9) AS "State_Code",
TO_TIMESTAMP(TRANS.SDATECREATED) AS "Created_Date",
created.SCODE AS "Created_By",
TO_TIMESTAMP(TRANS.SDATEMODIFIED) AS "Modified_Date",
modified.SCODE AS "Modified_By",

/*Add WO Details*/

MM2WO.HMY AS "WO",
MM2WO.SCATEGORY AS "WO_Category",
MM2WO.SSUBCAT AS "WO_Subcategory",
MM2WO.sExpenseType AS "WO_Expense_Type",
GLInvRegTRANS.HMY AS "Invoice_Control",
TO_DATE(GLInvRegTRANS.dtFrom) AS "Invoice_From_Date",
TO_DATE(GLInvRegTRANS.dtTo) AS "Invoice_To_Date",
TENANT.SCODE AS "WO_Occupant_ID",
TO_TIMESTAMP(MM2WO.DtCall) AS "WO_Call_Date", 
TO_TIMESTAMP(WOHISTORY.WO_KL_Assigned_Date) AS "WO_KL_Assigned_Date", 
TO_TIMESTAMP(MM2WO.DTSCHED) AS "WO_Schedule_Date",
TO_TIMESTAMP(WOHISTORY.WO_In_Progress_Date) AS "WO_In_Progress_Date", 
CASE WHEN MM2WO.SSTATUS IN ('Work Completed','Closed') THEN TO_TIMESTAMP(MM2WO.DTWCOMPL) END AS "WO_Work_Completed_Date",

/*Add Master Status Details*/

MSCallDate.Master_Status AS "MS_at_WO_Call_Date",
TO_DATE(MSCallDate.Start_Date) AS "MS_at_WO_Call_Date_Start",
MSPriortoCallDate.Master_Status AS "MS_Prior_to_MS_at_WO_Call_Date",
TO_DATE(MSPriortoCallDate.Start_Date) AS "MS_Prior_to_MS_at_WO_Call_Date_Start",
MSAfterCallDate.Master_Status AS "MS_After_MS_at_WO_Call_Date",
TO_DATE(MSAfterCallDate.Start_Date) AS "MS_After_MS_at_WO_Call_Date_Start",

AssignedMS.Master_Status AS "MS_at_Assigned_Date",
InProgressMS.Master_Status AS "MS_at_In_Progress_Date",

/*Add additional mapping fields*/

KL_ACCOUNT_MAP.Financials_Subcategory AS "Financials_Subcategory",
KL_ACCOUNT_MAP.Budget_Category AS "Budget_Category",
KL_ACCOUNT_MAP.Budget_Subcategory AS "Budget_Subcategory",

/*Add Fund and Entity*/
KL_PROPERTY.Fund,
KL_PROPERTY.Legal_Entity


FROM RAW_YARDI.GLDETAIL
LEFT OUTER JOIN RAW_YARDI.TRANS ON GLDETAIL.HTRAN = TRANS.hmy
LEFT OUTER JOIN RAW_YARDI.PROPERTY ON GLDETAIL.hprop = PROPERTY.hmy
LEFT OUTER JOIN (SELECT PERSON.hmy,
			        CASE WHEN vendor.UCODE IS NOT null THEN vendor.ulAStname
				        WHEN tenant.SCODE IS NOT null THEN tenant.SLASTNAME
				    ELSE '' END AS personname,
			        CASE WHEN vendor.UCODE IS NOT null THEN rtrim(vendor.ucode)
				        WHEN tenant.SCODE IS NOT null THEN tenant.SCODE 
				        ELSE '' END AS personcode
				    FROM RAW_YARDI.PERSON
			    LEFT OUTER JOIN RAW_YARDI.VENDOR ON VENDOR.hmyperson = PERSON.HMY
			    LEFT OUTER JOIN RAW_YARDI.TENANT ON TENANT.hmyperson = PERSON.HMY) per ON GLDETAIL.hperson = per.hmy
LEFT OUTER JOIN RAW_YARDI.ACCT ON GLDETAIL.hACCT = ACCT.hmy
LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.HACCT = ACCT.HMY
LEFT OUTER JOIN RAW_YARDI.BOOKS ON BOOKS.BOOK = GLDETAIL.IBOOK
LEFT OUTER JOIN RAW_YARDI.KL_COST_CENTERS ON KL_COST_CENTERS.Cost_Center = RTRIM(GLDETAIL.ssegment4)
LEFT OUTER JOIN RAW_YARDI.KL_DEV_DEALS ON KL_DEV_DEALS.Dev_Deal = RTRIM(GLDETAIL.ssegment5)
LEFT OUTER JOIN RAW_YARDI.PMUSER created ON created.HMY = TRANS.HUSERCREATEDBY
LEFT OUTER JOIN RAW_YARDI.PMUSER modified ON modified.HMY = TRANS.HUSERMODIFIEDBY
LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY ON KL_PROPERTY.HPROPERTY = PROPERTY.HMY  
/* Join WO Details */

LEFT OUTER JOIN RAW_YARDI.GLInvRegTRANS ON GLDETAIL.HTRAN = GLInvRegTRANS.hPayable
LEFT OUTER JOIN (SELECT 
                         GLInvRegDetail.HPROP
                        ,GLInvRegDetail.HINVORREC
                        ,MAX(hWODet) AS hWODet 
                    FROM RAW_YARDI.GLInvRegDetail 
                    LEFT OUTER JOIN RAW_YARDI.GLInvRegTRANS ON  GLInvRegDetail.HINVORREC = GLInvRegTRANS.HMY
                    GROUP BY GLInvRegDetail.HPROP, GLInvRegDetail.HINVORREC
                    ORDER BY hWODet DESC) GLInvRegDetail ON GLInvRegDetail.HPROP = GLDETAIL.HPROP
                                                                AND GLInvRegDetail.HINVORREC = GLInvRegTRANS.HMY                                                               
LEFT OUTER JOIN RAW_YARDI.MM2WODET ON MM2WODET.HMY = GLInvRegDetail.hWODet                                                                                       
LEFT OUTER JOIN RAW_YARDI.MM2WO ON MM2WO.HMY = MM2WODET.HWO
LEFT OUTER JOIN RAW_YARDI.TENANT ON TENANT.HMYPERSON = MM2WO.HOCCUPANT

LEFT OUTER JOIN 
	(SELECT 
		hWO
		,MIN(CASE WHEN SSTATUS = 'KL Only - Assigned' THEN dtUserModified END) AS WO_KL_Assigned_Date
		,MIN(CASE WHEN SSTATUS = 'In Progress' THEN dtUserModified END) AS WO_In_Progress_Date
		FROM RAW_YARDI.WOHistory
		GROUP BY hWO) WOHISTORY ON WOHISTORY.hWO = MM2WO.HMY


/* Join Master Status Details */

LEFT OUTER JOIN (SELECT 
                         KL_MASTER_STATUS_HISTORY.HPROPERTY
                        ,MM2WO.HMY AS hWO
                        ,MAX(HMASTERSTATUS) AS hMasterStatus
                    FROM RAW_YARDI.KL_MASTER_STATUS_HISTORY
                    LEFT OUTER JOIN RAW_YARDI.MM2WO ON MM2WO.HPROPERTY = KL_MASTER_STATUS_HISTORY.HPROPERTY
                    WHERE Start_Date <= MM2WO.DTCALL
                        AND (End_Date IS NULL OR End_Date > MM2WO.DTCALL)
                    GROUP BY KL_MASTER_STATUS_HISTORY.HPROPERTY,MM2WO.HMY) MasterStatusAtCallDate ON MasterStatusAtCallDate.hWO = MM2WO.HMY 

LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY ON KL_MASTER_STATUS_HISTORY.hmasterstatus =  MasterStatusAtCallDate.hMasterStatus
LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY MSCallDate ON MSCallDate.hMASterStatus = MASterStatusAtCallDate.hMASterStatus
LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY MSPriortoCallDate ON MSPriortoCallDate.hPROPERTY = MSCallDate.hPROPERTY AND MSPriortoCallDate.Rank_ASC = (MSCallDate.Rank_ASC - 1)
LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY MSAfterCallDate ON MSAfterCallDate.hPROPERTY = MSCallDate.hPROPERTY AND MSAfterCallDate.Rank_ASC = (MSCallDate.Rank_ASC + 1)
 
LEFT OUTER JOIN 
              (SELECT 
                         KL_MASTER_STATUS_HISTORY.HPROPERTY
                        ,InProgress.hWO 
                        ,MAX(HMASTERSTATUS) AS hMasterStatus
                    FROM RAW_YARDI.KL_MASTER_STATUS_HISTORY
                    LEFT OUTER JOIN 
	                    (SELECT 
		                    hWO
                            ,HPROPERTY
		                    ,MIN(CASE WHEN WOHistory.SSTATUS = 'In Progress' THEN WOHistory.dtUserModified END) AS WO_In_Progress_Date
		                    FROM RAW_YARDI.WOHistory
		                    LEFT OUTER JOIN RAW_YARDI.MM2WO ON MM2WO.hmy = WOHistory.hWO
                            GROUP BY hWO,HPROPERTY) InProgress ON InProgress.HPROPERTY = KL_MASTER_STATUS_HISTORY.HPROPERTY 
                                                            AND Start_Date <= InProgress.WO_In_Progress_Date
                                                            AND (End_Date IS NULL OR End_Date > InProgress.WO_In_Progress_Date)
                    WHERE InProgress.hWO IS NOT NULL 
                    GROUP BY KL_MASTER_STATUS_HISTORY.HPROPERTY,InProgress.hWO) MasterStatusAtInProgressDate ON MasterStatusAtInProgressDate.hWO = MM2WO.HMY 
LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY InProgressMS ON InProgressMS.hmasterstatus =  MasterStatusAtInProgressDate.hMasterStatus

LEFT OUTER JOIN 
              (SELECT 
                         KL_MASTER_STATUS_HISTORY.HPROPERTY
                        ,Assigned.hWO 
                        ,MAX(HMASTERSTATUS) AS hMasterStatus
                    FROM RAW_YARDI.KL_MASTER_STATUS_HISTORY
                    LEFT OUTER JOIN 
	                    (SELECT 
		                    hWO
                            ,HPROPERTY
		                    ,MIN(CASE WHEN WOHistory.SSTATUS = 'KL Only - Assigned' THEN WOHistory.dtUserModified END) AS WO_KL_Assigned_Date
		                    FROM RAW_YARDI.WOHistory
		                    LEFT OUTER JOIN RAW_YARDI.MM2WO ON MM2WO.hmy = WOHistory.hWO
                            GROUP BY hWO,HPROPERTY) Assigned ON Assigned.HPROPERTY = KL_MASTER_STATUS_HISTORY.HPROPERTY 
                                                            AND Start_Date <= Assigned.WO_KL_Assigned_Date
                                                            AND (End_Date IS NULL OR End_Date > Assigned.WO_KL_Assigned_Date)
                    WHERE Assigned.hWO IS NOT NULL                                                             
                    GROUP BY KL_MASTER_STATUS_HISTORY.HPROPERTY,Assigned.hWO) MasterStatusAtAssignedDate ON MasterStatusAtAssignedDate.hWO = MM2WO.HMY 
LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY AssignedMS ON AssignedMS.hmasterstatus =  MasterStatusAtAssignedDate.hMasterStatus


WHERE GLDETAIL.IBOOK NOT IN (0)
AND GLDETAIL.DTPost >= StartDate
AND GLDETAIL.DTPost < EndDate


    $$

    ;




/*ROLLBACK*/
DROP FUNCTION IF EXISTS UTILITY.FN_KL_GLDUMP_WO_DETAILS (StartDate date, EndDate date);