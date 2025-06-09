/*CHANGE*/



CREATE OR REPLACE FUNCTION UTILITY.FN_KL_FUNDING_INVOICES(InvoiceStartDate DATE, InvoiceEndDate DATE)
RETURNS TABLE(

"Yardi ID" VARCHAR(8),
"Address" VARCHAR(16777216),
"Account" VARCHAR(16),
"Account Description" VARCHAR(16777216),
"Impact" VARCHAR(16777216),
"Notes" VARCHAR(16777216),
"Description" VARCHAR(16777216),
"Payee ID" VARCHAR(8),
"Payee" VARCHAR(16777216),
"Payable Ctrl #" NUMBER(38,6),
"Invoice Post Period" TIMESTAMP_TZ(9),
"Invoice Number" VARCHAR(16777216),
"Invoice Date" TIMESTAMP_TZ(9),
"Amount" NUMBER(38,6),
"Total Invoice Amount" NUMBER(38,6),
"Batch" NUMBER(19,0),
"Reversed" VARCHAR(16777216),
"Reversal" VARCHAR(16777216),
"Reversal Ctrl ID" NUMBER(19,0),
"Invoice Created By" VARCHAR(16777216),
"Date Recorded" TIMESTAMP_TZ(9),
"Invoice Status" VARCHAR(16777216),
"Due Date" TIMESTAMP_TZ(9),
"Workflow" VARCHAR(16777216),
"Workflow Step" VARCHAR(16777216),
"Days in Current Step" VARCHAR(16777216),
"Approver" VARCHAR(16777216),
"IR Ctrl #" NUMBER(38,6),
"Check Post Period" TIMESTAMP_TZ(9),
"Check Number" VARCHAR(16777216),
"Check Date" TIMESTAMP_TZ(9),
"Clear Date" TIMESTAMP_TZ(9),
"Total Check Amount" NUMBER(38,6),
"Voided Check" VARCHAR(16777216),
"Payment Method" VARCHAR(16777216),
"Cash Account" VARCHAR(16777216),
"WO" NUMBER(38,6),
"WO_Category" VARCHAR(16777216),
"WO_Subcategory" VARCHAR(16777216),
"WO_Expense_Type" VARCHAR(16777216),
"Invoice_Control" NUMBER(18,0),
"Invoice_From_Date" TIMESTAMP_NTZ(9),
"Invoice_To_Date" TIMESTAMP_NTZ(9),
"WO_Occupant_ID" VARCHAR(8),
"WO_Call_Date" TIMESTAMP_NTZ(9),
"WO_KL_Assigned_Date" TIMESTAMP_NTZ(9),
"WO_Schedule_Date" TIMESTAMP_NTZ(9),
"WO_In_Progress_Date" TIMESTAMP_NTZ(9),
"WO_Work_Completed_Date" TIMESTAMP_NTZ(9),
"MS_at_WO_Call_Date" VARCHAR(16777216),
"MS_at_WO_Call_Date_Start" TIMESTAMP_NTZ(9),
"MS_Prior_to_MS_at_WO_Call_Date" VARCHAR(16777216),
"MS_Prior_to_MS_at_WO_Call_Date_Start" TIMESTAMP_NTZ(9),
"MS_After_MS_at_WO_Call_Date" VARCHAR(16777216),
"MS_After_MS_at_WO_Call_Date_Start" TIMESTAMP_NTZ(9),
"MS_at_KL_Assigned_Date" VARCHAR(16777216),
"MS_at_In_Progress_Date" VARCHAR(16777216),
"Invoice" VARCHAR(16777216),
"Fund" VARCHAR(16777216),

"Dev_Deal" VARCHAR(16777216),
"Financials_Category" VARCHAR(16777216),
"Budget_Category" VARCHAR(16777216)

)
LANGUAGE SQL
AS '   


