/*CHANGE*/
CREATE
OR REPLACE VIEW DATAHUB_ETL.VW_LEAD_COMMUNICATION (
    LEAD_COMMUNICATION_KEY,
    COMMUNICATION_DTM_UTC,
    COMMUNICATION_DTM_CST,
    LEAD_KEY,
    PRIMARY_LEAD_NAME,
    SOURCE,
    COMMUNICATION_TYPE,
    COMMUNICATION_DIRECTION,
    SENDER_FIRST_NAME,
    SENDER_LAST_NAME,
    SENDER_PHONE_NUMBER,
    SENDER_EMAIL_ADDRESS,
    SENDER_CC_EMAIL_ADDRESS,
    SENDER_BCC_EMAIL_ADDRESS,
    RECEIVER_FIRST_NAME,
    RECEIVER_LAST_NAME,
    RECEIVER_PHONE_NUMBER,
    RECEIVER_EMAIL_ADDRESS,
    RECEIVER_CC_EMAIL_ADDRESS,
    RECEIVER_BCC_EMAIL_ADDRESS,
    MESSAGE_SUBJECT,
    MESSAGE_CONTENT,
    CALL_CAMPAIGN_TYPE,
    CALL_DISPOSITION,
    CALL_DURATION,
    CALL_GROUP,
    CALL_TYPE,
    CALL_IVR_PATH,
    KAIROS_DEPARTMENT,
    SUPPORT_EMAIL_ADDRESS,
    AGENT_NAME,
    AGENT_EMAIL_ADDRESS,
    RELATED_INTERACTION_START_DTM,
    RELATED_INTERACTION_END_DTM,
    RELATED_INTERACTION_FIRST_RESPONSE_DTM,
    RELATED_INTERACTION_RESOLVE_DTM
) as 
    -- Fresh Desk
    -- Branch 1
    --
   -- WITH DedupedLeasing AS (
   --      SELECT DISTINCT
   --          NAME,
   --          PRIMARY_CONTACT_EMAIL__C,
   --          PRIMARY_CONTACT_PHONE__C
   --      FROM salesforce.lead_leasing
   --      WHERE IS_CURRENT = 'TRUE'
   --  ),
   --  UniqueTicketsWithRequesterLL AS (
   --      SELECT 
   --          UUID_STRING() AS ticket_guid,
   --          t.*,
   --          SenderLeadLeasing.NAME AS SenderLeadLeasingNAME,
   --          SenderLeadLeasing.PRIMARY_CONTACT_EMAIL__C AS SenderLeadLeasingEmail,
   --          SenderLeadLeasing.PRIMARY_CONTACT_PHONE__C AS SenderLeadLeasingPhone,
   --          'requester_match' AS match_type
   --                  -- select distinct requester_email, to_emails
   --      FROM raw_freshdesk.tickets t --where REQUESTER_EMAIL like '%kenseulaharris@yahoo.com%' or to_emails like '%kenseulaharris@yahoo.com%'
   --      LEFT OUTER JOIN DedupedLeasing SenderLeadLeasing
   --          ON t.Requester_Email = SenderLeadLeasing.PRIMARY_CONTACT_EMAIL__C 
   --  ),
   --  FlattenedEmail AS (
   --      SELECT 
   --          ut.ticket_guid,
   --          ut.to_Emails AS raw_to_emails,
   --          CASE 
   --              WHEN TRIM(f.value::STRING) LIKE '%<%>%' THEN 
   --                  REGEXP_SUBSTR(TRIM(f.value::STRING), '<([^>]+)>', 1, 1, 'e', 1)
   --              ELSE 
   --                  REGEXP_REPLACE(TRIM(f.value::STRING), '["\']', '')
   --          END AS cleaned_email
   --      FROM UniqueTicketsWithRequesterLL ut,
   --      LATERAL FLATTEN(input => ut.to_Emails) f
   --      -- WHERE LOWER(TRIM(f.value::STRING)) NOT LIKE '%kairos%'
   --      --     AND LOWER(TRIM(f.value::STRING)) NOT LIKE '%gurus%'
   --  ),
   --  UniqueWithToEmails AS (
   --      SELECT 
   --          ut.*,
   --          fe.raw_to_emails AS flattened_raw_to_emails,
   --          fe.cleaned_email AS flattened_cleaned_email
   --      FROM UniqueTicketsWithRequesterLL ut
   --      LEFT OUTER JOIN FlattenedEmail fe
   --          ON ut.ticket_guid = fe.ticket_guid
   --  )
   --  SELECT DISTINCT 
   --      hash(concat(uwt.TICKETS_KEY, CREATED_AT)) AS LEAD_COMMUNICATION_KEY,
   --      to_timestamp(CREATED_AT) AS COMMUNICATION_DTM_UTC,
   --      CONVERT_TIMEZONE('UTC', 'America/Chicago', COMMUNICATION_DTM_UTC) AS COMMUNICATION_DTM_CST,
   --      hash(coalesce(SenderLeadLeasingPhone, ReceiverLeadLeasing.PRIMARY_CONTACT_PHONE__C)) AS Lead_Key,
   --      concat(
   --          INITCAP(SPLIT_PART(coalesce(SenderLeadLeasingNAME, ReceiverLeadLeasing.name), ' ', 1)),
   --          ' ',
   --          INITCAP(SPLIT_PART(coalesce(SenderLeadLeasingNAME, ReceiverLeadLeasing.name), ' ', -1))
   --      ) AS Primary_Lead_Name, 
   --      'FreshDesk' AS SOURCE,
   --      'Email' AS COMMUNICATION_TYPE,
   --      case when SenderLeadLeasingNAME is not null then 'Inbound' else 'Outbound' end as COMMUNICATION_DIRECTION,
        
        
   --      --case when SenderLeadLeasingNAME is not null then SenderLeadLeasingPhone else ReceiverLeadLeasing.PRIMARY_CONTACT_PHONE__C end as ContactPhone,
        

   --      case when SenderLeadLeasingNAME is not null then
   --          INITCAP(SPLIT_PART(SenderLeadLeasingNAME, ' ', 1)) 
   --      end
   --      AS SENDER_FIRST_NAME,

   --      case when SenderLeadLeasingNAME is not null then
   --           INITCAP(SPLIT_PART(SenderLeadLeasingNAME, ' ', -1))
   --          end
   --      AS SENDER_last_NAME,


   --      case when SenderLeadLeasingNAME is not null then
   --          SenderLeadLeasingphone

   --          end
   --      AS SENDER_PHONE_NUMBER,

   --      case when SenderLeadLeasingNAME is not null then
   --           SenderLeadLeasingEMail
   --          end
   --       AS SENDER_EMAIL_ADDRESS,
   --      NULL AS SENDER_CC_EMAIL_ADDRESS,
   --      NULL AS SENDER_BCC_EMAIL_ADDRESS,

   --      case when ReceiverLeadLeasing.name is not null then
   --           INITCAP(SPLIT_PART(ReceiverLeadLeasing.name, ' ', 1))
   --          end
   --       AS RECEIVER_FIRST_NAME,

   --      case when ReceiverLeadLeasing.name is not null then
   --          INITCAP(SPLIT_PART(ReceiverLeadLeasing.name, ' ', -1))
   --          end
   --       AS RECEIVER_LAST_NAME,
   --               case when ReceiverLeadLeasing.name is not null then
   --          ReceiverLeadLeasing.PRIMARY_CONTACT_PHONE__C
   --          end
   --       AS RECEIVER_PHONE_NUMBER,
   --               case when ReceiverLeadLeasing.name is not null then
   --            ReceiverLeadLeasing.PRIMARY_CONTACT_EMAIL__C
   --          end
   --       AS RECEIVER_EMAIL_ADDRESS,
   --      TRIM(REPLY_CC_EMAILS, '[]"') AS RECEIVER_CC_EMAIL_ADDRESS,
   --      NULL AS RECEIVER_BCC_EMAIL_ADDRESS,
   --      Subject AS MESSAGE_SUBJECT,
   --      NULL AS MESSAGE_CONTENT,
   --      NULL AS CALL_CAMPAIGN_TYPE,
   --      CAST(Status AS VARCHAR) AS CALL_DISPOSITION,
   --      NULL AS CALL_DURATION,
   --      NULL AS CALL_GROUP,
   --      Type AS CALL_TYPE,
   --      NULL AS CALL_IVR_PATH,
   --      TRIM(TO_EMAILS, '[]"') AS KAIROS_DEPARTMENT,
   --      SUPPORT_EMAIL AS SUPPORT_EMAIL_ADDRESS,
   --      NULL AS AGENT_NAME,
   --      NULL AS AGENT_EMAIL_ADDRESS,
   --      CREATED_AT AS RELATED_INTERACTION_START_DTM,
   --      CREATED_AT AS RELATED_INTERACTION_END_DTM,
   --      NULL AS RELATED_INTERACTION_FIRST_RESPONSE_DTM,
   --      NULL AS RELATED_INTERACTION_RESOLVE_DTM

   --  FROM UniqueWithToEmails uwt
   --  LEFT JOIN DedupedLeasing ReceiverLeadLeasing
   --      ON uwt.flattened_cleaned_email = ReceiverLeadLeasing.PRIMARY_CONTACT_EMAIL__C
   --    --  and LOWER(TRIM(f.value::STRING)) NOT LIKE '%kairos%'
   --      --     AND LOWER(TRIM(f.value::STRING)) NOT LIKE '%gurus%'
   --  WHERE uwt.source IN ('10', '1') 







   -- UNION

    -- SalesForce Communication Log - SMS
    -- Branch 2
    -- All Outbound. Sender is Kairos Living, Leasing@kairosliving.com
    -- select * from (
       SELECT DISTINCT 
        hash(concat('SMS', ifnull(l.to_address__c, ' '), ifnull(TIMESTAMP__C, ' '), ifnull(SMS_MESSAGE_CONTENT__C, ' '))) AS LEAD_COMMUNICATION_KEY,
        l.TIMESTAMP__C AS COMMUNICATION_DTM_UTC,
        CONVERT_TIMEZONE('UTC', 'America/Chicago', l.TIMESTAMP__C) AS COMMUNICATION_DTM_CST,
        
        HASH(ToAddressPhone.PHONE_NUMBER) AS LEAD_KEY,
        -- Correct Number 4783427395
        --ToAddressPhone.PHONE_NUMBER temphone,ToAddressPhone.leadname tempname,
        --to_address__C, from_address__C,
        
        -- concat(
        --     INITCAP(SPLIT_PART(ToAddressPhone.leadname, ' ', 1)),
        --     ' ',
        --     INITCAP(SPLIT_PART(ToAddressPhone.leadname, ' ', -1))
        --     )
        --  AS Primary_Lead_Name,


        case when coalesce(ToAddressEmail.leadname,ToAddressPhone.leadname) is null then cast(to_address__C as varchar) 
        else
            concat( INITCAP(SPLIT_PART(coalesce(ToAddressEmail.leadname,ToAddressPhone.leadname), ' ', 1)), 
                    ' ', 
                    INITCAP(SPLIT_PART(coalesce(ToAddressEmail.leadname,ToAddressPhone.leadname), ' ', -1)))
        end as Primary_lead_name,
         
        'SalesForce' AS SOURCE,
        'SMS' AS COMMUNICATION_TYPE,
        'Outbound' AS COMMUNICATION_DIRECTION,
        'Kairos' AS SENDER_FIRST_NAME,
        'Living' AS SENDER_LAST_NAME,
        from_address__C AS SENDER_PHONE_NUMBER,
        'leasing@kairosliving.com' AS SENDER_EMAIL_ADDRESS,
        CAST(NULL AS VARCHAR) AS SENDER_CC_EMAIL_ADDRESS,
        CAST(NULL AS VARCHAR) AS SENDER_BCC_EMAIL_ADDRESS,
        
        coalesce(ToAddressPhone.FIRST_NAME, ToAddressEmail.FIRST_NAME) AS RECEIVER_FIRST_NAME,
        coalesce(ToAddressPhone.LAST_NAME, ToAddressEmail.LAST_NAME) AS RECEIVER_LAST_NAME,
        ifnull(ToAddressPhone.phone_number,cast(to_address__C as varchar))  AS RECEIVER_PHONE_NUMBER,
        coalesce(ToAddressPhone.EMAIL_ADDRESS, ToAddressEmail.EMAIL_ADDRESS) AS RECEIVER_EMAIL_ADDRESS,
        CAST(NULL AS VARCHAR) AS RECEIVER_CC_EMAIL_ADDRESS,
        CAST(NULL AS VARCHAR) AS RECEIVER_BCC_EMAIL_ADDRESS,
        CAST(l.Email_subject__C AS VARCHAR) AS MESSAGE_SUBJECT,
        CAST(COALESCE(l.Email_message_content__C, l.SMS_MESSAGE_CONTENT__C) AS VARCHAR) AS MESSAGE_CONTENT,
        CAST(NULL AS VARCHAR) AS CALL_CAMPAIGN_TYPE,
        CAST(NULL AS VARCHAR) AS CALL_DISPOSITION,
        CAST(NULL AS VARCHAR) AS CALL_DURATION,
        CAST('derived' AS VARCHAR) AS CALL_GROUP,
        CAST(l.TRIGGERING_EVENT__C AS VARCHAR) AS CALL_TYPE,
        CAST(NULL AS VARCHAR) AS CALL_IVR_PATH,
        CAST('Leasing' AS VARCHAR) AS KAIROS_DEPARTMENT,
        CAST(NULL AS VARCHAR) AS SUPPORT_EMAIL_ADDRESS,
        CAST(NULL AS VARCHAR) AS AGENT_NAME,
        CAST(NULL AS VARCHAR) AS AGENT_EMAIL_ADDRESS,
        l.TIMESTAMP__C AS RELATED_INTERACTION_START_DTM,
        l.TIMESTAMP__C AS RELATED_INTERACTION_END_DTM,
        NULL AS RELATED_INTERACTION_FIRST_RESPONSE_DTM,
        NULL AS RELATED_INTERACTION_RESOLVE_DTM
        --select *
    FROM SALESFORCE.EMAIL_SMS_COMMUNICATION_LOG l --where from_address__C like'%4783427395%' or to_Address__C like '%4783427395%'
    --
    -- On ToAddressEmail
    LEFT OUTER JOIN (
        SELECT name AS leadname, street, id,
            INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
            INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
            PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
            PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS
        FROM salesforce.lead_Leasing
        WHERE IS_CURRENT = TRUE 
        QUALIFY ROW_NUMBER() OVER (PARTITION BY PRIMARY_CONTACT_EMAIL__C ORDER BY PRIMARY_CONTACT_EMAIL__C, street) = 1
    ) ToAddressEmail ON REGEXP_SUBSTR(TO_ADDRESS__C, '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}') = ToAddressEmail.EMAIL_ADDRESS
    --
    -- ToAddressPhone
    LEFT OUTER JOIN (
        SELECT name AS leadname, street, id,
            INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
            INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
            PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
            PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS
        FROM salesforce.lead_Leasing
        WHERE IS_CURRENT = TRUE 
        QUALIFY ROW_NUMBER() OVER (PARTITION BY PRIMARY_CONTACT_PHONE__C ORDER BY PRIMARY_CONTACT_PHONE__C, street) = 1
    ) ToAddressPhone ON TO_ADDRESS__C = ToAddressPhone.PHONE_NUMBER
    WHERE l.communicationtype__c LIKE '%SMS%' and TO_ADDRESS__C is not null

    
    UNION

    -- SalesForce Communication Log - Emails
    -- Branch 3
    -- 
SELECT DISTINCT
        hash(CONCAT('Email', ifnull(l.to_address__c, ' '), ifnull(l.from_address__c, ' '), ifnull(TIMESTAMP__C, ' '), 
            ifnull(FromAddress.ID, ' '), ifnull(FromAddress.email_address, ' '), ifnull(l.Email_subject__C, ' '), ifnull(l.email_message_content__c, ' '))) AS LEAD_COMMUNICATION_KEY,
        l.TIMESTAMP__C AS COMMUNICATION_DTM_UTC,
        CONVERT_TIMEZONE('UTC', 'America/Chicago', l.TIMESTAMP__C) AS COMMUNICATION_DTM_CST,
        HASH(coalesce(FromAddress.LEADNAME,ToAddress.leadname)) AS LEAD_KEY,
       -- from_address__C, to_address__C,
        
        case when coalesce(ToAddress.leadname,ToAddress.leadname) is null then cast(to_address__C as varchar) 
        else
            concat( INITCAP(SPLIT_PART(coalesce(ToAddress.leadname,ToAddress.leadname), ' ', 1)), 
                    ' ', 
                    INITCAP(SPLIT_PART(coalesce(ToAddress.leadname,ToAddress.leadname), ' ', -1)))
        end as Primary_lead_name,


        
        -- CASE WHEN FromAddress.leadname IS NOT NULL THEN 
        --     CONCAT(INITCAP(SPLIT_PART(coalesce(FromAddress.LEADNAME,ToAddress.leadname), ' ', 1)), ' ', INITCAP(SPLIT_PART(coalesce(FromAddress.LEADNAME,ToAddress.leadname), ' ', -1)))
        -- END AS Primary_Lead_Name,
        
        'SalesForce' AS SOURCE,
        'Email' AS COMMUNICATION_TYPE,
        'Outbound' AS COMMUNICATION_DIRECTION,
        'Kairos' AS SENDER_FIRST_NAME,
        'Living' AS SENDER_LAST_NAME,
        null AS SENDER_PHONE_NUMBER,
        null AS SENDER_EMAIL_ADDRESS,
        CAST(NULL AS VARCHAR) AS SENDER_CC_EMAIL_ADDRESS,
        CAST(NULL AS VARCHAR) AS SENDER_BCC_EMAIL_ADDRESS,
        ToAddress.first_name AS RECEIVER_FIRST_NAME,
        ToAddress.last_name AS RECEIVER_LAST_NAME,
        ToAddress.PHONE_NUMBER AS RECEIVER_PHONE_NUMBER,
        
        ifnull(ToAddress.EMAIL_ADDRESS, to_address__C) AS RECEIVER_EMAIL_ADDRESS,
        CAST(NULL AS VARCHAR) AS RECEIVER_CC_EMAIL_ADDRESS,
        
        CAST(NULL AS VARCHAR) AS RECEIVER_BCC_EMAIL_ADDRESS,
        CAST(l.Email_subject__C AS VARCHAR) AS MESSAGE_SUBJECT,
        CAST(l.email_message_content__c AS VARCHAR) AS MESSAGE_CONTENT,
        CAST(NULL AS VARCHAR) AS CALL_CAMPAIGN_TYPE,
        CAST(NULL AS VARCHAR) AS CALL_DISPOSITION,
        CAST(NULL AS VARCHAR) AS CALL_DURATION,
        CAST('derived' AS VARCHAR) AS CALL_GROUP,
        CAST(l.TRIGGERING_EVENT__C AS VARCHAR) AS CALL_TYPE,
        CAST(NULL AS VARCHAR) AS CALL_IVR_PATH,
        CAST('Leasing' AS VARCHAR) AS KAIROS_DEPARTMENT,
        CAST(NULL AS VARCHAR) AS SUPPORT_EMAIL_ADDRESS,
        CAST(NULL AS VARCHAR) AS AGENT_NAME,
        CAST(NULL AS VARCHAR) AS AGENT_EMAIL_ADDRESS,
        l.TIMESTAMP__C AS RELATED_INTERACTION_START_DTM,
        l.TIMESTAMP__C AS RELATED_INTERACTION_END_DTM,
        NULL AS RELATED_INTERACTION_FIRST_RESPONSE_DTM,
        NULL AS RELATED_INTERACTION_RESOLVE_DTM
        --select * 
    FROM SALESFORCE.EMAIL_SMS_COMMUNICATION_LOG l
    --
    -- on From Address
    LEFT OUTER JOIN (
        SELECT name AS leadname, street, id,
            INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
            INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
            PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
            PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS
        FROM salesforce.lead_Leasing
        WHERE IS_CURRENT = TRUE 
        QUALIFY ROW_NUMBER() OVER (PARTITION BY PRIMARY_CONTACT_EMAIL__C ORDER BY PRIMARY_CONTACT_EMAIL__C, street) = 1
    ) FromAddress ON FROM_ADDRESS__C = FromAddress.EMAIL_ADDRESS

    --
    -- on To Address
    LEFT OUTER JOIN (
        SELECT name AS leadname, street, id,
            INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
            INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
            PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
            PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS
        FROM salesforce.lead_Leasing
        WHERE IS_CURRENT = TRUE 
        QUALIFY ROW_NUMBER() OVER (PARTITION BY PRIMARY_CONTACT_EMAIL__C ORDER BY PRIMARY_CONTACT_EMAIL__C, street) = 1
    ) ToAddress ON To_ADDRESS__C = ToAddress.EMAIL_ADDRESS
    
    WHERE l.is_current = TRUE AND LEFT(l.communicationtype__c, 5) = 'Email' and TO_ADDRESS__C is not null
   -- ) where primary_lead_name = 'Nakeshia Uzzi'

    UNION

    -- InContact
    -- Branch 4
    -- fromaddr is sometimes null making  FromAddressPhone.* all null
