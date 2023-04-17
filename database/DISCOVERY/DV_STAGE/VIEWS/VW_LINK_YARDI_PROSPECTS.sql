/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_link_yardi_prospects AS 
WITH notes AS (        
   SELECT ph.hprospect                      AS Prospect
         ,CONCAT_WS(' - ',
           NVL(pu.sCode::STRING, 'System')
          ,ph.dtLastModified::STRING        
          ,LEFT(ph.sNotes,100))             AS Last_Yardi_Contact_Note 
          ,ph.dtLastModified                AS Last_Yardi_Contact_Date 
     FROM raw_yardi.prospect_history AS ph 
LEFT JOIN raw_yardi.pmuser           AS pu ON pu.hmy = ph.husermodifiedby 
    WHERE ph.sType IN ('Other','Call','Email') 
  QUALIFY ROW_NUMBER() OVER (PARTITION BY ph.hprospect ORDER BY ph.hmy DESC) = 1
)
,emails AS (
    SELECT prsp.Key_Value
          ,NULLIF(UTILITY.FN_VALID_EMAIL(TRIM(mails.Value)),'UNKNOWN')  AS Email_Address 
      FROM (SELECT UPPER(sEmail) AS Key_Value FROM raw_yardi.Prospect) AS prsp
           ,LATERAL SPLIT_TO_TABLE(prsp.Key_Value,',') AS mails 
     WHERE Email_Address IS NOT NULL
)
,primary_app AS (
    SELECT hmy, sStatus
    FROM raw_yardi.prospect
    WHERE hparent = 0
)
SELECT emails.Email_Address                                           AS Email 
      ,kl_prsp.prospect_id                                            AS Yardi_Prospect_Code 
      ,IFF(kl_prsp.hParent = 0,TRUE,FALSE)::BOOLEAN                   AS Is_Primary_Applicant 
      ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(kl_prsp.cell)               AS Cell_Phone 
      ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(prsp.sTelHome)              AS Home_Phone
      ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(prsp.sTelOffice)            AS Other_Phone  
      ,IFF(prsp.hparent = 0,prsp.sStatus,primary_app.sstatus)         AS Guest_Card_Status 
      ,prop.sAddr1                                                    AS Selected_Property_Address 
      ,prop.sCode                                                     AS Selected_Property_Code 
      ,TO_DATE(kl_prsp.application_date)                              AS Application_Date 
      ,TO_DATE(kl_prsp.approved_date)                                 AS Approval_Date 
      ,TO_DATE(kl_prsp.denied_date)                                   AS Denied_Date 
      ,TO_DATE(kl_prsp.canceled_date)                                 AS Canceled_Date 
      ,notes.Last_Yardi_Contact_Note                                  AS Last_Yardi_Contact_Note
      ,sfrce.ID                                                       AS Yardi_Property
      ,CONCAT('https://www.yardipca.com/75881kairospc/pages/SFHProspect.aspx?ProspectId=',prsp.hmy) AS  Yardi_Prospect_URL