(SELECT  
  PROPERTY.SCODE AS "Yardi ID" 
 ,PROPERTY.SADDR1 AS "Address" 

,RTRIM(ACCT.SCODE) AS "Account"
,ACCT.SDESC AS "Account Description"

 ,CASE WHEN UPPER(ACCT.SDESC) like ''%DEPOSIT%'' THEN ''Deposit''  
     WHEN ACCT.HTOTALINTO = 159 THEN ''Management Fee'' -- Should not come in, excluding below 
     WHEN ACCT.HMY IN(109,722,755) THEN ''Management Fee'' -- Should not come in, excluding below 
	 WHEN AcctTree.scode = ''ysi_is'' THEN ''Expense'' 
	 WHEN ACCT.HTOTALINTO = 736 AND ACCT.HMY NOT IN(723,608) THEN ''Qualified Rehab'' 
	 WHEN ACCT.HMY IN(723,608) THEN ''Nonqualified Rehab'' 
	 WHEN AcctTree.scode = ''ysi_bs'' THEN ''Capital Cost'' 
	 ELSE NULL END AS "Impact" 


,REPLACE(REPLACE(REPLACE(TRANS.SNOTES,'','',''''),''"'',''''),''-'','''') AS "Notes" -- Note, query does not accept a backslash, removed that from the replace
,REPLACE(REPLACE(REPLACE(DETAIL.SNOTES,'','',''''),'''''''',''''),''-'','''') AS "Description"  -- Note, query does not accept a backslash, removed that from the replace


,RTRIM(PERSON.UCODE) AS "Payee ID" -- Changed from Vendor 5.26.2022
,PERSON.ULASTNAME AS "Payee"  -- Changed from Vendor 5.26.2022


,CASE WHEN LEFT(TRANS.HMY, 1) = 3 THEN TRANS.HMY - 300000000 
	ELSE TRANS.HMY - 400000000  END AS "Payable Ctrl #"


,TRANS.UPOSTDATE AS "Invoice Post Period"
,REPLACE(TRANS.UREF,'','',''_'') as "Invoice Number" 

,TRANS.SDATEOCCURRED AS "Invoice Date" 
,DETAIL.SAMOUNT AS "Amount" 
,TRANS.STOTALAMOUNT AS "Total Invoice Amount"


,CASE WHEN TRANS.HPARENT2  = 0 THEN NULL ELSE TRANS.HPARENT2 - 1100000000 END AS "Batch"
,CASE WHEN TRANS.VOIDED = -1 THEN ''X'' 
	  ELSE NULL END AS "Reversed"
,CASE WHEN TRANS.VOIDER = -1 THEN ''X'' 
	  ELSE NULL END AS "Reversal"

,CASE WHEN TRANS.VOIDER = -1 THEN TRANS.HPARENT1 - 300000000
	  WHEN TRANS.VOIDED = -1 THEN TRANS.HPARENT1 - 300000000
	  ELSE NULL END AS "Reversal Ctrl ID"

	  	   	   
,RTRIM(PMUSER.SCODE) AS "Invoice Created By"
,TRANS.SDATECREATED AS "Date Recorded" 
,CASE WHEN TRANS.VOIDED = -1 THEN ''Reversed''
	  WHEN TRANS.VOIDER = -1 THEN ''Reversal'' /*05.09.2025 - Added to bucket this as per the above*/
	  WHEN TRANS.BOPEN = -1 AND TRANS.ITYPE = 3 THEN ''Unpaid'' 
	  WHEN TRANS.BOPEN = 0 AND TRANS.ITYPE = 3 THEN ''Paid'' 
	  END AS "Invoice Status"

,TRANS.SOTHERDATE1 AS "Due Date"

,wf_tran_header.sName AS "Workflow"
,wf_tran_step_current.sName AS "Workflow Step"

,CASE WHEN wf_tran_header.istatus = 1 THEN ''Completed'' ELSE TO_VARCHAR(DATEDIFF(DAY, wf_tran_step_current.dtstart, GETDATE())  ) END AS "Days in Current Step"


,TRANS.SUSERDEFINED1 AS "Approver"

,PAYMENT.HMY - 200000000 AS "IR Ctrl #"

,PAYMENT.Upostdate AS "Check Post Period"
,TRIM(PAYMENT.UREF) AS "Check Number"
,PAYMENT.SDATEOCCURRED AS "Check Date"
,PAYMENT.SOTHERDATE1 AS "Clear Date"
,PAYMENT.STOTALAMOUNT AS "Total Check Amount"
,CASE WHEN PAYMENT.VOID <> 0 THEN ''X'' ELSE NULL END AS "Voided Check"
,CASE WHEN PAYMENT.BACH IS NULL THEN NULL WHEN PAYMENT.BACH = -1 THEN ''ACH'' ELSE ''Check'' END AS "Payment Method"

,RTRIM(CashAccount.SCODE) AS "Cash Account",

/*Added 10.27.2022*/
	MM2WO.HMY AS "WO",
	MM2WO.SCATEGORY AS "WO_Category",
	MM2WO.SSUBCAT AS "WO_Subcategory",
	MM2WO.sExpenseType AS "WO_Expense_Type",
	GLInvRegTrans.HMY AS "Invoice_Control",
	GLInvRegTrans.dtFrom AS "Invoice_From_Date",
	GLInvRegTrans.dtTo AS "Invoice_To_Date",
	TENANT.SCODE AS "WO_Occupant_ID",
	MM2WO.DtCall AS "WO_Call_Date", 
	WOHISTORY.WO_KL_Assigned_Date,
	MM2WO.DTSCHED AS "WO_Schedule_Date",
	WOHISTORY.WO_In_Progress_Date,
	CASE WHEN MM2WO.SSTATUS IN (''Work Completed'',''Closed'') THEN MM2WO.DTWCOMPL END AS "WO_Work_Completed_Date",
	MSCallDate.Master_Status AS "MS_at_WO_Call_Date",
	MSCallDate.Start_Date AS "MS_at_WO_Call_Date_Start",
	MSPriortoCallDate.Master_Status AS "MS_Prior_to_MS_at_WO_Call_Date",
	MSPriortoCallDate.Start_Date AS "MS_Prior_to_MS_at_WO_Call_Date_Start",
	MSAfterCallDate.Master_Status AS "MS_After_MS_at_WO_Call_Date",
	MSAfterCallDate.Start_Date AS "MS_After_MS_at_WO_Call_Date_Start",
	MSAssignedDate.Master_Status AS "MS_at_KL_Assigned_Date",
	MSInProgressDate.Master_Status AS "MS_at_In_Progress_Date"

,CONCAT(''https://www.yardipca.com/75881kairospc/pages/GlPayable.aspx?Id='',CAST(TRANS.HMY AS VARCHAR(10))) AS "Invoice"

,RTRIM(KL_PROPERTY.Fund) AS "Fund"
,RTRIM(Detail.ssegment5) AS "Dev_Deal"
,KL_ACCOUNT_MAP.FINANCIALS_CATEGORY AS "Financials_Category"
,KL_ACCOUNT_MAP.BUDGET_CATEGORY AS "Budget_Category"



FROM RAW_YARDI.DETAIL  
LEFT OUTER JOIN RAW_YARDI.GLInvRegTrans ON GLInvRegTrans.hPayable = DETAIL.HINVORREC 
LEFT OUTER JOIN RAW_YARDI.wf_tran_header ON wf_tran_header.hRecord = GLInvRegTrans.HMY AND wf_tran_header.itype = 20003 AND wf_tran_header.iStatus <> 2
LEFT OUTER JOIN RAW_YARDI.wf_tran_step_current ON wf_tran_step_current.hTranHeader = wf_tran_header.hMy --and wf_tran_step.bCurrent = -1 
LEFT OUTER JOIN RAW_YARDI.TRANS ON TRANS.HMY = DETAIL.HINVORREC 
LEFT OUTER JOIN RAW_YARDI.PMUSER ON TRANS.HUSERCREATEDBY = PMUSER.HMY 
LEFT OUTER JOIN RAW_YARDI.PERSON ON TRANS.HPERSON = PERSON.HMY
LEFT OUTER JOIN RAW_YARDI.PROPERTY ON DETAIL.HPROP = PROPERTY.HMY  
LEFT OUTER JOIN RAW_YARDI.ACCT ON DETAIL.HACCT = ACCT.HMY 
LEFT OUTER JOIN RAW_YARDI.AcctTreeDetail ON TRIM(ACCT.SCODE) = TRIM(AcctTreeDetail.sCode)
LEFT OUTER JOIN RAW_YARDI.AcctTree ON AcctTreeDetail.hTree = AcctTree.hMy 
LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.HACCT = ACCT.HMY

/*Join WO Details*/

LEFT OUTER JOIN (SELECT 
                         GLInvRegDetail.HPROP
                        ,GLInvRegDetail.HINVORREC
                        ,MAX(hWODet) AS hWODet 
                    FROM RAW_YARDI.GLInvRegDetail 
                    LEFT OUTER JOIN RAW_YARDI.GLInvRegTRANS ON  GLInvRegDetail.HINVORREC = GLInvRegTRANS.HMY
                    GROUP BY GLInvRegDetail.HPROP, GLInvRegDetail.HINVORREC
                    ORDER BY hWODet DESC) GLInvRegDetail ON GLInvRegDetail.HPROP = DETAIL.HPROP
                                                                AND GLInvRegDetail.HINVORREC = GLInvRegTRANS.HMY                                                               
LEFT OUTER JOIN RAW_YARDI.MM2WODET ON MM2WODET.HMY = GLInvRegDetail.hWODet                                                                                       
LEFT OUTER JOIN RAW_YARDI.MM2WO ON MM2WO.HMY = MM2WODET.HWO
LEFT OUTER JOIN RAW_YARDI.TENANT ON TENANT.HMYPERSON = MM2WO.HOCCUPANT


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

LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY MSCallDate ON MSCallDate.hMasterStatus = MasterStatusAtCallDate.hMasterStatus
LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY MSPriortoCallDate ON MSPriortoCallDate.hProperty = MSCallDate.hProperty AND MSPriortoCallDate.Rank_Asc = (MSCallDate.Rank_Asc - 1)
LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY MSAfterCallDate ON MSAfterCallDate.hProperty = MSCallDate.hProperty AND MSAfterCallDate.Rank_Asc = (MSCallDate.Rank_Asc + 1)

LEFT OUTER JOIN 
	(SELECT 
		HMY
		,SCODE
		,SDESC 
		FROM RAW_YARDI.ACCT) CashAccount ON CashAccount.HMY = TRANS.HOFFSETACCT
LEFT OUTER JOIN 
	(SELECT 
		*
		FROM RAW_YARDI.TRANS
		WHERE ITYPE = 2) Payment on Payment.HMY = DETAIL.HCHKORCHG	

/*Added 03.07.2023*/
LEFT OUTER JOIN 
	(SELECT 
		hWO
		,MIN(CASE WHEN SSTATUS = ''KL Only - Assigned'' THEN dtUserModified END) AS WO_KL_ASSIGNED_DATE
		,MIN(CASE WHEN SSTATUS = ''In Progress'' THEN dtUserModified END) AS WO_In_Progress_Date
		FROM RAW_YARDI.WOHistory
		GROUP BY hWO) WOHISTORY ON WOHISTORY.hWO = MM2WO.HMY


LEFT OUTER JOIN (SELECT 
                         KL_MASTER_STATUS_HISTORY.HPROPERTY
                        ,MM2WO.HMY AS hWO
                        ,MAX(HMASTERSTATUS) AS hMasterStatus
                    FROM RAW_YARDI.KL_MASTER_STATUS_HISTORY
                    LEFT OUTER JOIN RAW_YARDI.MM2WO ON MM2WO.HPROPERTY = KL_MASTER_STATUS_HISTORY.HPROPERTY
                    LEFT OUTER JOIN 
                        (SELECT 
		                        hWO
		                        ,MIN(CASE WHEN SSTATUS = ''KL Only - Assigned'' THEN dtUserModified END) AS WO_KL_ASSIGNED_DATE
		                        ,MIN(CASE WHEN SSTATUS = ''In Progress'' THEN dtUserModified END) AS WO_In_Progress_Date
		                        FROM RAW_YARDI.WOHistory
		                    GROUP BY hWO) WOHISTORY ON WOHISTORY.hWO = MM2WO.HMY
                    WHERE Start_Date <= WOHISTORY.WO_KL_ASSIGNED_DATE
                        AND (End_Date IS NULL OR End_Date > WOHISTORY.WO_KL_ASSIGNED_DATE)
                    GROUP BY KL_MASTER_STATUS_HISTORY.HPROPERTY,MM2WO.HMY) MasterStatusAtAssignedDate ON MasterStatusAtAssignedDate.hWO = MM2WO.HMY 
LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY MSAssignedDate ON MSAssignedDate.hMasterStatus = MasterStatusAtAssignedDate.hMasterStatus

LEFT OUTER JOIN (SELECT 
                         KL_MASTER_STATUS_HISTORY.HPROPERTY
                        ,MM2WO.HMY AS hWO
                        ,MAX(HMASTERSTATUS) AS hMasterStatus
                    FROM RAW_YARDI.KL_MASTER_STATUS_HISTORY
                    LEFT OUTER JOIN RAW_YARDI.MM2WO ON MM2WO.HPROPERTY = KL_MASTER_STATUS_HISTORY.HPROPERTY
                    LEFT OUTER JOIN 
                        (SELECT 
		                        hWO
		                        ,MIN(CASE WHEN SSTATUS = ''KL Only - Assigned'' THEN dtUserModified END) AS WO_KL_ASSIGNED_DATE
		                        ,MIN(CASE WHEN SSTATUS = ''In Progress'' THEN dtUserModified END) AS WO_In_Progress_Date
		                        FROM RAW_YARDI.WOHistory
		                    GROUP BY hWO) WOHISTORY ON WOHISTORY.hWO = MM2WO.HMY                    
                    WHERE Start_Date <= WOHISTORY.WO_In_Progress_Date
                        AND (End_Date IS NULL OR End_Date > WOHISTORY.WO_In_Progress_Date)
                    GROUP BY KL_MASTER_STATUS_HISTORY.HPROPERTY,MM2WO.HMY) MasterStatusAtInProgressDate ON MasterStatusAtInProgressDate.hWO = MM2WO.HMY
LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY MSInProgressDate ON MSInProgressDate.hMasterStatus = MasterStatusAtInProgressDate.hMasterStatus
LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY ON KL_PROPERTY.HPROPERTY = PROPERTY.HMY

WHERE TRANS.ITYPE IN(3,4)  
AND TRANS.SDATECREATED >= InvoiceStartDate
AND TRANS.SDATECREATED <= InvoiceEndDate 
AND AcctTree.sCode IN(''ysi_is'',''ysi_bs'')  
--AND ACCT.HTOTALINTO NOT IN (159) -- Take out any KL fees (Property Management, Leasing, Renewal) 
--AND ACCT.HMY NOT IN(109,722,755) -- Take out any KL fees (Construction, Asset Management) 
--AND LEFT(PROPERTY.SCODE,1) <> ''f'' -- Take out Kairos Building
--AND LEFT(PROPERTY.SCODE,1) <> ''k'' -- Take out Kairos Entities 
--ORDER BY PROPERTY.SCODE ASC
)

UNION ALL 

(
SELECT  

	 PROPERTY.SCODE AS "Yardi ID"
	,PROPERTY.SADDR1 AS "Address"
	,RTRIM(KL_ACCOUNT_MAP.Account_ID) AS "Account"
	,KL_ACCOUNT_MAP.Account AS "Account Description"

	,CASE WHEN UPPER(ACCT.SDESC) like ''%DEPOSIT%'' THEN ''Deposit''  
			 WHEN ACCT.HTOTALINTO = 159 THEN ''Management Fee'' -- Should not come in, excluding below 
			 WHEN ACCT.HMY IN(109,722,755) THEN ''Management Fee'' -- Should not come in, excluding below 
			 WHEN AcctTree.scode = ''ysi_is'' THEN ''Expense'' 
			 WHEN ACCT.HTOTALINTO = 736 AND ACCT.HMY NOT IN(723,608) THEN ''Qualified Rehab'' 
			 WHEN ACCT.HMY IN(723,608) THEN ''Nonqualified Rehab'' 
			 WHEN AcctTree.scode = ''ysi_bs'' THEN ''Capital Cost'' 
			 ELSE NULL END AS "Impact" 	



	,REPLACE(REPLACE(REPLACE(GLInvRegTrans.SNOTES,'','',''''),'''''''',''''),''-'','''') AS "Notes"  -- Note, query does not accept a backslash, removed that from the replace
	,REPLACE(REPLACE(REPLACE(GLInvRegDetail.SNOTES,'','',''''),'''''''',''''),''-'','''') AS "Description"   -- Note, query does not accept a backslash, removed that from the replace
	
	,RTRIM(PERSON.UCODE) AS "Payee ID" -- Changed from Vendor 5.26.2022
	,PERSON.ULASTNAME AS "Payee"  -- Changed from Vendor 5.26.2022
	

	/*Swapping Payable Ctrl # and Ctrl # 02.20.2023*/
	--,GLInvRegDetail.HINVORREC AS "Payable Ctrl #"
	,NULL AS "Payable Ctrl #"

	,GLInvRegTrans.UPOSTDATE AS "Invoice Post Period"
	,REPLACE(GLInvRegTrans.UREF,'','',''_'') as "Invoice Number" 

	,GLInvRegTrans.SDATEOCCURRED AS "Invoice Date"
	,GLInvRegDetail.SAMOUNT AS "Amount"
	,GLInvRegTrans.STOTALAMOUNT AS "Total Invoice Amount"
	,GLInvRegTrans.HPARENT2 AS Batch 
	,CASE WHEN GLInvRegTrans.VOIDED = -1 THEN ''X'' 
	  ELSE NULL END AS "Reversed"
	,CASE WHEN GLInvRegTrans.VOIDER = -1 THEN ''X'' 
	  ELSE NULL END AS "Reversal"
	,CASE WHEN GLInvRegTrans.VOIDER = -1 THEN GLInvRegTrans.HPARENT1 - 300000000
	  WHEN GLInvRegTrans.VOIDED = -1 THEN GLInvRegTrans.HPARENT1 - 300000000
	  ELSE NULL END AS "Reversal Ctrl ID"

	,RTRIM(PMUSER.SCODE) AS "Invoice Created By"
	,GLInvRegTrans.SDATECREATED AS "Date Recorded"


	--,CASE WHEN GLInvRegTrans.VOIDED = -1 THEN ''Reversed''
	--  WHEN GLInvRegTrans.BOPEN = -1 THEN ''Unpaid'' 
	--  WHEN GLInvRegTrans.BOPEN = 0 THEN ''Paid'' 
	--  END AS "Invoice Status"

	,CASE --WHEN UPPER(wf_tran_step_current.sName) LIKE ''%REJECTION%'' THEN ''Rejected''
          WHEN wf_tran_step_current.sName LIKE ''Reject%'' THEN ''Rejected'' /*Updated 03.11.2025 in SQL - New rejection step, 06.09.2025 in Snowflake*/
		  ELSE ''In Progress''
		  END AS "Invoice Status"

	,GLInvRegTrans.SOTHERDATE1 AS "Due Date"

	,wf_tran_header.sName AS "Workflow"
	,wf_tran_step_current.sName AS "Workflow Step"

	,CASE WHEN wf_tran_header.istatus = 1 THEN ''Completed'' ELSE TO_VARCHAR(DATEDIFF(DAY, wf_tran_step_current.dtstart, GETDATE())  ) END AS "Days in Current Step"


	,GLInvRegTrans.SUSERDEFINED1 AS "Approver"

	/*Swapping Payable Ctrl # and Ctrl # 02.20.2023*/
	--,NULL AS "Ctrl #"
	,GLInvRegDetail.HINVORREC AS "IR Ctrl #"

	,NULL AS "Check Post Period"
	,NULL AS "Check Number"
	,NULL AS "Check Date"
	,NULL AS "Clear Date"
	,NULL AS "Total Check Amount"
	,NULL AS "Voided Check"
	,NULL AS "Payment Method"

,RTRIM(CashAccount.SCODE) AS "Cash Account",

/*Added 10.27.2022*/
	MM2WO.HMY AS "WO",
	MM2WO.SCATEGORY AS "WO_Category",
	MM2WO.SSUBCAT AS "WO_Subcategory",
	MM2WO.sExpenseType AS "WO_Expense_Type",
	GLInvRegTrans.HMY AS "Invoice_Control",
	GLInvRegTrans.dtFrom AS "Invoice_From_Date",
	GLInvRegTrans.dtTo AS "Invoice_To_Date",
	TENANT.SCODE AS "WO_Occupant_ID",
	MM2WO.DtCall AS "WO_Call_Date", 
	WOHISTORY.WO_KL_Assigned_Date,
	MM2WO.DTSCHED AS "WO_Schedule_Date",
	WOHISTORY.WO_In_Progress_Date,
	CASE WHEN MM2WO.SSTATUS IN (''Work Completed'',''Closed'') THEN MM2WO.DTWCOMPL END AS "WO_Work_Completed_Date",
	MSCallDate.Master_Status AS "MS_at_WO_Call_Date",
	MSCallDate.Start_Date AS "MS_at_WO_Call_Date_Start",
	MSPriortoCallDate.Master_Status AS "MS_Prior_to_MS_at_WO_Call_Date",
	MSPriortoCallDate.Start_Date AS "MS_Prior_to_MS_at_WO_Call_Date_Start",
	MSAfterCallDate.Master_Status AS "MS_After_MS_at_WO_Call_Date",
	MSAfterCallDate.Start_Date AS "MS_After_MS_at_WO_Call_Date_Start",
	MSAssignedDate.Master_Status AS "MS_at_KL_Assigned_Date",
	MSInProgressDate.Master_Status AS "MS_at_In_Progress_Date"



,CONCAT(''https://www.yardipca.com/75881kairospc/pages/GLPayable.aspx?Id='',CAST(GLInvRegDetail.HINVORREC AS VARCHAR(10))) AS "Invoice"

,RTRIM(KL_PROPERTY.FUND) AS "Fund"
,RTRIM(GLInvRegDetail.ssegment5) AS "Dev_Deal"

,KL_ACCOUNT_MAP.FINANCIALS_CATEGORY AS "Financials_Category"
,KL_ACCOUNT_MAP.BUDGET_CATEGORY AS "Budget_Category"

FROM RAW_YARDI.GLInvRegDetail
LEFT OUTER JOIN RAW_YARDI.GLInvRegTrans ON GLInvRegTrans.HMY = GLInvRegDetail.HINVORREC
LEFT OUTER JOIN RAW_YARDI.PROPERTY ON PROPERTY.HMY = GLInvRegDetail.HPROP
LEFT OUTER JOIN RAW_YARDI.ACCT ON ACCT.HMY = GLInvRegDetail.HACCT
LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON KL_ACCOUNT_MAP.hAcct = GLInvRegDetail.HACCT
LEFT OUTER JOIN RAW_YARDI.AcctTreeDetail ON TRIM(ACCT.SCODE) = TRIM(AcctTreeDetail.sCode)
LEFT OUTER JOIN RAW_YARDI.AcctTree ON AcctTreeDetail.hTree = AcctTree.hMy 
LEFT OUTER JOIN RAW_YARDI.PERSON ON PERSON.HMY = GLInvRegTrans.HPERSON
LEFT OUTER JOIN RAW_YARDI.PMUSER ON GLInvRegTrans.HUSERCREATEDBY = PMUSER.HMY 

LEFT OUTER JOIN RAW_YARDI.wf_tran_header ON wf_tran_header.hRecord = GLInvRegTrans.HMY AND wf_tran_header.itype = 20003 AND wf_tran_header.iStatus <> 2
LEFT OUTER JOIN RAW_YARDI.wf_tran_step_current ON wf_tran_step_current.hTranHeader = wf_tran_header.hMy

/*Find work order details*/

LEFT OUTER JOIN 
            (SELECT 
                    HINVORREC
                   ,MAX(hWODet) AS hWODet
                FROM RAW_YARDI.GLInvRegDetail
                GROUP BY HINVORREC) FindWODet ON FindWODet.hinvorrec = GLINVREGDETAIL.HINVORREC
LEFT OUTER JOIN 
            (SELECT 
                    HMY
                   ,MAX(hWO) AS HWO
                FROM RAW_YARDI.MM2WODET
                GROUP BY HMY) MM2WODET ON MM2WODET.HMY = FindWODet.hWODet
LEFT OUTER JOIN RAW_YARDI.MM2WO ON MM2WO.HMY = MM2WODET.HWO
LEFT OUTER JOIN RAW_YARDI.TENANT ON TENANT.HMYPERSON = MM2WO.HOCCUPANT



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
LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY MSCallDate ON MSCallDate.hMasterStatus = MasterStatusAtCallDate.hMasterStatus
LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY MSPriortoCallDate ON MSPriortoCallDate.hProperty = MSCallDate.hProperty AND MSPriortoCallDate.Rank_Asc = (MSCallDate.Rank_Asc - 1)
LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY MSAfterCallDate ON MSAfterCallDate.hProperty = MSCallDate.hProperty AND MSAfterCallDate.Rank_Asc = (MSCallDate.Rank_Asc + 1)

LEFT OUTER JOIN 
	(SELECT 
		HMY
		,SCODE
		,SDESC 
		FROM RAW_YARDI.ACCT) CashAccount ON CashAccount.HMY = GLInvRegTrans.HOFFSETACCT

/*Added 03.07.2023*/
LEFT OUTER JOIN 
	(SELECT 
		hWO
		,MIN(CASE WHEN SSTATUS = ''KL Only - Assigned'' THEN dtUserModified END) AS WO_KL_Assigned_Date
		,MIN(CASE WHEN SSTATUS = ''In Progress'' THEN dtUserModified END) AS WO_In_Progress_Date
		FROM RAW_YARDI.WOHistory
		GROUP BY hWO) WOHISTORY ON WOHISTORY.hWO = MM2WO.HMY

LEFT OUTER JOIN (SELECT 
                         KL_MASTER_STATUS_HISTORY.HPROPERTY
                        ,MM2WO.HMY AS hWO
                        ,MAX(HMASTERSTATUS) AS hMasterStatus
                    FROM RAW_YARDI.KL_MASTER_STATUS_HISTORY
                    LEFT OUTER JOIN RAW_YARDI.MM2WO ON MM2WO.HPROPERTY = KL_MASTER_STATUS_HISTORY.HPROPERTY
                    LEFT OUTER JOIN 
                        (SELECT 
		                        hWO
		                        ,MIN(CASE WHEN SSTATUS = ''KL Only - Assigned'' THEN dtUserModified END) AS WO_KL_ASSIGNED_DATE
		                        ,MIN(CASE WHEN SSTATUS = ''In Progress'' THEN dtUserModified END) AS WO_In_Progress_Date
		                        FROM RAW_YARDI.WOHistory
		                    GROUP BY hWO) WOHISTORY ON WOHISTORY.hWO = MM2WO.HMY                       
                    WHERE Start_Date <= WOHISTORY.WO_KL_Assigned_Date
                        AND (End_Date IS NULL OR End_Date > WOHISTORY.WO_KL_Assigned_Date)
                    GROUP BY KL_MASTER_STATUS_HISTORY.HPROPERTY,MM2WO.HMY) MasterStatusAtAssignedDate ON MasterStatusAtAssignedDate.hWO = MM2WO.HMY 
LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY MSAssignedDate ON MSAssignedDate.hMasterStatus = MasterStatusAtAssignedDate.hMasterStatus

LEFT OUTER JOIN (SELECT 
                         KL_MASTER_STATUS_HISTORY.HPROPERTY
                        ,MM2WO.HMY AS hWO
                        ,MAX(HMASTERSTATUS) AS hMasterStatus
                    FROM RAW_YARDI.KL_MASTER_STATUS_HISTORY
                    LEFT OUTER JOIN RAW_YARDI.MM2WO ON MM2WO.HPROPERTY = KL_MASTER_STATUS_HISTORY.HPROPERTY
                    LEFT OUTER JOIN 
                        (SELECT 
		                        hWO
		                        ,MIN(CASE WHEN SSTATUS = ''KL Only - Assigned'' THEN dtUserModified END) AS WO_KL_ASSIGNED_DATE
		                        ,MIN(CASE WHEN SSTATUS = ''In Progress'' THEN dtUserModified END) AS WO_In_Progress_Date
		                        FROM RAW_YARDI.WOHistory
		                    GROUP BY hWO) WOHISTORY ON WOHISTORY.hWO = MM2WO.HMY                       
                    WHERE Start_Date <= WOHISTORY.WO_In_Progress_Date
                        AND (End_Date IS NULL OR End_Date > WOHISTORY.WO_In_Progress_Date)
                    GROUP BY KL_MASTER_STATUS_HISTORY.HPROPERTY,MM2WO.HMY) MasterStatusAtInProgressDate ON MasterStatusAtInProgressDate.hWO = MM2WO.HMY
                    
LEFT OUTER JOIN RAW_YARDI.KL_MASTER_STATUS_HISTORY MSInProgressDate ON MSInProgressDate.hMasterStatus = MasterStatusAtInProgressDate.hMasterStatus
LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY ON KL_PROPERTY.HPROPERTY = PROPERTY.HMY


WHERE GLInvRegTrans.hPayable = 0 
AND AcctTree.sCode IN(''ysi_is'',''ysi_bs'')  
AND GLInvRegTrans.SDATECREATED >= InvoiceStartDate
AND GLInvRegTrans.SDATECREATED <= InvoiceEndDate
)


    ';



/*ROLLBACK*/
DROP FUNCTION IF EXISTS UTILITY.FN_KL_FUNDING_INVOICES(InvoiceStartDate DATE, InvoiceEndDate DATE);