SELECT DISTINCT
        hash(concat(i.INCONTACT_COMPLETED_KEY, i.CONTACTID, contactstart)) AS LEAD_COMMUNICATION_KEY,
        contactstart AS COMMUNICATION_DTM_UTC,
        CONVERT_TIMEZONE('UTC', 'America/Chicago', contactstart) AS COMMUNICATION_DTM_CST,
        hash(case when right(skillname,2) = 'OB' then ifnull(ToAddrPhone.phone_number,toaddr)  else  FromAddressPhone.phone_number end) AS LEAD_KEY,
        case when coalesce(FromAddressPhone.leadname,ToAddrPhone.leadname) is null then cast(toaddr as varchar) 
        else
            concat(INITCAP(SPLIT_PART(coalesce(FromAddressPhone.leadname,ToAddrPhone.leadname), ' ', 1)), 
                ' ', 
                INITCAP(SPLIT_PART(coalesce(FromAddressPhone.leadname,ToAddrPhone.leadname), ' ', -1)))
        end as Primary_lead_name,
        CAST('InContact' AS VARCHAR) AS SOURCE,
        CAST(CASE WHEN mediatypename = 'Call' THEN 'Call' ELSE 'Text' END AS VARCHAR) AS COMMUNICATION_TYPE,
        -- CASE WHEN fromaddr IN ('3123243485', '5126310126', '7085819230', '8476168202', '8722492201', '8722981526') 
        --     THEN 'Outbound' ELSE 'Inbound' END AS COMMUNICATION_DIRECTION,
        case when right(skillname,2) = 'OB' then 'Outbound' else 'Inbound' end as COMMUNICATION_DIRECTION,
        -- fromaddr, toaddr, FromAddressPhone.*,ToAddrPhone.*,  
        CASE WHEN COMMUNICATION_DIRECTION = 'Inbound' THEN FromAddressPhone.First_Name ELSE AgentFirstName END AS SENDER_FIRST_NAME,
        CASE WHEN COMMUNICATION_DIRECTION = 'Inbound' THEN FromAddressPhone.last_Name ELSE agentLastname END AS SENDER_LAST_NAME,
        CASE WHEN COMMUNICATION_DIRECTION = 'Inbound' THEN ifnull(FromAddressPhone.phone_number,cast(fromaddr as varchar)) ELSE null END AS SENDER_PHONE_NUMBER,
        CASE WHEN COMMUNICATION_DIRECTION = 'Inbound' THEN FromAddressPhone.EMAIL_Address ELSE AGENTEMAIL END AS SENDER_EMAIL_ADDRESS,
        NULL AS SENDER_CC_EMAIL_ADDRESS,
        CAST(NULL AS VARCHAR) AS SENDER_BCC_EMAIL_ADDRESS,
       --names.*,
        CASE WHEN COMMUNICATION_DIRECTION = 'Inbound' THEN AgentFirstName ELSE ToAddrPhone.first_name END AS RECEIVER_FIRST_NAME,
        CASE WHEN COMMUNICATION_DIRECTION = 'Inbound' THEN agentLastname ELSE ToAddrPhone.last_name END AS RECEIVER_LAST_NAME,
        CASE WHEN COMMUNICATION_DIRECTION = 'Inbound' THEN null ELSE ifnull(ToAddrPhone.phone_number,cast(toaddr as varchar)) END AS RECEIVER_PHONE_NUMBER,
        CASE WHEN COMMUNICATION_DIRECTION = 'Inbound' THEN AGENTEMAIL ELSE ToAddrPhone.email_address END AS RECEIVER_EMAIL_ADDRESS,
        CAST(NULL AS VARCHAR) AS RECEIVER_CC_EMAIL_ADDRESS,
        CAST(NULL AS VARCHAR) AS RECEIVER_BCC_EMAIL_ADDRESS,
        CAST(SkillName AS VARCHAR) AS MESSAGE_SUBJECT,
        CAST(Dispositionnotes AS VARCHAR) AS MESSAGE_CONTENT,
        CAST(NULL AS VARCHAR) AS CALL_CAMPAIGN_TYPE,
        CAST(CASE
            WHEN primarydispositionid = '10540' THEN 'Billing Questions'
            WHEN primarydispositionid = '10541' THEN 'Maintenance Concerns'
            WHEN primarydispositionid = '10542' THEN 'Leasing Concerns'
            WHEN primarydispositionid = '10543' THEN 'Renewal Questions'
            WHEN primarydispositionid = '10544' THEN 'HCV Ledger Inquiry'
            WHEN primarydispositionid = '10545' THEN 'Wrong Number'
            WHEN primarydispositionid = '10546' THEN 'Disconnected Number'
            WHEN primarydispositionid = '10547' THEN 'Resident Hung Up'
            WHEN primarydispositionid = '10548' THEN 'Call Back Requested'
            WHEN primarydispositionid = '10549' THEN 'RI Questions'
            WHEN primarydispositionid = '10550' THEN 'Utility Disputes'
            WHEN primarydispositionid = '1073741929' THEN 'Billing Question Resolved'
            WHEN primarydispositionid = '1073741930' THEN 'Service Request Not In Scope'
            WHEN primarydispositionid = '1073741931' THEN 'Service Request Accepted'
            WHEN primarydispositionid = '1073741932' THEN 'Billing Question Escalated'
            WHEN primarydispositionid = '1073741933' THEN 'Eviction Questions Answered'
            WHEN primarydispositionid = '1073741934' THEN 'Rent Paid Over the Phone'
            WHEN primarydispositionid = '1073741935' THEN 'Unsuccessful Rent Payment'
            WHEN primarydispositionid = '1073741936' THEN 'Move In Questions Answered'
            WHEN primarydispositionid = '1073741937' THEN 'Move Out Questions Answered'
            WHEN primarydispositionid = '1073741938' THEN 'Left Voicemail'
            WHEN primarydispositionid = '1073741939' THEN 'Unable to Leave Voicemail'
            WHEN primarydispositionid = '1073741940' THEN 'Promise to Pay'
            WHEN primarydispositionid = '1073741941' THEN 'No Payment Expected'
            WHEN primarydispositionid = '1073741942' THEN 'Work Order Follow Up'
            WHEN primarydispositionid = '1073741943' THEN 'Work Order Issues / Escalations Needed'
            WHEN primarydispositionid = '1073741944' THEN 'Work Order Complete'
            WHEN primarydispositionid = '1073741945' THEN 'Critical Move In Issues / Escalations Needed'
            WHEN primarydispositionid = '1073741946' THEN 'Move Out Issues / Escalations Needed'
            WHEN primarydispositionid = '1073741947' THEN 'Interested in Renewal'
            WHEN primarydispositionid = '1073741948' THEN 'Not Interested in Renewal'
            WHEN primarydispositionid = '1073741949' THEN 'Renewal Issues / Escalations Needed'
            WHEN primarydispositionid = '1073741950' THEN 'Listing Information Given'
            WHEN primarydispositionid = '1073741951' THEN 'Transferred to Third Party'
            WHEN primarydispositionid = '1073741952' THEN 'Showing Process Explained'
            WHEN primarydispositionid = '1073741953' THEN 'Application Questions Answered'
            WHEN primarydispositionid = '1073741954' THEN 'Documents Will Be Emailed'
            WHEN primarydispositionid = '1073741955' THEN 'Lease Signed'
            WHEN primarydispositionid = '1073741956' THEN 'Renewal Signed'
            WHEN primarydispositionid = '1073741957' THEN 'Lease Questions Answered'
            WHEN primarydispositionid = '1073741958' THEN 'Lease Issues / Escalations Needed'
            WHEN primarydispositionid = '1073741959' THEN 'Showing Issue Reported'
            WHEN primarydispositionid = '1073741960' THEN 'Showing Successful Wants to Apply'
            WHEN primarydispositionid = '1073741961' THEN 'Showing Successful Not Interested'
            WHEN primarydispositionid = '11569' THEN 'Invoicing - Answered'
            WHEN primarydispositionid = '11570' THEN 'Invoicing - Pending'
            WHEN primarydispositionid = '11571' THEN 'VendorCafe Inquiry'
            WHEN primarydispositionid = '11572' THEN 'Follow Up / Feedback'
            WHEN primarydispositionid = '11573' THEN 'Relationship Call'
            WHEN primarydispositionid = '11574' THEN 'Onboarding Questions'
            WHEN primarydispositionid = '11575' THEN 'Onboarding Follow Up'
            WHEN primarydispositionid = '12104' THEN 'Insurance Agent Check'
            WHEN primarydispositionid = '7318' THEN 'Negotiated Price'
            WHEN primarydispositionid = '7585' THEN 'Seller Received Offer'
            WHEN primarydispositionid = '7586' THEN 'Seller Response Pending'
            WHEN primarydispositionid = '7587' THEN 'Broker Contact Requested'
            WHEN primarydispositionid = '7588' THEN 'Seller Counteroffer Active'
            WHEN primarydispositionid = '7589' THEN 'Buyer Counteroffer Active'
            WHEN primarydispositionid = '7590' THEN 'Accepted Offer'
            WHEN primarydispositionid = '7591' THEN 'New Lead'
            WHEN primarydispositionid = '7592' THEN 'Pre-Offer Question'
            WHEN primarydispositionid = '7593' THEN 'Offer Negotiation'
            WHEN primarydispositionid = '7594' THEN 'Offer Acceptance'
            WHEN primarydispositionid = '7595' THEN 'Offer Question'
            WHEN primarydispositionid = '7596' THEN 'Under Contract Question'
            WHEN primarydispositionid = '7597' THEN 'Inspection Question'
            WHEN primarydispositionid = '7598' THEN 'Closing Question'
            WHEN primarydispositionid = '7599' THEN 'Closing Cost Question'
            WHEN primarydispositionid = '7600' THEN 'Request to Follow Up'
            WHEN primarydispositionid = '7601' THEN 'Request to Delay Process'
            WHEN primarydispositionid = '7602' THEN 'Current Tenant Discussion'
            WHEN primarydispositionid = '7603' THEN 'Inspection Rescheduling'
            WHEN primarydispositionid = '7604' THEN 'Repair Credit Question'
            WHEN primarydispositionid = '7605' THEN 'Repair Credit Negotiation'
            WHEN primarydispositionid = '7606' THEN 'Accept Repair Credit'
            WHEN primarydispositionid = '7607' THEN 'Decline Repair Credit'
            WHEN primarydispositionid = '7608' THEN 'Contract Termination'
            WHEN primarydispositionid = '7628' THEN 'Do Not Call'
            WHEN primarydispositionid = '7629' THEN 'Offer Rejection'
            WHEN primarydispositionid = '7630' THEN 'Request To Renew Offer'
            WHEN primarydispositionid = '7631' THEN 'Request To Follow Up – Specific Date'
            WHEN primarydispositionid = '7632' THEN 'Request To Follow Up – No Date'
            WHEN primarydispositionid = '9703' THEN 'Answered, Not Interested'
            WHEN primarydispositionid = '9704' THEN 'Answered, Interested'
            WHEN primarydispositionid = '9705' THEN 'Answered, New Contact Provided'
            WHEN primarydispositionid = '9800' THEN 'Initial Rehab Questions Resolved'
            WHEN primarydispositionid = '9801' THEN 'Turnover Question Resolved'
            WHEN primarydispositionid = '9802' THEN 'New Build Question Resolved'
            WHEN primarydispositionid = '9803' THEN 'Bid or Estimate Question Resolved'
            WHEN primarydispositionid = '9804' THEN 'Rently Question Resolved'
            WHEN primarydispositionid = '9805' THEN 'Transferred Internally'
            WHEN primarydispositionid = '9964' THEN 'Unable to Gain Access'
            WHEN primarydispositionid = '9965' THEN 'Will Not Qualify'
            WHEN primarydispositionid = '9966' THEN 'Lease Execution Call'
            WHEN primarydispositionid = '9967' THEN 'Guarantor Requested'
            WHEN primarydispositionid = '9968' THEN 'Verification of Employment'
            WHEN primarydispositionid = '9969' THEN 'Sent Rently Showing Link'
            WHEN primarydispositionid = '9970' THEN 'Requested Cancellation'
            WHEN primarydispositionid = '9971' THEN 'Jetty/Rhino Questions Answered'
            WHEN primarydispositionid = '9972' THEN 'Utility Questions Answered'
            WHEN primarydispositionid = '9973' THEN 'Renters Insurance Questions Answered'
            WHEN primarydispositionid = '9974' THEN 'Payment Made Over Phone'
            WHEN primarydispositionid = '9975' THEN 'Work Order Created'
            WHEN primarydispositionid = '9976' THEN 'Renewal Questions Answered'
            WHEN primarydispositionid = '9977' THEN 'Short Term Lease Requested'
            WHEN primarydispositionid = '9978' THEN 'Lease Generation/Resident Portal Issues'
            WHEN primarydispositionid = '9979' THEN 'Lease Adjustment Needed'
            WHEN primarydispositionid = '9980' THEN 'Rent Negotiation'
            WHEN primarydispositionid = '9981' THEN 'HCV Questions Answered'
            WHEN primarydispositionid = '9982' THEN 'RFTA Packet Requested'
            WHEN primarydispositionid = '9983' THEN 'Future Resident Outreach'
            WHEN primarydispositionid = '9984' THEN 'Housing Authority Outreach'
            WHEN primarydispositionid = '9985' THEN 'Inspection Follow Up'
            WHEN primarydispositionid = '9986' THEN 'Missing HAP Payment'
            WHEN primarydispositionid = '9988' THEN 'Request for Payment'
            ELSE 'None'
        END AS VARCHAR) AS CALL_DISPOSITION,
        CAST(NULL AS VARCHAR) AS CALL_DURATION,
        CAST(NULL AS VARCHAR) AS CALL_GROUP,
        CAST(Skillname AS VARCHAR) AS CALL_TYPE,
        CAST(NULL AS VARCHAR) AS CALL_IVR_PATH,
        CAST(I.Teamname AS VARCHAR) AS KAIROS_DEPARTMENT,
        CAST(NULL AS VARCHAR) AS SUPPORT_EMAIL_ADDRESS,
        CAST(COALESCE(I.TEAMNAME, POINTOFCONTACTNAME) AS VARCHAR) AS AGENT_NAME,
        CAST(NULL AS VARCHAR) AS AGENT_EMAIL_ADDRESS,
        CAST(contactstart AS VARCHAR) AS RELATED_INTERACTION_START_DTM,
        CAST(contactstart AS VARCHAR) AS RELATED_INTERACTION_END_DTM,
        CAST(NULL AS VARCHAR) AS RELATED_INTERACTION_FIRST_RESPONSE_DTM,
        CAST(NULL AS VARCHAR) AS RELATED_INTERACTION_RESOLVE_DTM
        -- select   CASE WHEN fromaddr IN ('3123243485', '5126310126', '7085819230', '8476168202', '8722492201', '8722981526') THEN 'Outbound' ELSE 'Inbound' END AS COMMUNICATION_DIRECTION, firstname, lastname,  FromAddressPhone.*,ToAddrPhone.*,  names.*
        -- select *
    FROM RAW_INCONTACT.INCONTACT_COMPLETED I --where  fromaddr = toaddr
    --
    -- Get Agent Info
    LEFT OUTER JOIN (
        SELECT agentid, firstname AgentFirstName, lastname AgentLastName, emailaddress AgentEMail
        FROM RAW_INCONTACT.AGENTS
    ) A ON A.agentid = I.agentid
    --
    -- On fromaddr
    LEFT OUTER JOIN (
        SELECT name AS leadname, street, id,
            INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
            INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
            PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
            PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS
        FROM salesforce.lead_Leasing
        WHERE IS_CURRENT = TRUE 
        QUALIFY ROW_NUMBER() OVER (PARTITION BY PRIMARY_CONTACT_PHONE__C ORDER BY PRIMARY_CONTACT_PHONE__C, street) = 1
    ) FromAddressPhone ON FromAddressPhone.PHONE_NUMBER = fromaddr
    --
    -- on ToAddr

    LEFT OUTER JOIN (
        SELECT name AS leadname, street, id,
            INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
            INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
            PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
            PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS
        FROM salesforce.lead_Leasing
        WHERE IS_CURRENT = TRUE 
        QUALIFY ROW_NUMBER() OVER (PARTITION BY PRIMARY_CONTACT_PHONE__C ORDER BY PRIMARY_CONTACT_PHONE__C, street) = 1
    ) ToAddrPhone ON ToAddrPhone.PHONE_NUMBER = toaddr
    where toaddr is not null
