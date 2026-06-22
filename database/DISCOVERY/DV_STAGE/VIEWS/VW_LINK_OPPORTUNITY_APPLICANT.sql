/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_LINK_OPPORTUNITY_APPLICANT AS
WITH prospectcodes AS (SELECT
    findigs_group_id,
    pms_applicant_id
FROM (
    SELECT
        findigs_group_id,
        pms_applicant_id,
        ROW_NUMBER() OVER (
            PARTITION BY findigs_group_id
            ORDER BY pms_applicant_id
        ) AS rn
    FROM raw_findigs_etl.applications
) t
WHERE rn = 1)

, resolved_prospects AS (
  SELECT
    kp1.PROSPECT_ID,
    COALESCE(kp2.PROSPECT_ID, kp1.PROSPECT_ID) AS PROSPECT_ID_CLEAN,
    COALESCE(kp2.HPROSPECT, kp1.HPROSPECT) AS HPROSPECT,
    COALESCE(kp2.FIRST_NAME, kp1.FIRST_NAME) AS FIRST_NAME,
    COALESCE(kp2.LAST_NAME, kp1.LAST_NAME) AS LAST_NAME,
    COALESCE(kp2.EMAIL, kp1.EMAIL) AS EMAIL,
    COALESCE(kp2.CELL, kp1.CELL) AS CELL,
    COALESCE(kp2.PROSPECT_STATUS, kp1.PROSPECT_STATUS) AS PROSPECT_STATUS,
    COALESCE(kp2.APPLICATION_DATE, kp1.APPLICATION_DATE) AS APPLICATION_DATE,
    COALESCE(kp2.APPROVED_DATE, kp1.APPROVED_DATE) AS APPROVED_DATE,
    COALESCE(kp2.DENIED_DATE, kp1.DENIED_DATE) AS DENIED_DATE,
    COALESCE(kp2.CANCELED_DATE, kp1.CANCELED_DATE) AS CANCELED_DATE,
    COALESCE(kp2.PROSPECT_MODIFIED_DATE, kp1.PROSPECT_MODIFIED_DATE) AS PROSPECT_MODIFIED_DATE,
    kp1.HPARENT,
    CASE WHEN kp1.HPARENT > 0 THEN 1 ELSE 0 END AS HAS_PARENT
  FROM RAW_YARDI.KL_PROSPECT kp1
  LEFT JOIN RAW_YARDI.KL_PROSPECT kp2
    ON kp1.HPARENT = kp2.HPROSPECT
   AND kp1.HPARENT > 0
)

, tenant_payments AS (
  SELECT
    kt.HPROSPECT,
    SUM(tr.RECEIPT_AMOUNT) AS TOTAL_AMOUNT_PAID,
    MAX(tr.RECEIPT_DATE) AS LAST_PAYMENT_DATE
  FROM RAW_YARDI.KL_TENANT kt
  INNER JOIN RAW_YARDI.KL_TRANSACTIONS_RECEIPTS tr
    ON kt.HTENANT = tr.HTENANT
  GROUP BY kt.HPROSPECT
)

