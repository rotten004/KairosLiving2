/*CHANGE*/
CREATE OR REPLACE VIEW DM."Resident" AS  
SELECT RESIDENT_ID                  AS "Resident Id"
      ,RESIDENT_CODE                AS "Resident Code"
      ,RESIDENT_FIRST_NAME          AS "Resident First Name"
      ,RESIDENT_LAST_NAME           AS "Resident Last Name"
      ,INHERITED_ORGANIC            AS "Inherited Organic"
      ,PROSPECT_STATUS              AS "Prospect Status"
      ,RESIDENT_STATUS              AS "Resident Status"
      ,DERIVED_RESIDENT_STATUS      AS "Derived Resident Status"
      ,RESIDENT_OFFICE_PHONE_NUMBER AS "Resident Office Phone Number"
      ,RESIDENT_HOME_PHONE_NUMBER   AS "Resident Home Phone Number"
      ,RESIDENT_FAX_PHONE_NUMBER    AS "Resident Fax Phone Number"
      ,RESIDENT_CELL_PHONE_NUMBER   AS "Resident Cell Phone Number"
      ,RESIDENT_EMAIL_ADDRESS_ONE   AS "Resident Email Address One"
      ,RESIDENT_EMAIL_ADDRESS_TWO   AS "Resident Email Address Two"
      ,LEASE_SIGN_DATE              AS "Lease Sign Date"
      ,DEPOSIT_TYPE                 AS "Deposit Type"
      ,MOVE_IN_DATE                 AS "Move In Date"
      ,DERIVED_MOVE_IN_DATE         AS "Derived Move In Date"
      ,NOTICE_DATE                  AS "Notice Date"
      ,DERIVED_NOTICE_DATE          AS "Derived Notice Date"
      ,MOVE_OUT_DATE                AS "Move Out Date"
      ,CANCEL_MOVE_IN_DATE          AS "Cancel Move In Date" 
FROM DM.DIM_RESIDENT
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DM."Resident";