--and sender_first_name ='Haley'


    UNION

    -- Five9 Most Fields
    -- Branch 5
    -- check for try_to_Datetime 48905
     SELECT DISTINCT 

        hash(concat(ifnull(call_ID, ' '), ifnull(Timestamp, ' '), ifnull(DNIS, ' '), ifnull(ANI, ' '))) AS LEAD_COMMUNICATION_KEY,
        CONVERT_TIMEZONE('America/Denver', 'UTC', to_timestamp(Timestamp)) AS COMMUNICATION_DTM_UTC,
        CONVERT_TIMEZONE('America/Denver', 'America/Chicago', to_timestamp(Timestamp)) AS COMMUNICATION_DTM_CST,
        -- CASE
        --     WHEN DNIS IN (SELECT DISTINCT PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER FROM salesforce.lead_Leasing) THEN hash(DNIS)
        --     WHEN ANI IN (SELECT DISTINCT PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER FROM salesforce.lead_Leasing) THEN hash(ANI)
        --     ELSE NULL
        -- END AS LEAD_KEY,

hash(coalesce(ANIPhoneNumber.phone_number, DNISPhoneNumber.phone_number, CustomerName.phone_number)) as Lead_Key,
        
        --Include Customer names that are actual names at the end as a last resort.
  
        ifnull( concat(
            INITCAP(SPLIT_PART(coalesce(ANIPhoneNumber.leadname, DNISPhoneNumber.leadname, CustomerName.leadname, customername.leadname,IFF(LEFT(CUSTOMER_NAME, 1) IN ('-','+','0','1','2','3','4','5','6','7','8','9'), NULL, CUSTOMER_NAME)), ' ', 1)),
            ' ',
            INITCAP(SPLIT_PART(coalesce(ANIPhoneNumber.leadname, DNISPhoneNumber.leadname, CustomerName.leadname, customername.leadname,IFF(LEFT(CUSTOMER_NAME, 1) IN ('-','+','0','1','2','3','4','5','6','7','8','9'), NULL, CUSTOMER_NAME)), ' ', -1))
        ), 
        case when  CALL_TYPE IN ('Inbound', 'Inbound Voicemail', '3rd party transfer') THEN ANI  Else DNIS end   
        )
        AS Primary_Lead_Name,
        
        'Five9' AS SOURCE,
        'Call' AS COMMUNICATION_TYPE,
        CASE
            WHEN CALL_TYPE IN ('Inbound', 'Inbound Voicemail', '3rd party transfer') THEN 'Inbound'
            WHEN CALL_TYPE IN ('Outbound', 'Manual', 'Outbound Voicemail', 'Queue Callback', '3rd party conference') THEN 'Outbound'
            ELSE CALL_TYPE
        END AS COMMUNICATION_DIRECTION,

        --coalesce(ANIPhoneNumber.leadname, DNISPhoneNumber.leadname,CustomerName.leadname,customer_name) as FullLEadName,DNIS,ANI,customer_name,
        --DNIS,ANI,customer_name,
        CASE
            WHEN CALL_TYPE IN ('Inbound', 'Inbound Voicemail', '3rd party transfer') THEN SPLIT_PART(ifnull(coalesce(ANIPhoneNumber.leadname, DNISPhoneNumber.leadname,CustomerName.leadname),customer_name), ' ', 1)
            WHEN CALL_TYPE IN ('Outbound', 'Manual', 'Outbound Voicemail', 'Queue Callback', '3rd party conference') THEN SPLIT_PART(AGENT_NAME, ' ', 1)
            ELSE NULL
        END AS SENDER_FIRST_NAME,

        
        CASE
            WHEN CALL_TYPE IN ('Inbound', 'Inbound Voicemail', '3rd party transfer') THEN SPLIT_PART(ifnull(coalesce(ANIPhoneNumber.leadname, DNISPhoneNumber.leadname,CustomerName.leadname),customer_name), ' ', 2)
            WHEN CALL_TYPE IN ('Outbound', 'Manual', 'Outbound Voicemail', 'Queue Callback', '3rd party conference') THEN SPLIT_PART(AGENT_NAME, ' ', 2)
            ELSE NULL
        END AS SENDER_LAST_NAME,
        
         case when communication_direction ='Inbound' then ANI else null END as  SENDER_PHONE_NUMBER,
         --coalesce(DNISPhoneNumber.phone_number,aniphonenumber.phone_number,customername.phone_number) as  SENDER_PHONE_NUMBER,
        
        --CAST(ANI AS VARCHAR) AS SENDER_PHONE_NUMBER,
        CASE
            WHEN CALL_TYPE IN ('Inbound', 'Inbound Voicemail', '3rd party transfer') THEN coalesce(ANIPhoneNumber.email_address, DNISPhoneNumber.email_address,CustomerName.email_address)
            WHEN CALL_TYPE IN ('Outbound', 'Manual', 'Outbound Voicemail', 'Queue Callback', '3rd party conference') THEN AGENT_EMAIL
            ELSE NULL
        END AS SENDER_EMAIL_ADDRESS,
        NULL AS SENDER_CC_EMAIL_ADDRESS,
        NULL AS SENDER_BCC_EMAIL_ADDRESS,
