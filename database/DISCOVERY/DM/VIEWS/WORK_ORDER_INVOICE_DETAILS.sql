/*CHANGE*/
CREATE OR REPLACE VIEW DM."Work Order Invoice Details" AS  
SELECT WORK_ORDER_ID            AS "Work Order Id"
      ,PROPERTY_KEY             AS "Property Key"
      ,PROPERTY_ID              AS "Property Id"
      ,UNIT_ID                  AS "Unit Id"
      ,RESIDENT_ID              AS "Resident Id"
      ,VENDOR_ID                AS "Vendor Id"
      ,ACCOUNT_ID               AS "Account Id"
      ,INVOICE_ID               AS "Invoice Id"
      ,INVOICE_DETAIL_ID        AS "Invoice Detail Id"
      ,INVOICE_STATUS           AS "Invoice Status"
      ,INVOICE_SOURCE           AS "Invoice Source"
      ,INVOICE_DETAIL_AMOUNT    AS "Invoice Detail Amount" 
FROM DM.FACT_WORK_ORDER_INVOICE_DETAILS
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DM."Work Order Invoice Details";