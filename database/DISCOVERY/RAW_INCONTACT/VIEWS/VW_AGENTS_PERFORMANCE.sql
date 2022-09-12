/*CHANGE*/
CREATE OR REPLACE VIEW RAW_INCONTACT.VW_AGENTS_PERFORMANCE AS 
SELECT AGENTID 
      ,TEAMID 
      ,STARTDATE 
      ,ENDDATE 
      ,AGENTOFFERED 
      ,INBOUNDHANDLED 
      ,INBOUNDTIME 
      ,utility.fn_incontact_time_in_seconds(INBOUNDTIME)            AS INBOUNDTIMESEC
      ,INBOUNDTALKTIME
      ,utility.fn_incontact_time_in_seconds(INBOUNDTALKTIME)        AS INBOUNDTALKTIMESEC 
      ,INBOUNDAVGTALKTIME
      ,utility.fn_incontact_time_in_seconds(INBOUNDAVGTALKTIME)     AS INBOUNDAVGTALKTIMESEC
      ,OUTBOUNDHANDLED 
      ,OUTBOUNDTIME
      ,utility.fn_incontact_time_in_seconds(OUTBOUNDTIME)           AS OUTBOUNDTIMESEC 
      ,OUTBOUNDTALKTIME
      ,utility.fn_incontact_time_in_seconds(OUTBOUNDTALKTIME)       AS OUTBOUNDTALKTIMESEC
      ,OUTBOUNDAVGTALKTIME
      ,utility.fn_incontact_time_in_seconds(OUTBOUNDAVGTALKTIME)    AS OUTBOUNDAVGTALKTIMESEC
      ,TOTALHANDLED 
      ,TOTALTALKTIME
      ,utility.fn_incontact_time_in_seconds(TOTALTALKTIME)          AS TOTALTALKTIMESEC
      ,TOTALAVGTALKTIME
      ,utility.fn_incontact_time_in_seconds(TOTALAVGTALKTIME)       AS TOTALAVGTALKTIMESEC
      ,TOTALAVGHANDLETIME
      ,utility.fn_incontact_time_in_seconds(TOTALAVGHANDLETIME)     AS TOTALAVGHANDLETIMESEC
      ,CONSULTTIME
      ,utility.fn_incontact_time_in_seconds(CONSULTTIME)            AS CONSULTTIMESEC
      ,AVAILABLETIME
      ,utility.fn_incontact_time_in_seconds(AVAILABLETIME)          AS AVAILABLETIMESEC 
      ,UNAVAILABLETIME
      ,utility.fn_incontact_time_in_seconds(UNAVAILABLETIME)        AS UNAVAILABLETIMESEC
      ,ACWTIME
      ,utility.fn_incontact_time_in_seconds(ACWTIME)                AS ACWTIMESEC  
      ,REFUSED 
      ,PERCENTREFUSED
      ,LOGINTIME
      ,utility.fn_incontact_time_in_seconds(LOGINTIME)              AS LOGINTIMESEC  
      ,WORKINGRATE
      ,OCCUPANCY
      ,ETL_INSERTED_BY
      ,ETL_INSERTED_DATE 
FROM RAW_INCONTACT_ETL.AGENTS_PERFORMANCE
;

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_INCONTACT.VW_AGENTS_PERFORMANCE;