--DNIS,ANI,customer_name,
        CASE
            WHEN CALL_TYPE IN ('Inbound', 'Inbound Voicemail', '3rd party transfer') THEN SPLIT_PART(AGENT_NAME, ' ', 1)
            WHEN CALL_TYPE IN ('Outbound', 'Manual', 'Outbound Voicemail', 'Queue Callback', '3rd party conference') THEN SPLIT_PART(ifnull(CustomerName.leadname,customer_name), ' ', 1)
            ELSE NULL
        END AS RECEIVER_FIRST_NAME,
        CASE
            WHEN CALL_TYPE IN ('Inbound', 'Inbound Voicemail', '3rd party transfer') THEN SPLIT_PART(AGENT_NAME, ' ', 2)
            WHEN CALL_TYPE IN ('Outbound', 'Manual', 'Outbound Voicemail', 'Queue Callback', '3rd party conference') THEN SPLIT_PART(ifnull(CustomerName.leadname,customer_name), ' ', 2)
            ELSE NULL
        END AS RECEIVER_LAST_NAME,
        case when COMMUNICATION_DIRECTION ='Outbound' then DNIS  end   AS RECEIVER_PHONE_NUMBER,
        CASE
            WHEN CALL_TYPE IN ('Inbound', 'Inbound Voicemail', '3rd party transfer') THEN SPLIT_PART(AGENT_EMAIL, ' ', 1)
            WHEN CALL_TYPE IN ('Outbound', 'Manual', 'Outbound Voicemail', 'Queue Callback', '3rd party conference') THEN coalesce(ANIPhoneNumber.email_address, DNISPhoneNumber.email_address,CustomerName.email_address)
            ELSE NULL
        END AS RECEIVER_EMAIL_ADDRESS,
        NULL AS RECEIVER_CC_EMAIL_ADDRESS,
        NULL AS RECEIVER_BCC_EMAIL_ADDRESS,
        Disposition AS MESSAGE_SUBJECT,
        Notes AS MESSAGE_CONTENT,
        CAMPAIGN AS CALL_CAMPAIGN_TYPE,
        Disposition AS CALL_DISPOSITION,
        NULL AS CALL_DURATION,
        NULL AS CALL_GROUP,
        STUDIO_ROUTE_VALUE AS CALL_TYPE,
        IVR_PATH AS CALL_IVR_PATH,
        CAMPAIGN AS KAIROS_DEPARTMENT,
        AGENT_EMAIL AS SUPPORT_EMAIL_ADDRESS,
        AGENT_NAME AS AGENT_NAME,
        AGENT_EMAIL AS AGENT_EMAIL_ADDRESS,
        try_to_date(try_to_date(Timestamp)) AS RELATED_INTERACTION_START_DTM,
        try_to_date(Timestamp) AS RELATED_INTERACTION_END_DTM,
        NULL AS RELATED_INTERACTION_FIRST_RESPONSE_DTM,
        NULL AS RELATED_INTERACTION_RESOLVE_DTM

    FROM RAW_FIVE9_ETL.CALL_LOG_YESTERDAY_MOST_FIELDS Five9
    --
    -- On ANI Phone
    LEFT OUTER JOIN (
        SELECT DISTINCT name AS leadname, id,
            INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
            INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
            PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
            PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS
        FROM salesforce.lead_Leasing
        WHERE IS_CURRENT = TRUE 
        QUALIFY ROW_NUMBER() OVER (PARTITION BY PRIMARY_CONTACT_PHONE__C ORDER BY PRIMARY_CONTACT_PHONE__C, street) = 1
    ) ANIPhoneNumber ON trim(ANIPhoneNumber.PHONE_NUMBER) = trim(ANI)
        --
    -- On DNIS Phone
    LEFT OUTER JOIN (
        SELECT DISTINCT name AS leadname, id,
            INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
            INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
            PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
            PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS
        FROM salesforce.lead_Leasing
        WHERE IS_CURRENT = TRUE 
        QUALIFY ROW_NUMBER() OVER (PARTITION BY PRIMARY_CONTACT_PHONE__C ORDER BY PRIMARY_CONTACT_PHONE__C, street) = 1
    ) DNISPhoneNumber ON trim(DNISPhoneNumber.PHONE_NUMBER) = trim(DNIS)
    --
    -- On customer name
    LEFT OUTER JOIN (
        SELECT DISTINCT name AS leadname, id,
            INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
            INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
            PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
            PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS
        FROM salesforce.lead_Leasing
        WHERE IS_CURRENT = TRUE 
        QUALIFY ROW_NUMBER() OVER (PARTITION BY PRIMARY_CONTACT_EMAIL__C ORDER BY PRIMARY_CONTACT_EMAIL__C, street) = 1
    ) CustomerName ON 
    lower(trim(CustomerName.first_name)) = lower(trim(SPLIT_PART(customer_name, ' ', 1))) and
    lower(trim(CustomerName.last_name)) = lower(trim(SPLIT_PART(customer_name, ' ', 2)))

    
    WHERE call_type NOT IN ('Visual', 'Station', 'Internal', 'Test manual', '1')
        AND try_to_date(timestamp) IS NOT NULL
       -- and not (primary_lead_name is  null and communication_direction = 'Inbound' and  customer_name is  null and agent_name is  null)
       

    UNION

    -- Five9 Digital
    -- Branch 6
    --
    -- Five9 Digital
    -- Branch 6
    --
