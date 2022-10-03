/*CHANGE*/
CREATE OR REPLACE VIEW raw_incontact_etl.vw_incontact_completed AS 
WITH cte AS (
    SELECT SUBSTRING(metadata$filename,31,41)               AS DATEDATA
          ,PARSE_JSON(PARSE_JSON(a.$1):completedContacts)   AS ROWDATA 
      FROM @STAGE.AZSTAGE/incontact/incontact_completed/ (FILE_FORMAT => 'STAGE.JSON_FORMAT') AS a 
)
SELECT TRY_TO_NUMBER(t.value:contactId::STRING,38,0)                AS CONTACTID
      ,t.value:contactStart::TIMESTAMP_NTZ(9)                       AS CONTACTSTART
      ,TRY_TO_BOOLEAN(t.value:abandoned::STRING)                    AS ABANDONED 
      ,TRY_TO_NUMBER(t.value:abandonSeconds::STRING,18,0)           AS ABANDONSECONDS
      ,TRY_TO_NUMBER(t.value:ACWSeconds::STRING,18,0)               AS ACWSECONDS
      ,TRY_TO_NUMBER(t.value:agentId::STRING,38,0)                  AS AGENTID
      ,TRY_TO_NUMBER(t.value:agentSeconds::STRING,18,0)             AS AGENTSECONDS
      ,TRY_TO_NUMBER(t.value:callbackTime::STRING,18,0)             AS CALLBACKTIME
      ,TRY_TO_NUMBER(t.value:campaignId::STRING,38,0)               AS CAMPAIGNID
      ,t.value:campaignName::STRING                                 AS CAMPAIGNNAME
      ,TRY_TO_NUMBER(t.value:confSeconds::STRING,18,0)              AS CONFSECONDS
      ,t.value:dateACWWarehoused::TIMESTAMP_NTZ(9)                  AS DATEACWWAREHOUSED
      ,t.value:dateContactWarehoused::TIMESTAMP_NTZ(9)              AS DATECONTACTWAREHOUSED
      ,t.value:dispositionNotes::STRING                             AS DISPOSITIONNOTES
      ,t.value:firstName::STRING                                    AS FIRSTNAME
      ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(t.value:FROMADDR::STRING) AS FROMADDR
      ,TRY_TO_NUMBER(t.value:holdCount::STRING,18,0)                AS HOLDCOUNT
      ,TRY_TO_NUMBER(t.value:holdSeconds::STRING,18,0)              AS HOLDSECONDS
      ,TRY_TO_NUMBER(t.value:inQueueSeconds::STRING,18,0)           AS INQUEUESECONDS
      ,TRY_TO_BOOLEAN(t.value:isLogged::STRING)                     AS ISLOGGED
      ,TRY_TO_BOOLEAN(t.value:isOutbound::STRING)                   AS ISOUTBOUND
      ,TRY_TO_BOOLEAN(t.value:isRefused::STRING)                    AS ISREFUSED 
      ,TRY_TO_BOOLEAN(t.value:isShortAbandon::STRING)               AS ISSHORTABANDON
      ,TRY_TO_BOOLEAN(t.value:isTakeover::STRING)                   AS ISTAKEOVER
      ,t.value:lastName::STRING                                     AS LASTNAME 
      ,t.value:lastUpdateTime::TIMESTAMP_NTZ(9)                     AS LASTUPDATETIME
      ,TRY_TO_NUMBER(t.value:masterContactId::STRING,38,0)          AS MASTERCONTACTID
      ,TRY_TO_NUMBER(t.value:mediaType::STRING,18,0)                AS MEDIATYPE 
      ,t.value:mediaTypeName::STRING                                AS MEDIATYPENAME 
      ,TRY_TO_NUMBER(t.value:pointOfContactId::STRING,38,0)         AS POINTOFCONTACTID
      ,t.value:pointOfContactName::STRING                           AS POINTOFCONTACTNAME
      ,TRY_TO_NUMBER(t.value:postQueueSeconds::STRING,18,0)         AS POSTQUEUESECONDS
      ,TRY_TO_NUMBER(t.value:preQueueSeconds::STRING,18,0)          AS PREQUEUESECONDS
      ,TRY_TO_NUMBER(t.value:primaryDispositionId::STRING,38,0)     AS PRIMARYDISPOSITIONID
      ,t.value:refuseReason::STRING                                 AS REFUSEREASON
      ,t.value:refuseTime::TIMESTAMP_NTZ(9)                         AS REFUSETIME
      ,TRY_TO_NUMBER(t.value:releaseSeconds::STRING,18,0)           AS RELEASESECONDS
      ,TRY_TO_NUMBER(t.value:routingTime::STRING,18,0)              AS ROUTINGTIME
      ,TRY_TO_NUMBER(t.value:secondaryDispositionId::STRING,38,0)   AS SECONDARYDISPOSITIONID
      ,TRY_TO_NUMBER(t.value:serviceLevelFlag::STRING,18,0)         AS SERVICELEVELFLAG
      ,TRY_TO_NUMBER(t.value:skillId::STRING,38,0)                  AS SKILLID
      ,t.value:skillName::STRING                                    AS SKILLNAME
      ,TRY_TO_NUMBER(t.value:teamId::STRING,38,0)                   AS TEAMID
      ,t.value:teamName::STRING                                     AS TEAMNAME
      ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(t.value:toAddr::STRING)   AS TOADDR
      ,TRY_TO_NUMBER(t.value:totalDurationSeconds::STRING,18,0)     AS TOTALDURATIONSECONDS
      ,TRY_TO_NUMBER(t.value:transferIndicatorId::STRING,38,0)      AS TRANSFERINDICATORID
      ,t.value:transferIndicatorName::STRING                        AS TRANSFERINDICATORNAME
      ,TRY_TO_BOOLEAN(t.value:isAnalyticsProcessed::STRING)         AS ISANALYTICSPROCESSED
      ,t.value:analyticsProcessedDate::TIMESTAMP_NTZ(9)             AS ANALYTICSPROCESSEDDATE
      ,NULL                                                         AS TOTALRECORDS
      ,NULL                                                         AS ERROR
      ,NULL                                                         AS ERROR_DESCRIPTION 
      ,CURRENT_USER                                                 AS etl_inserted_by
      ,CURRENT_TIMESTAMP                                            AS etl_inserted_date
  FROM cte
      ,LATERAL FLATTEN(input => PARSE_JSON(ROWDATA)) AS t
WHERE CONTACTID IS NOT NULL AND CONTACTSTART IS NOT NULL AND TRY_TO_NUMBER(t.value:mediaType::STRING,18,0) IN (3,4,5)
QUALIFY ROW_NUMBER() OVER (PARTITION BY CONTACTID, CONTACTSTART ORDER BY MEDIATYPE DESC, ETL_INSERTED_DATE DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_incontact_etl.vw_incontact_completed;