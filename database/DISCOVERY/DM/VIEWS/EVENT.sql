/*CHANGE*/
CREATE OR REPLACE VIEW DM."Event" AS 
SELECT UNIQUE_ID AS "Unique ID"
      ,SOURCE_SYSTEM AS "Source System"
      ,SOURCE_ID AS "Source ID"
      ,PROPERTY_KEY AS "Property Key"
      ,PROPERTY_ID AS "Property ID"
      ,UNIT_ID AS "Unit ID"
      ,LAST_PROSPECT_ID AS "Last Prospect ID"
      ,LAST_RESIDENT_ID AS "Last Resident ID"
      ,EVENT_DATE AS "Event Date"
      ,EVENT_CATEGORY AS "Event Category"
      ,EVENT_TYPE AS "Event Type"
      ,EVENT_SOURCE AS "Event Source"
      ,EVENT_SUBJECT AS "Event Subject"
      ,EVENT_MEDIA AS "Event Media"
      ,CONTACT_NAME AS "Contact Name"
      ,CONTACT_EMAIL AS "Contact Email"
      ,CONTACT_PHONE AS "Contact Phone"
      ,AGENT_ID AS "Agent ID"
      ,AGENT_NAME AS "Agent Name"
      ,AGENT_EMAIL AS "Agent Email" 
FROM DM.FACT_EVENT;

/*ROLLBACK*/
DROP VIEW IF EXISTS DM."Event";