SELECT DISTINCT 
    hash(concat(SESSION_GUID, timestamp, coalesce(LeadPhoneInFromAddress.phone_number, LeadPhoneInToAddress.phone_number, CustomerLeadName.phone_number, EmailsInFromAddress.phone_number, EmailsInToAddress.phone_number))) AS LEAD_COMMUNICATION_KEY,
    CONVERT_TIMEZONE('America/Denver', 'UTC', to_timestamp(Timestamp)) AS COMMUNICATION_DTM_UTC,
    CONVERT_TIMEZONE('America/Denver', 'America/Chicago', to_timestamp(Timestamp)) AS COMMUNICATION_DTM_CST,
    hash(concat(coalesce(LeadPhoneInFromAddress.phone_number, LeadPhoneInToAddress.phone_number, CustomerLeadName.phone_number, EmailsInFromAddress.phone_number, EmailsInToAddress.phone_number))) AS Lead_Key,
    --from_address, to_address, customer_name,


    ifnull(concat(
        INITCAP(SPLIT_PART(
            coalesce(EmailsInFromAddress.leadname, EmailsInToAddress.leadname, LeadPhoneInToAddress.leadname, LeadPhoneInFromAddress.leadname, CustomerLeadName.leadname), ' ', 1)), 
        ' ', 
        INITCAP(SPLIT_PART(
            coalesce(EmailsInFromAddress.leadname, EmailsInToAddress.leadname, LeadPhoneInToAddress.leadname, LeadPhoneInFromAddress.leadname, CustomerLeadName.leadname), ' ', -1))
        ) , customer_name)
        
        
        AS Primary_Lead_Name,

            
           -- from_address, to_address,customer_name,
    'Five9' AS SOURCE,
    'SMS' AS COMMUNICATION_TYPE,
    
    --CASE WHEN right(campaign, 2) = 'IB' THEN 'Inbound' WHEN right(campaign, 2) = 'OB' THEN 'Outbound' ELSE campaign END AS COMMUNICATION_DIRECTION,
    CASE    
    WHEN (from_address like '%Leasing%' or from_address in ('Evictions Direct SMS OB','Kairos Main SMS OB','Maintenance Vendor SMS OB','Property Management SMS OB') ) THEN 'Outbound' 
    WHEN (to_address like '%Leasing%' or to_address in ('Evictions Direct IB', 'Evictions Direct SMS OB', 'Kairos Main IB','Property Management IB','Property Management SMS OB'))  THEN 'Inbound' 
    END AS COMMUNICATION_DIRECTION,

    
    CASE WHEN COMMUNICATION_DIRECTION = 'Inbound' THEN 
        SPLIT_PART(
            coalesce(EmailsInFromAddress.leadname, EmailsInToAddress.leadname, LeadPhoneInToAddress.leadname, LeadPhoneInFromAddress.leadname, CustomerLeadName.leadname), 
            ' ', 1) 
        ELSE SPLIT_PART(AGENT_NAME, ' ', 1) END AS SENDER_FIRST_NAME,
    CASE WHEN COMMUNICATION_DIRECTION = 'Inbound' THEN 
        SPLIT_PART(
            coalesce(EmailsInFromAddress.leadname, EmailsInToAddress.leadname, LeadPhoneInToAddress.leadname, LeadPhoneInFromAddress.leadname, CustomerLeadName.leadname), 
            ' ', 2) 
        ELSE SPLIT_PART(AGENT_NAME, ' ', 2) END AS SENDER_LAST_NAME,



  CASE WHEN COMMUNICATION_DIRECTION = 'Inbound' THEN 
        ifnull(coalesce(EmailsInFromAddress.phone_number, EmailsInToAddress.phone_number, LeadPhoneInToAddress.phone_number, LeadPhoneInFromAddress.phone_number, CustomerLeadName.phone_number),customer_name)
        else Agent END AS SENDER_PHONE_NUMBER,
    CASE WHEN COMMUNICATION_DIRECTION = 'Outbound' THEN agent ELSE 
        ifnull(coalesce(EmailsInFromAddress.email_address, EmailsInToAddress.email_address, LeadPhoneInToAddress.email_address, LeadPhoneInFromAddress.email_address, CustomerLeadName.email_address) ,from_address)
        END AS SENDER_EMAIL_ADDRESS,

        
    NULL AS SENDER_CC_EMAIL_ADDRESS,
    NULL AS SENDER_BCC_EMAIL_ADDRESS,
    CASE WHEN COMMUNICATION_DIRECTION = 'Inbound' THEN SPLIT_PART(AGENT_NAME, ' ', 1) ELSE 
        SPLIT_PART(
            coalesce(EmailsInFromAddress.leadname, EmailsInToAddress.leadname, LeadPhoneInToAddress.leadname, LeadPhoneInFromAddress.leadname, CustomerLeadName.leadname), 
            ' ', 1) 
        END AS RECEIVER_FIRST_NAME,
    CASE WHEN COMMUNICATION_DIRECTION = 'Inbound' THEN SPLIT_PART(AGENT_NAME, ' ', 2) ELSE 
        SPLIT_PART(
            coalesce(EmailsInFromAddress.leadname, EmailsInToAddress.leadname, LeadPhoneInToAddress.leadname, LeadPhoneInFromAddress.leadname, CustomerLeadName.leadname), 
            ' ', 2) 
        END AS RECEIVER_LAST_NAME,
        
    CASE WHEN COMMUNICATION_DIRECTION = 'Outbound' THEN 
        ifnull(coalesce(EmailsInFromAddress.phone_number, EmailsInToAddress.phone_number, LeadPhoneInToAddress.phone_number, LeadPhoneInFromAddress.phone_number, CustomerLeadName.phone_number),customer_name)
        else Agent END AS RECEIVER_PHONE_NUMBER,
    CASE WHEN COMMUNICATION_DIRECTION = 'Inbound' THEN agent ELSE 
        ifnull(coalesce(EmailsInFromAddress.email_address, EmailsInToAddress.email_address, LeadPhoneInToAddress.email_address, LeadPhoneInFromAddress.email_address, CustomerLeadName.email_address) ,to_address)
        END AS RECEIVER_EMAIL_ADDRESS,
        
    NULL AS RECEIVER_CC_EMAIL_ADDRESS,
    NULL AS RECEIVER_BCC_EMAIL_ADDRESS,
    NULL AS MESSAGE_SUBJECT,
    chat_question AS MESSAGE_CONTENT,
    CAMPAIGN AS CALL_CAMPAIGN_TYPE,
    Disposition AS CALL_DISPOSITION,
    INTERACTION_TIME AS CALL_DURATION,
    NULL AS CALL_GROUP,
    NULL AS CALL_TYPE,
    NULL AS CALL_IVR_PATH,
    SPLIT_PART(campaign, ' ', 1) AS KAIROS_DEPARTMENT,
    NULL AS SUPPORT_EMAIL_ADDRESS,
    AGENT_NAME AS AGENT_NAME,
    NULL AS AGENT_EMAIL_ADDRESS,
    try_to_date(Timestamp) AS RELATED_INTERACTION_START_DTM,
    try_to_date(Timestamp) AS RELATED_INTERACTION_END_DTM,
    NULL AS RELATED_INTERACTION_FIRST_RESPONSE_DTM,
    NULL AS RELATED_INTERACTION_RESOLVE_DTM
    -- select *