SELECT
      -- Primary identifiers from Findigs Groups
      grp.FINDIGS_GROUP_ID                                          AS Findigs_Group_ID
      ,grp.FINDIGS_LISTING_ID                                       AS Findigs_Listing_ID
      ,grp.FINDIGS_UNIT_ID                                          AS Findigs_Unit_ID
      ,grp.FINDIGS_PORTFOLIO_ID                                     AS Findigs_Portfolio_ID
      ,grp.FINDIGS_COMPANY_ID                                       AS Findigs_Company_ID

      -- Salesforce identifiers (populated separately from Salesforce read-back)
      ,NULL                                                         AS Salesforce_Opportunity_ID
      ,NULL                                                         AS Opportunity_Name
      ,NULL                                                         AS Account_ID
      ,NULL                                                         AS Record_Type_ID
      ,NULL                                                         AS Owner_ID

      -- Property/Unit information from Findigs
      ,grp.PORTFOLIO_NAME                                           AS Portfolio_Name
      ,grp.COMPANY_NAME                                             AS Company_Name
      ,grp.PROPERTY_NAME                                            AS Property_Name
      ,grp.UNIT_INVESTOR_CODE                                       AS Unit_Investor_Code
      ,grp.UNIT_INVESTOR_NAME                                       AS Unit_Investor_Name
      ,grp.UNIT_INVESTOR_TAG                                        AS Unit_Investor_Tag
      ,grp.PMS_UNIT_ID                                              AS PMS_Unit_ID
      ,grp.PMS_UNIT_NAME                                            AS PMS_Unit_Name
      ,grp.PMS_PROPERTY_NAME                                        AS PMS_Property_Name
      ,grp.UNIT_DESCRIPTION                                         AS Unit_Description

      -- Applicant information from Findigs
      ,grp.APPLICANT_COUNT                                          AS Applicant_Count
      ,grp.APPLICANT_NAMES                                          AS Applicant_Names
      ,grp.APPLICANT_EMAILS                                         AS Applicant_Emails
      ,grp.APPLICANT_PHONES                                         AS Applicant_Phones
      ,grp.GROUP_HAS_GUARANTORS                                     AS Group_Has_Guarantors
      ,grp.HOUSEHOLD_INCOME_CANONICAL                               AS Household_Income_Canonical

      -- Application dates and workflow from Findigs
      ,grp.GROUP_DESIRED_MOVE_IN_DATE                               AS Group_Desired_Move_In_Date
      ,grp.GROUP_INTENT                                             AS Group_Intent
      ,grp.GROUP_STATUS                                             AS Group_Status
      ,grp.GROUP_WORKFLOW_STATUS                                    AS Group_Workflow_Status
      ,TO_CHAR(
        CONVERT_TIMEZONE('UTC', 'America/Chicago', grp.GROUP_WORKFLOW_STATUS_AT::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"'
        )                                                           AS Group_Workflow_Status_At
      ,grp.GROUP_REVIEW_URL                                         AS Group_Review_URL
      ,TO_CHAR(
        CONVERT_TIMEZONE('UTC', 'America/Chicago', grp.LAST_GROUP_CHAT_MESSAGE_AT::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"'
        )                                                           AS Last_Group_Chat_Message_At
      ,grp.GROUP_DECLINE_REASONS                                    AS Group_Decline_Reasons
      ,grp.GROUP_RECOMMENDATION                                     AS Group_Recommendation
      ,LEFT(grp.GROUP_COMMENTS, 5000)                               AS Group_Comments

      -- Application status flags from Findigs
      ,grp.GROUP_IS_SUBMITTED                                       AS Group_Is_Submitted
      ,grp.GROUP_IS_PENDING_REVIEW                                  AS Group_Is_Pending_Review
      ,grp.GROUP_IS_APPROVED                                        AS Group_Is_Approved
      ,grp.GROUP_IS_DECLINED                                        AS Group_Is_Declined
      ,grp.GROUP_IS_CANCELLED                                       AS Group_Is_Cancelled
      ,grp.GROUP_IS_PASSED                                          AS Group_Is_Passed
      ,grp.GROUP_IS_DECISIONED                                      AS Group_Is_Decisioned

      -- Assignee information from Findigs
      ,grp.GROUP_ASSIGNEE_INITIAL_NAME                              AS Group_Assignee_Initial_Name
      ,grp.GROUP_ASSIGNEE_INITIAL_EMAIL                             AS Group_Assignee_Initial_Email
      ,TO_CHAR(
        CONVERT_TIMEZONE('UTC', 'America/Chicago', grp.GROUP_ASSIGNED_INITIAL_AT::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"'
        )                                                           AS Group_Assigned_Initial_At
      ,grp.GROUP_ASSIGNEE_LATEST_NAME                               AS Group_Assignee_Latest_Name
      ,grp.GROUP_ASSIGNEE_LATEST_EMAIL                              AS Group_Assignee_Latest_Email
      ,TO_CHAR(
        CONVERT_TIMEZONE('UTC', 'America/Chicago', grp.GROUP_ASSIGNED_LATEST_AT::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"'
        )                                                           AS Group_Assigned_Latest_At

      -- Time metrics from Findigs
      ,TO_CHAR(
        CONVERT_TIMEZONE('UTC', 'America/Chicago', grp.GROUP_SUBMITTED_AT::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"'
        )                                                           AS Group_Submitted_At
      ,TO_CHAR(
        CONVERT_TIMEZONE('UTC', 'America/Chicago', grp.GROUP_PENDING_REVIEW_AT::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"'
        )                                                           AS Group_Pending_Review_At
      ,TO_CHAR(
        CONVERT_TIMEZONE('UTC', 'America/Chicago', grp.GROUP_LAST_CONVERTED_TO_TENANT_AT::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"'
        )                                                           AS Group_Last_Converted_To_Tenant_At
      ,TO_CHAR(
        CONVERT_TIMEZONE('UTC', 'America/Chicago', grp.GROUP_DECISIONED_AT::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"'
        )                                                           AS Group_Decisioned_At
      ,TO_CHAR(
        CONVERT_TIMEZONE('UTC', 'America/Chicago', grp.GROUP_CREATED_AT::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"'
        )                                                           AS Group_Created_At
      ,grp.TIME_TAGGING_HOURS                                       AS Time_Tagging_Hours
      ,grp.TIME_TO_DECISION_HOURS                                   AS Time_To_Decision_Hours
      ,grp.TIME_TOTAL_PROCESS_HOURS                                 AS Time_Total_Process_Hours
      ,grp.TIME_TO_SUBMISSION_HOURS                                 AS Time_To_Submission_Hours
      ,grp.WORKING_TIME_TAGGING_HOURS                               AS Working_Time_Tagging_Hours
      ,grp.WORKING_TIME_TO_DECISION_HOURS                           AS Working_Time_To_Decision_Hours
      ,grp.WORKING_TIME_TOTAL_PROCESS_HOURS                         AS Working_Time_Total_Process_Hours

      -- Adding Prospect Code
      ,pc.pms_applicant_id                                          AS PMS_Applicant_ID

      -- Fields from KL_PROSPECT (using parent record if hparent > 0, otherwise child record)
      ,rp.HPROSPECT                                                 AS KL_Prospect_HProspect
      ,rp.PROSPECT_ID                                               AS KL_Prospect_ID
      ,rp.FIRST_NAME                                                AS KL_Prospect_First_Name
      ,rp.LAST_NAME                                                 AS KL_Prospect_Last_Name
      ,rp.EMAIL                                                     AS KL_Prospect_Email
      ,rp.CELL                                                      AS KL_Prospect_Cell
      ,rp.PROSPECT_STATUS                                           AS KL_Prospect_Status
      ,rp.APPLICATION_DATE                                          AS KL_Prospect_Application_Date
      ,rp.APPROVED_DATE                                             AS KL_Prospect_Approved_Date
      ,rp.DENIED_DATE                                               AS KL_Prospect_Denied_Date
      ,rp.CANCELED_DATE                                             AS KL_Prospect_Canceled_Date
      ,rp.HPARENT                                                   AS KL_Prospect_HParent
      ,rp.HAS_PARENT                                                AS KL_Prospect_Has_Parent
      
      -- Tenant payment data from KL_TRANSACTIONS_RECEIPTS
      ,t.Resident_Status                                            AS Resident_Status
      ,tp.TOTAL_AMOUNT_PAID                                         AS Payment_Made
      ,mb.property_hold_fee                                         AS Move_In_Amount_Due
      ,t.lease_sign_date                                            AS Lease_Signed

      -- Adding Stage, derived field
      ,CASE WHEN grp.group_workflow_status in ('RCA - Pending Review','Existing Resident') 
                                                                     THEN 'Existing Resident'
            WHEN t.Resident_Status in ('Future','Current','Notice','Eviction','Past') 
                AND (tp.TOTAL_AMOUNT_PAID >= FLOOR(mb.property_hold_fee) or tp.total_amount_paid >= 1500)
                                                                    THEN 'Won'
            WHEN grp.group_status in ('submitted') OR
              (grp.group_status in ('pending_review') AND grp.group_workflow_status in ('Eviction Report Pending', 'Offer Letter Verification', 'Criminal Report Pending','Request Documents','Escalate','Underwriting in Progress','Manual Offer Letter Verification','Waiting for Co-Applicant','Credit Report Pending','Housing History Pending'))  
                                                                    THEN 'Decision Assist Review'
            WHEN grp.group_workflow_status in ('Kairos Living - QA', 'Property Manager QA', 'KL Pending Review') 
                AND grp.group_status in ('pending_review')          THEN 'Kairos QA'
            WHEN grp.group_status like 'declined' 
                AND grp.group_workflow_status like 'Completed%'     THEN 'Declined'
            WHEN rp.prospect_status in ('Approved','Resident') 
                AND t.Resident_Status in ('Applicant','Future') 
                AND (tp.TOTAL_AMOUNT_PAID < mb.property_hold_fee or tp.total_amount_paid is null)      
                                                                    THEN 'Lease Execution'
            WHEN grp.group_status like 'approved' 
                OR (grp.group_status like 'pending_review' AND grp.group_workflow_status in ('Pre-Approved: Cross-Sell','Completed - Voucher Review','Pending Lease Details','RFTA - Pending','RFTA - Sent'))                          
                                                                    THEN 'Pre-Approved'            
            WHEN rp.prospect_status in ('Canceled','Canceled Guest')
                OR t.Resident_Status = 'Canceled' 
                or grp.group_status = 'canceled'                    THEN 'Canceled'
            ELSE 'Application Started' END        AS OppStage -- this will be derived in the next iteration, but need to add it here to avoid breaking downstream dependencies

      ,CASE
          WHEN rp.PROSPECT_STATUS IN ('Approved','Resident')
            THEN sfyp_yardi.ID
          WHEN sf_oa.STAGENAME IN ('Lease Execution','Approved')
            THEN sf_oa.DESIRED_PROPERTY__c
          ELSE sfyp.ID
       END                                                             AS Desired_Property

      -- Approval Amount: parsed from Group_Comments, format "Approved Up To: $5,153"
      ,TRY_TO_NUMBER(
        REPLACE(
          REGEXP_SUBSTR(grp.GROUP_COMMENTS, 'Approved Up To:\\s*\\$([0-9,]+(\\.[0-9]+)?)', 1, 1, 'e', 1),
          ',', ''
        ), 21, 2
       )                                                             AS Approval_Amount

      ,IFF(CONTAINS(grp.GROUP_COMMENTS, 'Section 8 Voucher Application'), 'Subsidy', 'Market') AS Applicant_Type

      -- Begin New Fields
      ,lbmi.atlernatedeposit                                                                          AS Bond
      ,CASE WHEN lbmi.utilitiesdt IS NULL THEN CONCAT('No - ', lbmi.utilities) ELSE 'Yes' END        AS Proof_of_Utilities_Recorded
      ,CASE WHEN lbmi.alternativedepositdt IS NULL THEN CONCAT('No - ', lbmi.atlernatedeposit) ELSE 'Yes' END
                                                                                                      AS Proof_of_Alternate_Deposit_Confirmed
      ,mb.Total_Charges                                                                               AS Total_Due_at_Move_In
      ,IFF(
          lbmi.utilitiesdt IS NOT NULL
          AND NVL(mb.Balance, 0) <= 0
          AND (t.DEPOSIT_TYPE = 'Traditional' OR (t.DEPOSIT_TYPE <> 'Traditional' AND lbmi.alternativedepositdt IS NOT NULL))
        , TRUE, FALSE)                                                                                AS Move_In_Requirements_Met
      ,CASE WHEN t.istatus in (0,2) THEN t.move_in_date ELSE NULL END AS Move_In_Date
      -- End New Fields

      -- ETL metadata
      ,GREATEST(NVL(grp.Group_Workflow_Status_At,'1900-01-01 00:00:00.000') -- this will cause problems, because Findigs is full refresh each time. Need to identify deltas somewhere.
               ,NVL(grp.Group_Submitted_At,'1900-01-01 00:00:00.000')
               ,NVL(grp.Group_Pending_Review_At,'1900-01-01 00:00:00.000')
               ,NVL(grp.Group_Last_Converted_To_Tenant_At,'1900-01-01 00:00:00.000')
               ,NVL(grp.Group_Decisioned_At,'1900-01-01 00:00:00.000')
               ,NVL(grp.Group_Created_At,'1900-01-01 00:00:00.000')
               ,NVL(grp.Last_Group_Chat_Message_At,'1900-01-01 00:00:00.000')
               ,NVL(grp.Group_Assigned_Initial_At,'1900-01-01 00:00:00.000')
               ,NVL(grp.Group_Assigned_Latest_At,'1900-01-01 00:00:00.000')
               -- Add more for Tenant table so we can detect payments and signatures
               ,NVL(rp.PROSPECT_MODIFIED_DATE,'1900-01-01 00:00:00.000')
               ,NVL(tp.LAST_PAYMENT_DATE,'1900-01-01 00:00:00.000')
                )::TIMESTAMP_NTZ(9)                                 AS Greatest_ETL_Inserted_Date
      ,CURRENT_USER()                                               AS ETL_Inserted_By

  FROM RAW_FINDIGS_ETL.GROUPS                                       AS grp
  JOIN prospectcodes pc
    ON grp.FINDIGS_GROUP_ID = pc.findigs_group_id
  JOIN resolved_prospects rp
    ON pc.pms_applicant_id = rp.PROSPECT_ID
  LEFT JOIN RAW_YARDI.KL_TENANT t
    ON rp.HPROSPECT = t.HPROSPECT
  LEFT JOIN tenant_payments tp
    ON rp.HPROSPECT = tp.HPROSPECT
  LEFT JOIN RAW_YARDI.KL_MOVE_IN_BALANCE mb
    ON rp.HPROSPECT = mb.HPROSPECT
  LEFT JOIN SALESFORCE.YARDI_PROPERTY sfyp
    ON UPPER(LEFT(grp.PMS_UNIT_ID, 8)) = UPPER(sfyp.Yardi_Property_Code__c)
    AND sfyp.IS_CURRENT = TRUE
  LEFT JOIN RAW_YARDI.Property                               AS yardi_prop   ON yardi_prop.hmy = t.HPROPERTY
  LEFT JOIN SALESFORCE.YARDI_PROPERTY                        AS sfyp_yardi   ON UPPER(sfyp_yardi.Yardi_Property_Code__c) = UPPER(yardi_prop.sCode)
                                                                              AND sfyp_yardi.IS_CURRENT = TRUE
  LEFT JOIN SALESFORCE.OPPORTUNITY_APPLICANT                 AS sf_oa        ON sf_oa.FINDIGS_GROUP_ID__c = grp.FINDIGS_GROUP_ID
                                                                              AND sf_oa.IS_CURRENT = TRUE
  LEFT JOIN RAW_YARDI.LEASEBUT_MOVEIN                        AS lbmi         ON lbmi.hcode = t.HTENANT

  -- for testing only
  -- WHERE grp.unit_state = 'FL'
  -- for testing only
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DV_STAGE.VW_LINK_OPPORTUNITY_APPLICANT;
