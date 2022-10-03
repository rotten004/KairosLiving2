/*CHANGE*/
CREATE OR REPLACE VIEW raw_incontact_etl.vw_agents AS 
WITH cte AS (
    SELECT SUBSTRING(metadata$filename,30,41)       AS DATEDATA
          ,PARSE_JSON(PARSE_JSON(a.$1):agents)      AS ROWDATA 
      FROM @STAGE.AZSTAGE/incontact/agents/ (FILE_FORMAT => 'STAGE.JSON_FORMAT') AS a 
)
SELECT TRY_TO_NUMBER(t.value:agentId::STRING,38,0)                  AS agentID 
      ,NULLIF(t.value:lastName::STRING,'null')                      AS lastName
      ,NULLIF(t.value:firstName::STRING,'null')                     AS firstName
      ,NULLIF(t.value:middleName::STRING,'null')                    AS middleName
      ,NULLIF(t.value:address1::STRING,'null')                      AS address1
      ,NULLIF(t.value:address2::STRING,'null')                      AS address2
      ,NULLIF(t.value:city::STRING,'null')                          AS city
      ,NULLIF(t.value:state::STRING,'null')                         AS state
      ,NULLIF(t.value:zipCode::STRING,'null')                       AS zipCode
      ,NULLIF(t.value:country::STRING,'null')                       AS country
      ,NULLIF(t.value:countryName::STRING,'null')                   AS countryName
      ,NULLIF(t.value:telephone1::STRING,'null')                    AS telephone1
      ,NULLIF(t.value:telephone2::STRING,'null')                    AS telephone2
      ,TRY_TO_NUMBER(t.value:agentChatThreshold::STRING,18,0)       AS agentChatThreshold
      ,TRY_TO_BOOLEAN(t.value:agentContactAutoFocus::STRING)        AS agentContactAutoFocus
      ,NULLIF(t.value:agentDeliveryMode::STRING,'null')             AS agentDeliveryMode 
      ,TRY_TO_NUMBER(t.value:agentEmailThreshold::STRING,18,0)      AS agentEmailThreshold
      ,TRY_TO_NUMBER(t.value:agentMaxVersion::STRING,18,0)          AS agentMaxVersion
      ,NULLIF(t.value:agentPhoneTimeout::STRING,'null')             AS agentPhoneTimeout
      ,TRY_TO_NUMBER(t.value:agentPhoneTimeoutSeconds::STRING,18,0) AS agentPhoneTimeoutSeconds 
      ,TRY_TO_BOOLEAN(t.value:agentRequestContact::STRING)          AS agentRequestContact
      ,TRY_TO_NUMBER(t.value:agentTotalContactCount::STRING,18,0)   AS agentTotalContactCount 
      ,TRY_TO_NUMBER(t.value:agentVoiceThreshold::STRING,18,0)      AS agentVoiceThreshold
      ,TRY_TO_NUMBER(t.value:agentWorkItemThreshold::STRING,18,0)   AS agentWorkItemThreshold
      ,NULLIF(t.value:apiKey::STRING,'null')                        AS apiKey 
      ,TRY_TO_BOOLEAN(t.value:atHome::STRING)                       AS atHome
      ,TRY_TO_NUMBER(t.value:chatRefusalTimeout::STRING,18,0)       AS chatRefusalTimeout 
      ,TRY_TO_NUMBER(t.value:chatThreshold::STRING,18,0)            AS chatThreshold
      ,NULLIF(t.value:combinedUserNameDomain::STRING,'null')        AS combinedUserNameDomain
      ,TRY_TO_BOOLEAN(t.value:contactAutoFocus::STRING)             AS contactAutoFocus
      ,TRY_TO_TIMESTAMP(t.value:createDate::STRING)                 AS createDate 
      ,NULLIF(t.value:crmUserName::STRING,'null')                   AS crmUserName
      ,TRY_TO_BOOLEAN(t.value:customerCard::STRING)                 AS customerCard
      ,NULLIF(t.value:defaultDialingPattern::STRING,'null')         AS defaultDialingPattern
      ,NULLIF(t.value:defaultDialingPatternName::STRING,'null')     AS defaultDialingPatternName
      ,NULLIF(t.value:deliveryMode::STRING,'null')                  AS deliveryMode
      ,TRY_TO_NUMBER(t.value:digitalRefusalTimeout::STRING,18,0)    AS digitalRefusalTimeout 
      ,TRY_TO_NUMBER(t.value:digitalThreshold::STRING,18,0)         AS digitalThreshold
      ,NULLIF(t.value:emailAddress::STRING,'null')                  AS emailAddress
      ,TRY_TO_NUMBER(t.value:emailRefusalTimeout::STRING,18,0)      AS emailRefusalTimeout
      ,TRY_TO_NUMBER(t.value:emailThreshold::STRING,18,0)           AS emailThreshold
      ,NULLIF(t.value:employmentType::STRING,'null')                AS employmentType
      ,NULLIF(t.value:employmentTypeName::STRING,'null')            AS employmentTypeName
      ,TRY_TO_NUMBER(t.value:federatedID::STRING,38,0)              AS federatedID 
      ,TRY_TO_TIMESTAMP(t.value:hireDate::STRING)                   AS hireDate 
      ,NULLIF(t.value:hiringSource::STRING,'null')                  AS hiringSource 
      ,NULLIF(t.value:hourlyCost::STRING,'null')                    AS hourlyCost
      ,TRY_TO_TIMESTAMP(t.value:inactiveDate::STRING)               AS inactiveDate 
      ,TRY_TO_NUMBER(t.value:internalID::STRING,38,0)               AS internalID
      ,TRY_TO_BOOLEAN(t.value:isActive::STRING)                     AS isActive
      ,TRY_TO_BOOLEAN(t.value:isBillable::STRING)                   AS isBillable
      ,TRY_TO_BOOLEAN(t.value:isOpenIdProfileComplete::STRING)      AS isOpenIdProfileComplete
      ,TRY_TO_BOOLEAN(t.value:isSupervisor::STRING)                 AS isSupervisor
      ,TRY_TO_BOOLEAN(t.value:isWhatIfAgent::STRING)                AS isWhatIfAgent 
      ,NULLIF(t.value:issuer::STRING,'null')                        AS issuer
      ,TRY_TO_TIMESTAMP(t.value:lastLogin::STRING)                  AS lastLogin 
      ,TRY_TO_TIMESTAMP(t.value:lastUpdated::STRING)                AS lastUpdated 
      ,NULLIF(t.value:location::STRING,'null')                      AS location
      ,TRY_TO_BOOLEAN(t.value:locked::STRING)                       AS locked
      ,NULLIF(t.value:loginAuthenticatorId::STRING,'null')          AS loginAuthenticatorID
      ,TRY_TO_NUMBER(t.value:maxConcurrentChats::STRING,18,0)       AS maxConcurrentChats
      ,TRY_TO_NUMBER(t.value:maxEmailAutoParkingLimit::STRING,18,0) AS maxEmailAutoParkingLimit 
      ,TRY_TO_BOOLEAN(t.value:maxPreview::STRING)                   AS maxPreview
      ,NULLIF(t.value:noFixedAddress::STRING,'null')                AS noFixedAddress
      ,NULLIF(t.value:notes::STRING,'null')                         AS notes 
      ,NULLIF(t.value:ntLoginName::STRING,'null')                   AS ntLoginName 
      ,TRY_TO_NUMBER(t.value:phoneRefusalTimeout::STRING,18,0)      AS phoneRefusalTimeout 
      ,TRY_TO_NUMBER(t.value:profileID::STRING,38,0)                AS profileID
      ,NULLIF(t.value:profileName::STRING,'null')                   AS profileName
      ,t.value:recordingNumbers::VARIANT                            AS recordingNumbers 
      ,NULLIF(t.value:referral::STRING,'null')                      AS referral
      ,TRY_TO_BOOLEAN(t.value:rehireStatus::STRING)                 AS rehireStatus 
      ,TRY_TO_NUMBER(t.value:reportToID::STRING,38,0)               AS reportToID
      ,NULLIF(t.value:reportToName::STRING,'null')                  AS reportToName
      ,TRY_TO_BOOLEAN(t.value:requestContact::STRING)               AS requestContact
      ,TRY_TO_NUMBER(t.value:rowNumber::STRING,38,0)                AS rowNumber
      ,TRY_TO_BOOLEAN(t.value:sendEmailNotifications::STRING)       AS sendEmailNotifications 
      ,NULLIF(t.value:sipUser::STRING,'null')                       AS sipUser
      ,TRY_TO_NUMBER(t.value:smsRefusalTimeout::STRING,18,0)        AS smsRefusalTimeout
      ,TRY_TO_NUMBER(t.value:smsThreshold::STRING,18,0)             AS smsThreshold
      ,NULLIF(t.value:subject::STRING,'null')                       AS subject
      ,NULLIF(t.value:systemDomain::STRING,'null')                  AS systemDomain
      ,NULLIF(t.value:systemUser::STRING,'null')                    AS systemUser
      ,TRY_TO_NUMBER(t.value:teamID::STRING,38,0)                   AS teamID
      ,NULLIF(t.value:teamName::STRING,'null')                      AS teamName 
      ,NULLIF(t.value:teamUuid::STRING,'null')                      AS teamUuid 
      ,TRY_TO_TIMESTAMP(t.value:terminationDate::STRING)            AS terminationDate 
      ,NULLIF(t.value:timeDisplayFormat::STRING,'null')             AS timeDisplayFormat 
      ,NULLIF(t.value:timeZone::STRING,'null')                      AS timeZone
      ,NULLIF(t.value:timeZoneOffset::STRING,'null')                AS timeZoneOffset
      ,TRY_TO_NUMBER(t.value:totalContactCount::STRING,18,0)        AS totalContactCount
      ,NULLIF(t.value:userID::STRING,'null')                        AS userID
      ,NULLIF(t.value:userName::STRING,'null')                      AS userName
      ,NULLIF(t.value:userNameDomain::STRING,'null')                AS userNameDomain
      ,NULLIF(t.value:userType::STRING,'null')                      AS userType
      ,TRY_TO_BOOLEAN(t.value:useAgentTimeZone::STRING)             AS useAgentTimeZone 
      ,TRY_TO_BOOLEAN(t.value:useTeamChatThreshold::STRING)         AS useTeamChatThreshold
      ,TRY_TO_BOOLEAN(t.value:useTeamContactAutoFocus::STRING)      AS useTeamContactAutoFocus
      ,TRY_TO_BOOLEAN(t.value:useTeamDigitalThreshold::STRING)      AS useTeamDigitalThreshold
      ,TRY_TO_BOOLEAN(t.value:useTeamDeliveryModeSettings::STRING)  AS useTeamDeliveryModeSettings
      ,TRY_TO_BOOLEAN(t.value:useTeamEmailAutoParkingLimit::STRING) AS useTeamEmailAutoParkingLimit 
      ,TRY_TO_BOOLEAN(t.value:useTeamEmailThreshold::STRING)        AS useTeamEmailThreshold
      ,TRY_TO_BOOLEAN(t.value:useTeamMaxConcurrentChats::STRING)    AS useTeamMaxConcurrentChats 
      ,TRY_TO_BOOLEAN(t.value:useTeamRequestContact::STRING)        AS useTeamRequestContact
      ,TRY_TO_BOOLEAN(t.value:useTeamsmsThreshold::STRING)          AS useTeamSmsThreshold
      ,TRY_TO_BOOLEAN(t.value:useTeamVoiceThreshold::STRING)        AS useTeamVoiceThreshold
      ,TRY_TO_BOOLEAN(t.value:useTeamWorkItemThreshold::STRING)     AS useTeamWorkItemThreshold
      ,TRY_TO_NUMBER(t.value:voicemailRefusalTimeout::STRING,18,0)  AS voicemailRefusalTimeout
      ,TRY_TO_NUMBER(t.value:voiceThreshold::STRING,18,0)           AS voiceThreshold
      ,TRY_TO_NUMBER(t.value:workItemRefusalTimeout::STRING,18,0)   AS workItemRefusalTimeout 
      ,TRY_TO_NUMBER(t.value:workItemThreshold::STRING,18,0)        AS workItemThreshold     
      ,NULLIF(t.value:custom1::STRING,'null')                       AS custom1
      ,NULLIF(t.value:custom2::STRING,'null')                       AS custom2
      ,NULLIF(t.value:custom3::STRING,'null')                       AS custom3
      ,NULLIF(t.value:custom4::STRING,'null')                       AS custom4
      ,NULLIF(t.value:custom5::STRING,'null')                       AS custom5
      ,CURRENT_USER                                                 AS etl_inserted_by
      ,CURRENT_TIMESTAMP                                            AS etl_inserted_date
  FROM cte
      ,LATERAL FLATTEN(input => PARSE_JSON(ROWDATA)) AS t
WHERE AGENTID IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY AGENTID ORDER BY ETL_INSERTED_DATE DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_incontact_etl.vw_agents;