FROM RAW_FIVE9_ETL.DIGITAL_CHANNEL_LOG_YESTERDAY --where  from_address ='teshiapearson@gmail.com'
LEFT OUTER JOIN (
    SELECT DISTINCT name AS leadname, id, INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME, INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME, PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER, PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS 
    FROM salesforce.lead_Leasing 
    WHERE IS_CURRENT = TRUE 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY PRIMARY_CONTACT_EMAIL__C ORDER BY PRIMARY_CONTACT_EMAIL__C, street) = 1
) EmailsInFromAddress ON from_address = EmailsInFromAddress.EMAIL_ADDRESS
LEFT OUTER JOIN (
    SELECT DISTINCT name AS leadname, id, INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME, INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME, PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER, PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS 
    FROM salesforce.lead_Leasing 
    WHERE IS_CURRENT = TRUE 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY PRIMARY_CONTACT_EMAIL__C ORDER BY PRIMARY_CONTACT_EMAIL__C, street) = 1
) EmailsInToAddress ON to_address = EmailsInToAddress.EMAIL_ADDRESS
LEFT OUTER JOIN (
    SELECT DISTINCT name AS leadname, id, INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME, INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME, PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER, PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS 
    FROM salesforce.lead_Leasing 
    WHERE IS_CURRENT = TRUE 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY PRIMARY_CONTACT_EMAIL__C ORDER BY PRIMARY_CONTACT_EMAIL__C, street) = 1
) LeadPhoneInToAddress ON REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_SUBSTR(to_Address, '[0-9]{1,11}', 1, 1, 'e'), '^\\+?1', ''), '@anonymous\\.com', '') = LeadPhoneInToAddress.phone_number
LEFT OUTER JOIN (
    SELECT DISTINCT name AS leadname, id, INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME, INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME, PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER, PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS 
    FROM salesforce.lead_Leasing 
    WHERE IS_CURRENT = TRUE 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY PRIMARY_CONTACT_PHONE__C ORDER BY PRIMARY_CONTACT_PHONE__C, street) = 1
) LeadPhoneInFromAddress ON REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_SUBSTR(from_Address, '[0-9]{1,11}', 1, 1, 'e'), '^\\+?1', ''), '@anonymous\\.com', '') = LeadPhoneInFromAddress.phone_number
LEFT OUTER JOIN (
    SELECT DISTINCT name AS leadname, id, INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME, INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME, PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER, PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS 
    FROM salesforce.lead_Leasing 
    WHERE IS_CURRENT = TRUE 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY PRIMARY_CONTACT_PHONE__C ORDER BY PRIMARY_CONTACT_PHONE__C, street) = 1
) CustomerLeadName ON CustomerLeadName.leadname = Customer_name
WHERE campaign NOT IN ('Kairos Main SMS OB-Test') AND campaign IS NOT NULL AND try_to_date(timestamp) IS NOT NULL
    
                    ;
    /*ROLLBACK*/
    DROP VIEW IF EXISTS DATAHUB_ETL.VW_LEAD_COMMUNICATION;