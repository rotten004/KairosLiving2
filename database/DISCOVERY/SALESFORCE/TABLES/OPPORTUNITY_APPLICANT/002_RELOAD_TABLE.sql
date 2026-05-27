/*CHANGE*/
INSERT OVERWRITE INTO SALESFORCE.OPPORTUNITY_APPLICANT
SELECT
    TABLE_KEY
    ,ID
    ,NAME
    ,ACCOUNTID
    ,AMOUNT
    ,CONTRACTID
    ,CREATEDBYID
    ,CREATEDDATE
    ,CLOSEDATE
    ,DESCRIPTION
    ,EXPECTEDREVENUE
    ,FORECASTCATEGORYNAME
    ,LASTMODIFIEDBYID
    ,LASTMODIFIEDDATE
    ,NEXTSTEP
    ,OWNERID
    ,RECORDTYPEID
    ,CAMPAIGNID
    ,PROBABILITY
    ,TOTALOPPORTUNITYQUANTITY
    ,STAGENAME
    ,TYPE
    ,FINDIGS_GROUP_ID__c
    ,FINDIGS_UNIT_ID__c
    ,UNIT_INVESTOR_CODE__c
    ,UNIT_INVESTOR_NAME__c
    ,UNIT_INVESTOR_TAG__c
    ,APPLICANT_COUNT__c
    ,APPLICANT_NAMES__c
    ,APPLICANT_EMAILS__c
    ,APPLICANT_PHONES__c
    ,GROUP_HAS_GUARANTORS__c
    ,GROUP_DESIRED_MOVE_IN_DATE__c
    ,GROUP_INTENT__c
    ,GROUP_STATUS__c
    ,GROUP_WORKFLOW_STATUS__c
    ,GROUP_WORKFLOW_STATUS_AT__c
    ,GROUP_REVIEW_URL__c
    ,LAST_GROUP_CHAT_MESSAGE_AT__c
    ,GROUP_DECLINE_REASONS__c
    ,GROUP_RECOMMENDATION__c
    ,GROUP_COMMENTS__c
    ,GROUP_IS_SUBMITTED__c
    ,GROUP_IS_PENDING_REVIEW__c
    ,GROUP_IS_APPROVED__c
    ,GROUP_IS_DECLINED__c
    ,GROUP_IS_CANCELLED__c
    ,GROUP_IS_PASSED__c
    ,GROUP_IS_DECISIONED__c
    ,GROUP_ASSIGNEE_INITIAL_NAME__c
    ,GROUP_ASSIGNEE_INITIAL_EMAIL__c
    ,GROUP_ASSIGNED_INITIAL_AT__c
    ,GROUP_ASSIGNEE_LATEST_NAME__c
    ,GROUP_ASSIGNEE_LATEST_EMAIL__c
    ,GROUP_ASSIGNED_LATEST_AT__c
    ,PMS_UNIT_ID__c
    ,PMS_UNIT_NAME__c
    ,HOUSEHOLD_INCOME_CANONICAL__c
    ,GROUP_SUBMITTED_AT__c
    ,GROUP_PENDING_REVIEW_AT__c
    ,GROUP_LAST_CONVERTED_TO_TENANT_AT__c
    ,GROUP_DECISIONED_AT__c
    ,GROUP_CREATED_AT__c
    ,TIME_TAGGING_HOURS__c
    ,TIME_TO_DECISION_HOURS__c
    ,TIME_TOTAL_PROCESS_HOURS__c
    ,TIME_TO_SUBMISSION_HOURS__c
    ,WORKING_TIME_TAGGING_HOURS__c
    ,WORKING_TIME_TO_DECISION_HOURS__c
    ,WORKING_TIME_TOTAL_PROCESS_HOURS__c
    ,DESIRED_PROPERTY__c
    ,FINDIGS_LISTING_ID__c
    ,FINDIGS_PORTFOLIO_ID__c
    ,FINDIGS_COMPANY_ID__c
    ,PORTFOLIO_NAME__c
    ,COMPANY_NAME__c
    ,PROPERTY_NAME__c
    ,PMS_PROPERTY_NAME__c
    ,UNIT_DESCRIPTION__c
    ,Applicant_Type__c
    ,Waitlisted__c
    ,Additions_to_Lease_Agreement__c
    ,Move_In_Date__c
    ,Lease_Term_Months__c
    ,Quoted_Rent__c
    ,Property_Extension_Fee__c
    ,Deposit_Type__c
    ,Deposit_Amount_Traditional__c
    ,Deposit_Bond_Value_Alternate__c
    ,Deposit_Amount_Deferred__c
    ,Market_Concession__c
    ,Waived_Move_In_Fee__c
    ,Waived_Pet_Rent__c
    ,Monthly_Fence_Payment__c
    ,Fence_Payment_Start_Date__c
    ,Fence_Payment_End_Date__c
    ,Housing_Authority__c
    ,Estimated_Max_Payment__c
    ,RTA_Submitted_Date__c
    ,Rent_Determination__c
    ,Inspection_Frequency__c
    ,Inspection_Date__c
    ,Cancel_Reason__c
    ,Payment_Made__c
    ,Lease_Start_Date__c
    ,Lease_End_Date__c
    ,Cross_Sell__c
    ,Follow_Up_Date__c
    ,Rent_to_Income__c
    ,Approval_Amount__c
    ,NULL AS Applied_Concessions__c
    ,NULL AS Proration_Rate__c
    ,NULL AS First_Months_Rent_Prorated__c
    ,NULL AS Balance_Rent_Type__c
    ,NULL AS Balance_First_Months_Rent__c
    ,NULL AS Balance_Other_Charges_Type__c
    ,NULL AS Balance_Specials_Adjustments__c
    ,NULL AS Amenity_Fee__c
    ,NULL AS Amenity_Fee_Type__c
    ,NULL AS Deferred_Deposit_Payment__c
    ,NULL AS Balance_Due_Within_24_Hours__c
    ,NULL AS Total_Move_In_Balance_Due__c
    ,NULL AS Pet_Fee__c
    ,NULL AS Pet_Rent__c

    ,ETL_INSERTED_DATE
    ,ETL_INSERTED_BY
    ,IS_CURRENT
    ,ETL_TASK_KEY
    ,HASH_DIFF_KEY

FROM SALESFORCE.OPPORTUNITY_APPLICANT_BKP;

/*ROLLBACK*/
SELECT 1;
