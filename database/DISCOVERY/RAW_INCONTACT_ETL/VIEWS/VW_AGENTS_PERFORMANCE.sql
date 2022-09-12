/*CHANGE*/
CREATE OR REPLACE VIEW raw_incontact_etl.vw_agents_performance AS 
WITH cte AS (
    SELECT SUBSTRING(metadata$filename,30,41)               AS DATEDATA
          ,PARSE_JSON(PARSE_JSON(a.$1):agentPerformance)    AS ROWDATA 
      FROM @STAGE.AZSTAGE/incontact/agents_performance/ (FILE_FORMAT => 'STAGE.JSON_FORMAT') AS a 
)
SELECT TRY_TO_NUMBER(t.value:agentId::STRING,38,0)              AS AGENTID 
      ,TRY_TO_NUMBER(t.value:teamId::STRING,38,0)               AS TEAMID 
      ,TRY_TO_TIMESTAMP(LEFT(DATEDATA,20))                      AS STARTDATE 
      ,TRY_TO_TIMESTAMP(RIGHT(DATEDATA,20))                     AS ENDDATE
      ,TRY_TO_NUMBER(t.value:agentOffered::STRING,38,0)         AS AGENTOFFERED 
      ,TRY_TO_NUMBER(t.value:inboundHandled::STRING,38,0)       AS INBOUNDHANDLED
      ,t.value:inboundTime::STRING                              AS INBOUNDTIME 
      ,t.value:inboundTalkTime::STRING                          AS INBOUNDTALKTIME
      ,t.value:inboundAvgTalkTime::STRING                       AS INBOUNDAVGTALKTIME 
      ,TRY_TO_NUMBER(t.value:outboundHandled::STRING,38,0)      AS OUTBOUNDHANDLED 
      ,t.value:outboundTime::STRING                             AS OUTBOUNDTIME 
      ,t.value:outboundTalkTime::STRING                         AS OUTBOUNDTALKTIME 
      ,t.value:outboundAvgTalkTime::STRING                      AS OUTBOUNDAVGTALKTIME 
      ,TRY_TO_NUMBER(t.value:totalHandled::STRING,38,0)         AS TOTALHANDLED 
      ,t.value:totalTalkTime::STRING                            AS TOTALTALKTIME 
      ,t.value:totalAvgTalkTime::STRING                         AS TOTAVGTALKTIME 
      ,t.value:totalAvgHandleTime::STRING                       AS TOTALAVGHANDLETIME
      ,t.value:consultTime::STRING                              AS CONSULTTIME 
      ,t.value:availableTime::STRING                            AS AVAILABLETIME 
      ,t.value:unavailableTime::STRING                          AS UNAVAILABLETIME 
      ,t.value:acwTime::STRING                                  AS ACWTIME 
      ,TRY_TO_NUMBER(t.value:refused::STRING,38,0)              AS REFUSED 
      ,TRY_TO_NUMBER(t.value:percentRefused::STRING,6,2)/100    AS PERCENTREFUSED 
      ,t.value:loginTime::STRING                                AS LOGINTIME 
      ,TRY_TO_NUMBER(t.value:workingRate::STRING,6,2)/100       AS WORKINGRATE 
      ,TRY_TO_NUMBER(t.value:occupancy::STRING,6,2)/100         AS OCCUPANCY 
      ,CURRENT_USER                                             AS etl_inserted_by
      ,CURRENT_TIMESTAMP                                        AS etl_inserted_date
  FROM cte
      ,LATERAL FLATTEN(input => PARSE_JSON(ROWDATA)) AS t
WHERE AGENTID IS NOT NULL AND TEAMID IS NOT NULL  
QUALIFY ROW_NUMBER() OVER (PARTITION BY AGENTID, TEAMID ORDER BY ETL_INSERTED_DATE DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_incontact_etl.vw_agents_performance;