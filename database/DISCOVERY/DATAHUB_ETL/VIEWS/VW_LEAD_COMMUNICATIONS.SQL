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
               -- SalesForce Comminucation Log -SMS
        --
        -- SalesForce Comminucation Log
        -- 150,128
        --Branch 1

        SELECT
            distinct 
            hash(concat('SMS', ifnull(l.to_address__c,' '), ifnull(TIMESTAMP__C,' '),ifnull(SMS_MESSAGE_CONTENT__C,' '))) AS LEAD_COMMUNICATION_KEY,
            l.TIMESTAMP__C AS COMMUNICATION_DTM_UTC,
            CONVERT_TIMEZONE('UTC', 'America/Chicago', l.TIMESTAMP__C) AS COMMUNICATION_DTM_CST,
            HASH(To_ADDRESS__C) as LEAD_KEY,
            CASE
                when LL.LEADNAME_a is not null then concat(
                    INITCAP(SPLIT_PART(LL.LEADNAME_a, ' ', 1)),
                    ' ',
                    INITCAP(SPLIT_PART(LL.LEADNAME_a, ' ', -1))
                ) 
            END AS Primary_Lead_Name,
            'SalesForce' AS SOURCE,
            'SMS' AS COMMUNICATION_TYPE,
            'Outbound' AS COMMUNICATION_DIRECTION,
            'Kairos' AS SENDER_FIRST_NAME,
            CAST(NULL AS VARCHAR) AS SENDER_LAST_NAME,
            CASE
                WHEN (
                    LEFT(l.FROM_ADDRESS__C, 1) = '+'
                    OR REGEXP_LIKE(LEFT(l.FROM_ADDRESS__C, 1), '^[0-9]')
                ) THEN CAST(FROM_ADDRESS__C AS VARCHAR)
                ELSE CAST(NULL AS VARCHAR)
            END AS SENDER_PHONE_NUMBER,
            CAST(NULL AS VARCHAR) AS SENDER_EMAIL_ADDRESS,
            CAST(NULL AS VARCHAR) AS SENDER_CC_EMAIL_ADDRESS,
            CAST(NULL AS VARCHAR) AS SENDER_BCC_EMAIL_ADDRESS,
            ll.first_name AS RECEIVER_FIRST_NAME,
            ll.last_name AS RECEIVER_LAST_NAME,
            ll.PHONE_NUMBER AS RECEIVER_PHONE_NUMBER,

            ll.EMAIL_ADDRESS AS RECEIVER_EMAIL_ADDRESS,
            CAST(NULL AS VARCHAR) AS RECEIVER_CC_EMAIL_ADDRESS,
            CAST(NULL AS VARCHAR) AS RECEIVER_BCC_EMAIL_ADDRESS,
            CAST(l.Email_subject__C AS VARCHAR) AS MESSAGE_SUBJECT,
            CAST(
                COALESCE(
                    l.Email_message_content__C,
                    l.SMS_MESSAGE_CONTENT__C
                ) AS VARCHAR
            ) AS MESSAGE_CONTENT,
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
        FROM
            SALESFORCE.EMAIL_SMS_COMMUNICATION_LOG l
            LEFT OUTER JOIN (
                SELECT
                    DISTINCT name AS leadname_a,
                    id,
                    INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
                    INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
                    PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
                    PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS
                FROM
                    SALESFORCE.LEAD_LEASING
                WHERE
                    IS_CURRENT = TRUE --and PHONE_NUMBER = '7866231552'
            ) ll ON l.TO_ADDRESS__C = ll.PHONE_NUMBER
        WHERE
            l.is_current = TRUE
            and LEFT(l.communicationtype__c, 3) = 'SMS' 
         --   and LEAD_COMMUNICATION_KEY='03cf01d215e99f69fd7202cbdc4a6d94b6d0d85632bf10fc41a56a73b234cbe9'
             
            
            -- SalesForce Communication Log - EMails
            --
            -- SalesForce Communication Log
            -- SF only - 204,996, complete 213,992
            --Branch 2
        union
        --select LEAD_COMMUNICATION_KEY, source, count(*) cnt from (
        SELECT distinct
             hash(
                CONCAT(
                    'Email',
                    ifnull(l.to_address__c,' '),
                    ifnull(l.from_address__c,' '),
                   ifnull(TIMESTAMP__C,' '),
                    ifnull(ll.ID,' '),
                    ifnull(ll.email_address,' '),
                    ifnull(l.Email_subject__C,' '),
                    ifnull(l.email_message_content__c,' ')
                )
            ) AS LEAD_COMMUNICATION_KEY,
            l.TIMESTAMP__C AS COMMUNICATION_DTM_UTC,
            CONVERT_TIMEZONE('UTC', 'America/Chicago', l.TIMESTAMP__C) AS COMMUNICATION_DTM_CST,
            HASH(To_ADDRESS__C) AS LEAD_KEY,
            CASE
                WHEN LL.LEADNAME_a IS NOT NULL THEN CONCAT(
                    INITCAP(SPLIT_PART(LL.LEADNAME_a, ' ', 1)),
                    ' ',
                    INITCAP(SPLIT_PART(LL.LEADNAME_a, ' ', -1))
                )
            END AS Primary_Lead_Name,
            'SalesForce1' AS SOURCE,
            'Email' AS COMMUNICATION_TYPE,
            'Outbound' AS COMMUNICATION_DIRECTION,
            'Kairos' AS SENDER_FIRST_NAME,
            CAST(NULL AS VARCHAR) AS SENDER_LAST_NAME,
            NULL AS SENDER_PHONE_NUMBER,
            CAST(NULL AS VARCHAR) AS SENDER_EMAIL_ADDRESS,
            CAST(NULL AS VARCHAR) AS SENDER_CC_EMAIL_ADDRESS,
            CAST(NULL AS VARCHAR) AS SENDER_BCC_EMAIL_ADDRESS,
            ll.first_name AS RECEIVER_FIRST_NAME,
            ll.last_name AS RECEIVER_LAST_NAME,
            ll.PHONE_NUMBER AS RECEIVER_PHONE_NUMBER,
            ll.EMAIL_ADDRESS AS RECEIVER_EMAIL_ADDRESS,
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
        FROM
            SALESFORCE.EMAIL_SMS_COMMUNICATION_LOG l
            LEFT OUTER JOIN (
                SELECT
                    name AS leadname_a,
                    street,
                    id,
                    INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
                    INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
                    PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
                    PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS
                FROM
                    salesforce.lead_Leasing
                WHERE
                    IS_CURRENT = TRUE QUALIFY ROW_NUMBER() OVER (
                        PARTITION BY PRIMARY_CONTACT_EMAIL__C
                        ORDER BY
                            PRIMARY_CONTACT_EMAIL__C,
                            street
                    ) = 1
            ) ll ON TO_ADDRESS__C = ll.EMAIL_ADDRESS
        WHERE
            l.is_current = TRUE
            AND LEFT(l.communicationtype__c, 5) = 'Email'
            and primary_lead_name is not null

        --    and lead_communication_key='004711e2ac98bf9379425d1e7c656ac38a2a1f7eaff60da048b3bd31bcd6d40b'
    -- ) group by LEAD_COMMUNICATION_KEY, source having cnt>1


            
        UNION
            --
            -- InContact
            --
            -- InContact
            --
            --Branch 3

                SELECT
                    distinct
                    hash(concat(i.INCONTACT_COMPLETED_KEY,i.CONTACTID,contactstart)) AS LEAD_COMMUNICATION_KEY,
                    contactstart AS COMMUNICATION_DTM_UTC,
                    CONVERT_TIMEZONE('UTC', 'America/Chicago', contactstart) AS COMMUNICATION_DTM_CST,
                    hash(se.phone_number) as LEAD_KEY,

                    concat(
                        INITCAP(SPLIT_PART(se.LEADNAME_a, ' ', 1)),
                        ' ',
                        INITCAP(SPLIT_PART(se.LEADNAME_a, ' ', -1))
                    ) as Primary_Lead_Name,
                    CAST('InContact' AS VARCHAR) AS SOURCE,
                    CAST(
                        CASE
                            WHEN mediatypename = 'Call' THEN 'Call'
                            ELSE 'Text'
                        END AS VARCHAR
                    ) AS COMMUNICATION_TYPE,
                    CASE
                        when (
                            se.email_address is null
                        ) then 'Outbound'
                        Else 'Inbound'
                    END as COMMUNICATION_DIRECTION,
                    CASE
                        WHEN skillname IN (
                            'Brokerage SMS - IB',
                            'Construction SMS - IB',
                            'Leasing SMS - IB',
                            'Management SMS - IB',
                            'Renewal SMS - IB',
                            'Vendor SMS - IB',
                            'Vendor Sourcing SMS - IB'
                        ) THEN se.First_Name
                        ELSE agentfirstname
                    END AS SENDER_FIRST_NAME,
                    CASE
                        WHEN skillname IN (
                            'Brokerage SMS - IB',
                            'Construction SMS - IB',
                            'Leasing SMS - IB',
                            'Management SMS - IB',
                            'Renewal SMS - IB',
                            'Vendor SMS - IB',
                            'Vendor Sourcing SMS - IB'
                        ) THEN se.last_Name
                        ELSE agentLastname
                    END AS SENDER_LAST_NAME,
                    CASE
                        WHEN skillname IN (
                            'Brokerage SMS - IB',
                            'Construction SMS - IB',
                            'Leasing SMS - IB',
                            'Management SMS - IB',
                            'Renewal SMS - IB',
                            'Vendor SMS - IB',
                            'Vendor Sourcing SMS - IB'
                        ) THEN se.phone_number
                        ELSE NULL
                    END AS PHONE_NUMBER,
                    CASE
                        WHEN skillname IN (
                            'Brokerage SMS - IB',
                            'Construction SMS - IB',
                            'Leasing SMS - IB',
                            'Management SMS - IB',
                            'Renewal SMS - IB',
                            'Vendor SMS - IB',
                            'Vendor Sourcing SMS - IB'
                        ) THEN se.EMAIL_Address
                        ELSE A.AGENTEMAIL
                    END AS SENDER_EMAIL_ADDRESS,
                    NULL AS SENDER_CC_EMAIL_ADDRESS,
                    CAST(NULL AS VARCHAR) AS SENDER_BCC_EMAIL_ADDRESS,
                    se.First_name AS RECEIVER_FIRST_NAME,
                    se.Last_name AS RECEIVER_Last_NAME,
                    CASE
                        WHEN skillname IN (
                            'Brokerage SMS - IB',
                            'Construction SMS - IB',
                            'Leasing SMS - IB',
                            'Management SMS - IB',
                            'Renewal SMS - IB',
                            'Vendor SMS - IB',
                            'Vendor Sourcing SMS - IB'
                        ) THEN NULL
                        ELSE se.phone_number
                    END AS RECEIVER_PHONE_NUMBER,
                    CASE
                        WHEN skillname IN (
                            'Brokerage SMS - IB',
                            'Construction SMS - IB',
                            'Leasing SMS - IB',
                            'Management SMS - IB',
                            'Renewal SMS - IB',
                            'Vendor SMS - IB',
                            'Vendor Sourcing SMS - IB'
                        ) THEN A.AGENTEMAIL
                        ELSE se.EMAIL_Address
                    END AS RECEIVER_EMAIL_ADDRESS,
                    CAST(NULL AS VARCHAR) AS RECEIVER_CC_EMAIL_ADDRESS,
                    CAST(NULL AS VARCHAR) AS RECEIVER_BCC_EMAIL_ADDRESS,
                    CAST(SkillName AS VARCHAR) AS MESSAGE_SUBJECT,
                    CAST(Dispositionnotes AS VARCHAR) AS MESSAGE_CONTENT,
                    CAST(NULL AS VARCHAR) AS CALL_CAMPAIGN_TYPE,
                    CAST(
                        CASE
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
                        END AS VARCHAR
                    ) AS CALL_DISPOSITION,
                    CAST(NULL AS VARCHAR) AS CALL_DURATION,
                    CAST(NULL AS VARCHAR) AS CALL_GROUP,
                    CAST(Skillname AS VARCHAR) AS CALL_TYPE,
                    CAST(NULL AS VARCHAR) AS CALL_IVR_PATH,
                    CAST(Teamname AS VARCHAR) AS KAIROS_DEPARTMENT,
                    CAST(NULL AS VARCHAR) AS SUPPORT_EMAIL_ADDRESS,
                    CAST(
                        COALESCE(TEAMNAME, POINTOFCONTACTNAME) AS VARCHAR
                    ) AS AGENT_NAME,
                    CAST(NULL AS VARCHAR) AS AGENT_EMAIL_ADDRESS,
                    CAST(contactstart AS VARCHAR) AS RELATED_INTERACTION_START_DTM,
                    CAST(contactstart AS VARCHAR) AS RELATED_INTERACTION_END_DTM,
                    CAST(NULL AS VARCHAR) AS RELATED_INTERACTION_FIRST_RESPONSE_DTM,
                    CAST(NULL AS VARCHAR) AS RELATED_INTERACTION_RESOLVE_DTM --  
                    --select toaddr,fromaddr
                FROM
                    RAW_INCONTACT.INCONTACT_COMPLETED I
                    LEFT OUTER JOIN (
                        SELECT
                            agentid,
                            firstname AgentFirstName,
                            lastname AgentLastName,
                            emailaddress AgentEMail
                        FROM
                            RAW_INCONTACT.AGENTS
                    ) A ON A.agentid = I.agentid
          LEFT OUTER JOIN (
                SELECT
                    name AS leadname_a,
                    street,
                    id,
                    INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
                    INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
                    PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
                    PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS
                FROM
                    salesforce.lead_Leasing
                WHERE
                    IS_CURRENT = TRUE QUALIFY ROW_NUMBER() OVER (
                        PARTITION BY PRIMARY_CONTACT_EMAIL__C
                        ORDER BY
                            PRIMARY_CONTACT_EMAIL__C,
                            street
                    ) = 1
                    ) SE ON se.PHONE_NUMBER = fromaddr
                  

        UNION
            --
            -- Five9 Most Fields
            --
            -- Five9 Most Fields
            --
            --Branch 4
            -- check for try_to_Datetime
            -- 6812662663243466423

                SELECT
                    distinct 
                    hash(concat(ifnull(call_ID,' '),ifnull(Timestamp,' '), ifnull(DNIS,' '),ifnull(ANI,' '))) AS LEAD_COMMUNICATION_KEY,
                    CONVERT_TIMEZONE(
                        'America/Denver',
                        'UTC',
                        to_timestamp(Timestamp)
                    ) AS COMMUNICATION_DTM_UTC,
                    CONVERT_TIMEZONE(
                        'America/Denver',
                        'America/Chicago',
                        to_timestamp(Timestamp)
                    ) AS COMMUNICATION_DTM_CST,
                    case
                        when DNIS in (
                            SELECT
                                DISTINCT PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER
                            FROM
                                salesforce.lead_Leasing
                        ) then hash(DNIS)
                        when ANI in (
                            SELECT
                                DISTINCT PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER
                            FROM
                                salesforce.lead_Leasing
                        ) then hash(ANI)
                        ELSE NULL
                    END AS LEAD_KEY,
                    concat(
                        INITCAP(SPLIT_PART(coalesce(lp1.leadname,lp2.leadname), ' ', 1)),
                        ' ',
                        INITCAP(SPLIT_PART(coalesce(lp1.leadname,lp2.leadname), ' ', -1))
                    ) as Primary_Lead_Name,
                    'Five9' AS SOURCE,
                    'Call' AS COMMUNICATION_TYPE,
                    CASE
                        WHEN CALL_TYPE IN (
                            'Inbound',
                            'Inbound Voicemail',
                            '3rd party transfer'
                        ) THEN 'Inbound'
                        WHEN CALL_TYPE IN (
                            'Outbound',
                            'Manual',
                            'Outbound Voicemail',
                            'Queue Callback',
                            '3rd party conference'
                        ) THEN 'Outbound'
                        ELSE CALL_TYPE
                    END AS COMMUNICATION_DIRECTION,
                    CASE
                        WHEN CALL_TYPE IN (
                            'Inbound',
                            'Inbound Voicemail',
                            '3rd party transfer'
                        ) THEN SPLIT_PART(CUSTOMER_NAME, ' ', 1)
                        WHEN CALL_TYPE IN (
                            'Outbound',
                            'Manual',
                            'Outbound Voicemail',
                            'Queue Callback',
                            '3rd party conference'
                        ) THEN SPLIT_PART(AGENT_NAME, ' ', 1)
                        ELSE NULL
                    END AS SENDER_FIRST_NAME,
                    CASE
                        WHEN CALL_TYPE IN (
                            'Inbound',
                            'Inbound Voicemail',
                            '3rd party transfer'
                        ) THEN SPLIT_PART(CUSTOMER_NAME, ' ', 2)
                        WHEN CALL_TYPE IN (
                            'Outbound',
                            'Manual',
                            'Outbound Voicemail',
                            'Queue Callback',
                            '3rd party conference'
                        ) THEN SPLIT_PART(AGENT_NAME, ' ', 2)
                        ELSE NULL
                    END AS SENDER_LAST_NAME,
                    CAST(ANI AS VARCHAR) AS SENDER_PHONE_NUMBER,
                    CASE
                        WHEN CALL_TYPE IN (
                            'Inbound',
                            'Inbound Voicemail',
                            '3rd party transfer'
                        ) THEN SPLIT_PART(EMAIL, ' ', 1)
                        WHEN CALL_TYPE IN (
                            'Outbound',
                            'Manual',
                            'Outbound Voicemail',
                            'Queue Callback',
                            '3rd party conference'
                        ) THEN SPLIT_PART(AGENT_EMAIL, ' ', 1)
                        ELSE NULL
                    END AS SENDER_EMAIL_ADDRESS,
                    NULL AS SENDER_CC_EMAIL_ADDRESS,
                    NULL AS SENDER_BCC_EMAIL_ADDRESS,
                    CASE
                        WHEN CALL_TYPE IN (
                            'Inbound',
                            'Inbound Voicemail',
                            '3rd party transfer'
                        ) THEN SPLIT_PART(AGENT_NAME, ' ', 1)
                        WHEN CALL_TYPE IN (
                            'Outbound',
                            'Manual',
                            'Outbound Voicemail',
                            'Queue Callback',
                            '3rd party conference'
                        ) THEN SPLIT_PART(CUSTOMER_NAME, ' ', 1)
                        ELSE NULL
                    END AS RECEIVER_FIRST_NAME,
                    CASE
                        WHEN CALL_TYPE IN (
                            'Inbound',
                            'Inbound Voicemail',
                            '3rd party transfer'
                        ) THEN SPLIT_PART(AGENT_NAME, ' ', 2)
                        WHEN CALL_TYPE IN (
                            'Outbound',
                            'Manual',
                            'Outbound Voicemail',
                            'Queue Callback',
                            '3rd party conference'
                        ) THEN SPLIT_PART(CUSTOMER_NAME, ' ', 2)
                        ELSE NULL
                    END AS RECEIVER_LAST_NAME,
                    CAST(COALESCE(NUMBER1, NUMBER2, NUMBER3) AS VARCHAR) AS RECEIVER_PHONE_NUMBER,


                    
                    CASE
                        WHEN CALL_TYPE IN (
                            'Inbound',
                            'Inbound Voicemail',
                            '3rd party transfer'
                        ) THEN SPLIT_PART(AGENT_EMAIL, ' ', 1)
                        WHEN CALL_TYPE IN (
                            'Outbound',
                            'Manual',
                            'Outbound Voicemail',
                            'Queue Callback',
                            '3rd party conference'
                        ) THEN SPLIT_PART(EMAIL, ' ', 1)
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
                    NULL AS RELATED_INTERACTION_RESOLVE_DTM,
                    -- select call_ID,Timestamp, DNIS,ANI
                FROM
                    RAW_FIVE9_ETL.CALL_LOG_YESTERDAY_MOST_FIELDS Five9
                 LEFT OUTER JOIN -- On Phone numbers
                    (
                        SELECT
                            DISTINCT name AS leadname,
                            id,
                            INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
                            INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
                            PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
                            PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS,
                        FROM
                            salesforce.lead_Leasing
                             WHERE
                    IS_CURRENT = TRUE QUALIFY ROW_NUMBER() OVER (
                        PARTITION BY PRIMARY_CONTACT_EMAIL__C
                        ORDER BY
                            PRIMARY_CONTACT_EMAIL__C,
                            street
                    ) = 1
                    ) lp1 ON lp1.PHONE_NUMBER = ANI
                    LEFT OUTER JOIN -- On Phone numbers
                    (
                        SELECT
                            DISTINCT name AS leadname,
                            id,
                            INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
                            INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
                            PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
                            PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS,
                        FROM
                            salesforce.lead_Leasing
                             WHERE
                    IS_CURRENT = TRUE QUALIFY ROW_NUMBER() OVER (
                        PARTITION BY PRIMARY_CONTACT_EMAIL__C
                        ORDER BY
                            PRIMARY_CONTACT_EMAIL__C,
                            street
                    ) = 1
                    ) lp2 ON lp1.PHONE_NUMBER = DNIS
                    
                    
                where
                    call_type not in (
                        'Visual',
                        'Station',
                        'Internal',
                        'Test manual',
                        '1'
                    )
                    and try_to_date(timestamp) is not null
                -- and PRIMARY_LEAD_NAME = 'Justin Slaughter'
                    
           
        union
            --
            -- Five9 Digital
            --
            -- Five9 Digital
            --
            --Branch 5
    
                SELECT
                    distinct 
                    hash(concat(SESSION_GUID,timestamp, ifnull(lt.phone_number,' '),ifnull(lf.phone_number,' '))) AS LEAD_COMMUNICATION_KEY,
                    CONVERT_TIMEZONE(
                        'America/Denver',
                        'UTC',
                        to_timestamp(Timestamp)
                    ) AS COMMUNICATION_DTM_UTC,
                    CONVERT_TIMEZONE(
                        'America/Denver',
                        'America/Chicago',
                        to_timestamp(Timestamp)
                    ) AS COMMUNICATION_DTM_CST,
                    Case
                        when lt.phone_number is not null then hash(lt.PHONE_NUMBER)
                        when lf.phone_number is not null then hash(lf.PHONE_NUMBER)
                        else null
                    end As Lead_Key,
                    case
                        when lf.leadname_a is not null then concat(
                            INITCAP(SPLIT_PART(lf.leadname_a, ' ', 1)),
                            ' ',
                            INITCAP(SPLIT_PART(lf.leadname_a, ' ', -1))
                        )
                        else concat(
                            INITCAP(SPLIT_PART(lt.leadname_b, ' ', 1)),
                            ' ',
                            INITCAP(SPLIT_PART(lt.leadname_b, ' ', -1))
                        )
                    end as Primary_Lead_Name,
                    'Five9' AS SOURCE,
                    'SMS' AS COMMUNICATION_TYPE,
                    CASE
                        WHEN right(campaign, 2) = 'IB' THEN 'Inbound'
                        WHEN right(campaign, 2) = 'OB' THEN 'Outbound'
                        ELSE campaign
                    END AS COMMUNICATION_DIRECTION,
                    CASE
                        WHEN right(campaign, 2) = 'IB' THEN SPLIT_PART(CUSTOMER_NAME, ' ', 1)
                        WHEN right(campaign, 2) = 'OB' THEN SPLIT_PART(AGENT_NAME, ' ', 1)
                        ELSE NULL
                    END AS SENDER_FIRST_NAME,
                    CASE
                        WHEN right(campaign, 2) = 'IB' THEN SPLIT_PART(CUSTOMER_NAME, ' ', 2)
                        WHEN right(campaign, 2) = 'OB' THEN SPLIT_PART(AGENT_NAME, ' ', 2)
                        ELSE NULL
                    END AS SENDER_LAST_NAME,
                    case
                        when from_address like '%@anonymous.com' then 
                        CASE 
                                WHEN LENGTH(REGEXP_REPLACE(from_address, '[^0-9]', '')) >= 10 
                                THEN RIGHT(REGEXP_REPLACE(from_address, '[^0-9]', ''), 10)
                                ELSE NULL
                            END   
                    END AS SENDER_PHONE_NUMBER,
                    case
                        when from_address not like '%@anonymous.com' then from_address
                    END AS SENDER_EMAIL_ADDRESS,
                    NULL AS SENDER_CC_EMAIL_ADDRESS,
                    NULL AS SENDER_BCC_EMAIL_ADDRESS,
                    CASE
                        WHEN right(campaign, 2) = 'IB' THEN SPLIT_PART(AGENT_NAME, ' ', 1)
                        WHEN right(campaign, 2) = 'OB' THEN SPLIT_PART(CUSTOMER_NAME, ' ', 1)
                        ELSE NULL
                    END AS RECEIVER_FIRST_NAME,
                    CASE
                        WHEN right(campaign, 2) = 'IB' THEN SPLIT_PART(AGENT_NAME, ' ', 2)
                        WHEN right(campaign, 2) = 'OB' THEN SPLIT_PART(CUSTOMER_NAME, ' ', 2)
                        ELSE NULL
                    END AS RECEIVER__LAST_NAME,
                    case
                        when to_address like '%@anonymous.com' then 
                        CASE 
                                WHEN LENGTH(REGEXP_REPLACE(to_address, '[^0-9]', '')) >= 10 
                                THEN RIGHT(REGEXP_REPLACE(to_address, '[^0-9]', ''), 10)
                                ELSE NULL
                            END   
                    END AS RECEIVER_PHONE_NUMBER,
                    case
                        when to_address not like '%@anonymous.com' then to_address
                    END AS RECEIVER_EMAIL_ADDRESS,
                    NULL AS RECEIVER_CC_EMAIL_ADDRESS,
                    NULL AS RECEIVER_BCC_EMAIL_ADDRESS,
                    null AS MESSAGE_SUBJECT,
                    chat_question AS MESSAGE_CONTENT,
                    CAMPAIGN AS CALL_CAMPAIGN_TYPE,
                    Disposition AS CALL_DISPOSITION,
                    INTERACTION_TIME AS CALL_DURATION,
                    NULL AS CALL_GROUP,
                    null AS CALL_TYPE,
                    null AS CALL_IVR_PATH,
                    SPLIT_PART(campaign, ' ', 1) AS KAIROS_DEPARTMENT,
                    null AS SUPPORT_EMAIL_ADDRESS,
                    AGENT_NAME AS AGENT_NAME,
                    null AS AGENT_EMAIL_ADDRESS,
                    try_to_date(Timestamp) AS RELATED_INTERACTION_START_DTM,
                    try_to_date(Timestamp) AS RELATED_INTERACTION_END_DTM,
                    NULL AS RELATED_INTERACTION_FIRST_RESPONSE_DTM,
                    NULL AS RELATED_INTERACTION_RESOLVE_DTM --
                    --select  *
                FROM
                    RAW_FIVE9_ETL.DIGITAL_CHANNEL_LOG_YESTERDAY --where customer_name like '%Deserae%'
                    LEFT OUTER JOIN -- On Emails
                    (
                        SELECT
                            DISTINCT name AS leadname_a,
                            id,
                            INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
                            INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
                            PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
                            PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS,
                        FROM
                            salesforce.lead_Leasing
                             WHERE
                    IS_CURRENT = TRUE QUALIFY ROW_NUMBER() OVER (
                        PARTITION BY PRIMARY_CONTACT_EMAIL__C
                        ORDER BY
                            PRIMARY_CONTACT_EMAIL__C,
                            street
                    ) = 1
                    ) lf ON (
                        coalesce (
                            case
                                when from_address like '%@%'
                                and from_address not like '%kairosliving.com' then from_address
                            End,
                            case
                                when to_address like '%@%'
                                and from_address not like '%kairosliving.com' then to_address
                            End
                        )
                    ) = lf.EMAIL_ADDRESS
                    LEFT OUTER JOIN -- On Phone numbers
                    (
                        SELECT
                            DISTINCT name AS leadname_B,
                            id,
                            INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
                            INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
                            PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
                            PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS,
                        FROM
                            salesforce.lead_Leasing
                             WHERE
                    IS_CURRENT = TRUE QUALIFY ROW_NUMBER() OVER (
                        PARTITION BY PRIMARY_CONTACT_EMAIL__C
                        ORDER BY
                            PRIMARY_CONTACT_EMAIL__C,
                            street
                    ) = 1
                    ) lt ON (
                        case
                            when customer_name not like '%@%'
                            and TRY_TO_NUMBER(customer_name) is not null then replace(customer_name, '+', '')
                            when customer_name like '%@anonymous.com' then replace(split_part(customer_name, '@', 1), '+', '')
                            when TRY_TO_NUMBER(customer_name) is null then split_part(to_address, '@', '0')
                            else null
                        End
                    ) = lt.phone_number
                where
                    campaign not in ('Kairos Main SMS OB-Test')
                    and campaign is not null
                    and try_to_date(timestamp) is not null
             
        UNION
            --
            -- Fresh Desk
            --
            -- Fresh Desk
            --
            --Branch 6

                SELECT
                    distinct 
                    hash(concat(TICKETS.TICKETS_KEY, CREATED_AT)) AS LEAD_COMMUNICATION_KEY,
                    to_timestamp(CREATED_AT) AS COMMUNICATION_DTM_UTC,
                    CONVERT_TIMEZONE('UTC', 'America/Chicago', COMMUNICATION_DTM_UTC) AS COMMUNICATION_DTM_CST,
                    case
                        when lt.phone_number is not null then hash(lt.PHONE_NUMBER)
                        when lf.phone_number is not null then hash(lf.PHONE_NUMBER)
                        else null
                    end As Lead_Key,
                    case
                        when lf.leadname_a is not null then concat(
                            INITCAP(SPLIT_PART(lf.leadname_a, ' ', 1)),
                            ' ',
                            INITCAP(SPLIT_PART(lf.leadname_a, ' ', -1))
                        )
                        else concat(
                            INITCAP(SPLIT_PART(lt.leadname_b, ' ', 1)),
                            ' ',
                            INITCAP(SPLIT_PART(lt.leadname_b, ' ', -1))
                        )
                    end as Primary_Lead_Name,
                    'FreshDesk' AS SOURCE,
                    'Email' AS COMMUNICATION_TYPE,
                    case
                        when to_emails like '%Kairos' then 'Inbound' -- when requester_email like = '10' then 'Outbound'
                        else 'Outbound'
                    END AS COMMUNICATION_DIRECTION,
                    lt.first_name AS SENDER_FIRST_NAME,
                    lt.last_name AS SENDER_LAST_NAME,
                    CAST(NULL AS VARCHAR) AS SENDER_PHONE_NUMBER,
                    TRIM(Requester_Email, '[]"') AS SENDER_EMAIL_ADDRESS,
                    NULL AS SENDER_CC_EMAIL_ADDRESS,
                    NULL AS SENDER_BCC_EMAIL_ADDRESS,
                    lf.first_name AS RECEIVER_FIRST_NAME,
                    lf.last_name AS RECEIVER_LAST_NAME,
                    CAST(NULL AS VARCHAR) AS RECEIVER_PHONE_NUMBER,
                    REGEXP_SUBSTR(
                        TRIM(
                            REGEXP_REPLACE(to_EMAILS, '.*<(.+?)>.*', '\\1'),
                            '[]"'
                        ),
                        '[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}'
                    ) AS RECEIVER_EMAIL_ADDRESS,
                    TRIM(REPLY_CC_EMAILS, '[]"') AS RECEIVER_CC_EMAIL_ADDRESS,
                    NULL AS RECEIVER_BCC_EMAIL_ADDRESS,
                    Subject AS MESSAGE_SUBJECT,
                    NULL AS MESSAGE_CONTENT,
                    NULL AS CALL_CAMPAIGN_TYPE,
                    CAST(Status AS VARCHAR) AS CALL_DISPOSITION,
                    NULL AS CALL_DURATION,
                    NULL AS CALL_GROUP,
                    Type AS CALL_TYPE,
                    NULL AS CALL_IVR_PATH,
                    TRIM(TO_EMAILS, '[]"') AS KAIROS_DEPARTMENT,
                    SUPPORT_EMAIL AS SUPPORT_EMAIL_ADDRESS,
                    NULL AS AGENT_NAME,
                    NULL AS AGENT_EMAIL_ADDRESS,
                    CREATED_AT AS RELATED_INTERACTION_START_DTM,
                    CREATED_AT AS RELATED_INTERACTION_END_DTM,
                    NULL AS RELATED_INTERACTION_FIRST_RESPONSE_DTM,
                    NULL AS RELATED_INTERACTION_RESOLVE_DTM
                FROM
                    RAW_FRESHDESK.TICKETS
                    LEFT OUTER JOIN (
                        SELECT
                            DISTINCT name AS leadname_a,
                            id,
                            INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
                            INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
                            PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
                            PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS
                             FROM
                            salesforce.lead_Leasing
                         WHERE
                    IS_CURRENT = TRUE QUALIFY ROW_NUMBER() OVER (
                        PARTITION BY PRIMARY_CONTACT_EMAIL__C
                        ORDER BY
                            PRIMARY_CONTACT_EMAIL__C,
                            street
                    ) = 1
                    ) lf ON TRIM(to_EMAILS, '[]"') = lf.EMAIL_ADDRESS
                    LEFT OUTER JOIN (
                        SELECT
                            DISTINCT name AS leadname_b,
                            id,
                            INITCAP(SPLIT_PART(NAME, ' ', 1)) AS FIRST_NAME,
                            INITCAP(SPLIT_PART(NAME, ' ', -1)) AS LAST_NAME,
                            PRIMARY_CONTACT_PHONE__C AS PHONE_NUMBER,
                            PRIMARY_CONTACT_EMAIL__C AS EMAIL_ADDRESS
                        FROM
                            salesforce.lead_Leasing
                              WHERE
                    IS_CURRENT = TRUE QUALIFY ROW_NUMBER() OVER (
                        PARTITION BY PRIMARY_CONTACT_EMAIL__C
                        ORDER BY
                            PRIMARY_CONTACT_EMAIL__C,
                            street
                    ) = 1
                    ) lt ON TRIM(Requester_Email, '[]"') = lt.EMAIL_ADDRESS
                where
                    TICKETS.source in ('10', '1')
          
    
                    ;
    /*ROLLBACK*/
    DROP VIEW IF EXISTS DATAHUB_ETL.VW_LEAD_COMMUNICATION;