-- New Fields Starting Here
      ,kl_tent.resident_status                                        AS Yardi_Resident_Code
      ,kl_prsp.first_name                                             AS First_Name
      ,kl_prsp.last_name                                              AS Last_Name
      ,chargesandcollections.balance                                  AS Balance
      ,tent.insfcount                                                 AS NSF_Count
      ,lcount.LateCount                                               AS Late_Pay_Count
      ,memocoll.udate                                                 AS Collections_Memo_Date
      ,LEFT(memocoll.stext,75)                                        AS Collections_Memo
      ,memorenw.udate                                                 AS Renewals_Memo_Date
      ,LEFT(memorenw.stext,75)                                        AS Renewals_Memo
      ,NULLIF(rent.amount,0)                                          AS Current_Base_Rent
      ,0                                                              AS Market_Rent
      ,CASE WHEN BudgetRent.Budget IS NULL 
               THEN prop_uw.stabilizedgrosspotentialrent / 12
            WHEN BudgetRent.Budget < (prop_uw.stabilizedgrosspotentialrent / 12) 
               THEN prop_uw.stabilizedgrosspotentialrent / 12
            ELSE BudgetRent.Budget END                                AS Target_Rent
      ,NULLIF(amenity.amount,0)                                       AS Current_Amenity_Fees
      ,NULLIF(petrent.amount,0)                                       AS Current_Pet_Rent
      ,NULLIF(mtm.amount,0)                                           AS Current_MTM_Rent
      ,NULLIF(stl.amount,0)                                           AS Current_Short_Term_Lease_Fee
      ,NULLIF(other.amount,0)                                         AS Current_Other_Charges
      ,NULLIF(rent.amount,0) + NULLIF(amenity.amount,0) 
          + NULLIF(petrent.amount,0) + NULLIF(mtm.amount,0) 
          + NULLIF(stl.amount,0) + NULLIF(other.amount,0)             AS Total_Current_Charges
      ,kl_tent.resident_status                                        AS Resident_Status
      ,Lease_History1.dtProposal                                      AS Proposal_Created_Date
      ,kl_tent.market_subsidy                                         AS Market_Subsidy
      ,kl_tent.inherited_organic                                      AS Inherited_Organic
      ,''                                                             AS Proposal_Status
      ,tent.dtleasefrom                                               AS Current_Lease_Start_Date
      ,tent.dtleaseto                                                 AS Current_Lease_End_Date
      ,CONCAT('https://www.yardipca.com/75881kairospc/pages/TenantSwitch.aspx?TenantId=',kl_tent.htenant)    AS Yardi_Resident_Link
      ,missingsig.count_sigs                                          AS Signatures_Needed
      ,null                                                           AS Ready_For_Counter_Signature
      ,CASE WHEN kl_tent.prospect_status = 'Resident' then 'Resident' 
               else 'Prospect' end                                    AS Type__c
      
      ,GREATEST(NVL(prsp.dtLastModified,'1900-01-01 00:00:00.000')
               ,NVL(prop.dtLastModified,'1900-01-01 00:00:00.000')
               ,NVL(notes.Last_Yardi_Contact_Date,'1900-01-01 00:00:00.000')
			   ,NVL(tent.dtLastModified,'1900-01-01 00:00:00.000')
			   -- Need something for the proposal, I think
                )::TIMESTAMP_NTZ(9)                                   AS greatest_etl_inserted_date
      ,CURRENT_USER()                                                 AS etl_inserted_by
  FROM emails 
  JOIN raw_yardi.kl_prospect                 AS kl_prsp               ON UPPER(kl_prsp.email) = emails.key_value
  JOIN raw_yardi.prospect                    AS prsp                  ON kl_prsp.hprospect = prsp.hmy
  JOIN raw_yardi.kl_property                 AS kl_prop               ON kl_prop.hproperty = prsp.hProperty
  JOIN raw_yardi.property                    AS prop                  ON prop.hMy = prsp.hProperty
  JOIN raw_yardi.kl_tenant                   AS kl_tent               ON kl_tent.hprospect = kl_prsp.hprospect
  JOIN raw_yardi.tenant                      AS tent                  ON tent.hprospect = kl_prsp.hprospect
  JOIN salesforce.yardi_property             AS sfrce                 ON sfrce.Formatted_Address_ID = UTILITY.FN_BUILD_ADDRESS_ID(prop.sAddr1, NULL, prop.sCity, prop.sState, prop.sZipCode)
  LEFT JOIN raw_yardi.propbut_underwriting   AS prop_uw               ON prop_uw.hcode = kl_prop.hproperty
  LEFT JOIN notes                                                     ON notes.Prospect = prsp.hmy
  LEFT OUTER JOIN -- First Open Proposal 
	(SELECT 
		hTent
		,sStatus
		,iTerm
		,cRent
		,dtLeaseFrom
		,dtOccurred
		,dtProposal
		,iPortalSelection
		,destimated
	FROM 
		(SELECT 
			*
		    ,RANK() OVER(PARTITION BY HTENT ORDER BY COALESCE(DTSCHEDULED,DTCANCELSELECTED,DTSELECTED,DTAPPROVED,DTPROPOSAL,DTOCCURRED) DESC) RANK
		FROM raw_yardi.Lease_History
		WHERE sStatus IN ('Proposed','Approved','Scheduled')
		     AND iInactiveProposal = 0 ) currentrank
		LEFT OUTER JOIN
			(SELECT 
				hlease_history
				,SUM(destimated) AS destimated
			FROM raw_yardi.camrule_proposals
			WHERE hchargecode IN (2,3,4)
				AND bDoNotRenew = 0 
			GROUP BY hlease_history) camrule_proposals ON camrule_proposals.hlease_history = currentrank.hMy
	WHERE RANK = 1)                    AS Lease_History1            ON Lease_History1.hTent = kl_tent.htenant
  LEFT JOIN 
     (SELECT 
	     HPERSON
	     ,SUM(Amount_Charged) AS Amount_Charged 
	     ,SUM(Amount_Collected) AS Amount_Collected
	     ,SUM(Amount_Charged) - SUM(Amount_Collected) AS Balance
	FROM
	    (SELECT 
		TRANS.HPERSON
		,CASE WHEN writeoff.SNOTES NOT LIKE ':Reverse Charge%' THEN writeoff.STOTALAMOUNT + TRANS.STOTALAMOUNT ELSE TRANS.STOTALAMOUNT END AS  Amount_Charged
		,CASE WHEN writeoff.SNOTES LIKE ':Reverse Charge%' THEN SAMOUNTPAID ELSE NULLIF(writeoff.STOTALAMOUNT,0) + NULLIF(SAMOUNTPAID,0)  END AS Amount_Collected
		,UPOSTDATE AS Post_Month
		,TRANS.SDATEOCCURRED AS Charged_Date
		,CASE WHEN Collected.SDATEOCCURRED IS NULL AND writeoff.SDATEOCCURRED IS NULL AND TRANS.SAMOUNTPAID <> 0 THEN TRANS.SDATEOCCURRED 
			ELSE Collected.SDATEOCCURRED END AS Collected_Date
	     FROM raw_yardi.TRANS 
	     LEFT OUTER JOIN raw_yardi.TENANT ON TRANS.HPERSON = TENANT.HMYPERSON
	     LEFT OUTER JOIN raw_yardi.prospect ON prospect.hTenant = TENANT.HMYPERSON
	     LEFT OUTER JOIN raw_yardi.GUESTCARD_APPROVAL ON GUESTCARD_APPROVAL.HCODE = prospect.hMy
	     LEFT OUTER JOIN 
	     	(SELECT 
	     		HCHKORCHG
	     		,MAX(HINVORREC) AS Last_Receipt
	     		,SUM(SAMOUNT) AS Collected
	     	FROM raw_yardi.DETAIL
	     	GROUP BY HCHKORCHG) detail ON detail.HCHKORCHG = TRANS.HMY
	     LEFT OUTER JOIN 
	     	(SELECT 
	     		HMY
	     		,SDATEOCCURRED
	          FROM raw_yardi.TRANS 
	     	WHERE TRANS.ITYPE IN (6,15) AND HPARENT1 > 0) Collected ON Collected.HMY = detail.Last_Receipt -- Used to get the collection date from Trans
	     LEFT OUTER JOIN 
	     	(SELECT 
	     		HPERSON 
	     		,HMY
	     		,HPARENT1
	     		,hParent4
	     		,SDATEOCCURRED
	     		,SNOTES
	     		,STOTALAMOUNT
	     	FROM raw_yardi.TRANS 
	     	WHERE TRANS.ITYPE IN (7) AND HPARENT4 <> 0 ) writeoff ON writeoff.hParent4 = TRANS.HMY
	     WHERE TRANS.ITYPE IN(7,8)
	     	AND TRANS.UPOSTDATE <= DATEFROMPARTS(YEAR(GETDATE()),MONTH(GETDATE()),1) -- FOR CURRENT AND PAST DUE BALANCES ONLY
	     ) a
	GROUP BY HPERSON)                                           AS chargesandcollections     ON chargesandcollections.HPERSON = kl_tent.htenant
  LEFT OUTER JOIN 
	(SELECT 
		 MEMO.HFILERCD AS HFILERCDX
		,MEMO.STEXT
		,MEMO.UDATE
		,MEMO.SACTIVITY
		,MEMO.SRESULT
	FROM RAW_YARDI.MEMO 
	INNER JOIN 
		(SELECT MAX(HMY) AS m1hmy
	      	,HFILERCD
		FROM RAW_YARDI.MEMO
		WHERE IFILETYPE = 1 AND SACTIVITY IN ('Collections', 'Billing - Non Collections', 'Evictions', 'Promise to Pay', 'Payment Plan', 'HAP Collections','NOE Served')
		GROUP BY HFILERCD) collect_memo ON MEMO.HMY= collect_memo.m1hmy)      AS memocoll    ON memocoll.HFILERCDX = kl_tent.htenant
  LEFT OUTER JOIN 
	(SELECT 
		 MEMO.HFILERCD AS HFILERCDX
		,MEMO.STEXT
		,MEMO.UDATE
		,MEMO.SACTIVITY
		,MEMO.SRESULT
	FROM RAW_YARDI.MEMO 
	INNER JOIN 
		(SELECT MAX(HMY) AS m1hmy
		     ,HFILERCD
		FROM RAW_YARDI.MEMO
		WHERE IFILETYPE = 1 AND SACTIVITY IN ('Lease Renewal','Do Not Renew')
		GROUP BY HFILERCD) renwal_memo ON MEMO.HMY= renwal_memo.m1hmy)        AS memorenw    ON memorenw.HFILERCDX = kl_tent.htenant
  LEFT OUTER JOIN 
	(SELECT hperson, count(*) as LateCount
	from RAW_YARDI.trans tr  
	Where iType = 7 
	and suserdefined2 = ':Late1'  
	and nullif(void, 0) = 0  
	and not exists 
		(select 1 
		from RAW_YARDI.detail d, RAW_YARDI.trans rct  
		where tr.hMy = d.hChkOrChg  
		and d.hInvOrRec = rct.hMy  
		and nullif(rct.iType,0) = 6  
		and (rct.sUserDefined1 = ':ReverseChg' OR rct.SNOTES like ':Reverse Charge%' ) ) 
		group by HPERSON)                                                     AS LCount      on LCount.HPERSON = kl_tent.htenant
  LEFT OUTER JOIN 
	(SELECT 
		HTENANT
		,SUM(DESTIMATED) AS Amount 
	FROM RAW_YARDI.CAMRULE
	WHERE ((DTTO IS NULL AND DTFROM < GETDATE()) OR (DTFROM < GETDATE() AND (DTTO IS NULL OR DTTO > GETDATE())))
		AND HCHARGECODE IN (2,3,4)
	GROUP BY HTENANT)                                                          AS RENT        ON RENT.HTENANT = kl_tent.htenant
  LEFT OUTER JOIN 
	(SELECT 
		HTENANT
		,SUM(DESTIMATED) AS Amount 
	FROM RAW_YARDI.CAMRULE
	WHERE ((DTTO IS NULL AND DTFROM < GETDATE())OR (DTFROM < GETDATE() AND (DTTO IS NULL OR DTTO > GETDATE())))
		AND HCHARGECODE IN (20)
	GROUP BY HTENANT)                                                          AS PETRENT     ON PETRENT.HTENANT = kl_tent.htenant
  LEFT OUTER JOIN 
	(SELECT 
		HTENANT
		,SUM(DESTIMATED) AS Amount 
	FROM RAW_YARDI.CAMRULE
	WHERE ((DTTO IS NULL AND DTFROM < GETDATE())OR (DTFROM < GETDATE() AND (DTTO IS NULL OR DTTO > GETDATE())))
		AND HCHARGECODE IN (10)
	GROUP BY HTENANT)                                                          AS MTM         ON MTM.HTENANT = kl_tent.htenant
  LEFT OUTER JOIN 
	(SELECT 
		HTENANT
		,SUM(DESTIMATED) AS Amount 
	FROM RAW_YARDI.CAMRULE
	WHERE ((DTTO IS NULL AND DTFROM < GETDATE())OR (DTFROM < GETDATE() AND (DTTO IS NULL OR DTTO > GETDATE())))
		AND HCHARGECODE IN (7)
	GROUP BY HTENANT)                                                          AS STL         ON STL.HTENANT = kl_tent.htenant
  LEFT OUTER JOIN 
	(SELECT 
		HTENANT
		,SUM(DESTIMATED) AS Amount 
	FROM RAW_YARDI.CAMRULE
	WHERE ((DTTO IS NULL AND DTFROM < GETDATE())OR (DTFROM < GETDATE() AND (DTTO IS NULL OR DTTO > GETDATE())))
		AND HCHARGECODE IN (47)
	GROUP BY HTENANT)                                                          AS AMENITY     ON AMENITY.HTENANT = kl_tent.htenant
  LEFT OUTER JOIN 
	(SELECT 
		HTENANT
		,SUM(DESTIMATED) AS Amount 
	FROM RAW_YARDI.CAMRULE
	WHERE ((DTTO IS NULL AND DTFROM < GETDATE())OR (DTFROM < GETDATE() AND (DTTO IS NULL OR DTTO > GETDATE())))
		AND HCHARGECODE NOT IN (2,3,4,20,7,10,47)
	GROUP BY HTENANT)                                                          AS OTHER       ON OTHER.HTENANT = kl_tent.htenant
  LEFT OUTER JOIN 
	(SELECT 
          hppty
          ,MAX(Budget) AS Budget
	FROM
		(SELECT 
			 GLTOTAL.Hppty
			,GLTOTAL.umonth
			,SUM(GLTOTAL.SBUDGET) AS Budget
		FROM RAW_YARDI.GLTOTAL AS GLTOTAL
		LEFT OUTER JOIN RAW_YARDI.KL_ACCOUNT_MAP ON GLTOTAL.HACCT = RAW_YARDI.KL_ACCOUNT_MAP.hAcct
		WHERE KL_ACCOUNT_MAP.Financials_Subcategory = 'Base Rental Income'
		     AND IBOOK = 1 
		GROUP BY GLTOTAL.umonth, GLTOTAL.Hppty) a
	GROUP BY hppty)                                                            AS BudgetRent  ON BudgetRent.Hppty = kl_prop.hproperty
  LEFT OUTER JOIN 
	(SELECT 
			HMY
			,hRecord
			,SDESC
		FROM RAW_YARDI.PMDOCS 
		WHERE HMY IN (SELECT 
					MAX(HMY) HMY
					FROM RAW_YARDI.PMDOCS
					WHERE
					hAttachmentType = 43
					AND itype = 1
					AND SDESC LIKE '%Renew%'
					AND DTDATE >= DATEADD(DAY,-130,GETDATE())
					GROUP BY hRecord))                                     AS RENEWDOC    ON RENEWDOC.hrecord = kl_tent.htenant
  LEFT OUTER JOIN 
	(SELECT 
		hPMDOC
		,COUNT(HMY) AS count_sigs
	FROM raw_yardi.ySignature
	LEFT OUTER JOIN raw_yardi.ROOM ON ROOM.HMYPERSON = ySignature.hObject
	WHERE iObjectType = 1
		AND iSTATUS <> 2
		AND ROOM.DTMOVEOUT IS NULL 
	GROUP BY hPMDoc)                                                           AS MISSINGSIG   ON RENEWDOC.HMY = MISSINGSIG.hPMDoc
    
QUALIFY ROW_NUMBER() OVER (PARTITION BY emails.email_address ORDER BY greatest_etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_link_yardi_prospects;