/*CHANGE*/
CREATE OR REPLACE VIEW DM."Contact" AS 
SELECT CONTACT_EMAIL AS "Contact Email"
      ,CONTACT_NAME AS "Contact Name"
      ,CONTACT_PHONE AS "Contact Phone"
      ,LAST_PROSPECT_ID AS "Last Prospect ID"
      ,LAST_RESIDENT_ID AS "Last Resident ID"
      ,LAST_VENDOR_ID AS "Last Vendor ID"
      ,LAST_EMPLOYEE_ID AS "Last Employee ID"
      ,LAST_FRESHDESK_ID AS "Last Freshdesk ID"
      ,LAST_INCONTACT_ID AS "Last Incontact ID"
      ,BEST_CONTACT_SOURCE AS "Best Contact Source"
      ,FIRST_PROSPECT_CREATED_DATE AS "First Prospect Created Date"
      ,FIRST_MOVE_IN_DATE AS "First Move In Date"
      ,PROSPECT_RECORDS AS "Prospect Records"
      ,TENANT_RECORDS AS "Tenant Records" 
FROM DM.DIM_CONTACT;

/*ROLLBACK*/
DROP VIEW IF EXISTS DM."Contact";