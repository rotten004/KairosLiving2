/*CHANGE*/
CREATE OR REPLACE VIEW DM."Work Order Invoice Details" AS 
SELECT WORK_ORDER_ID AS "Work Order ID"
      ,PROPERTY_KEY AS "Property Key"
      ,PROPERTY_ID AS "Property ID"
      ,UNIT_ID AS "Unit ID"
      ,RESIDENT_ID AS "Resident ID"
      ,VENDOR_ID AS "Vendor ID"
      ,ACCOUNT_ID AS "Account ID"
      ,INVOICE_ID AS "Invoice ID"
      ,INVOICE_DETAIL_ID AS "Invoice Detail ID"
      ,INVOICE_STATUS AS "Invoice Status"
      ,INVOICE_SOURCE AS "Invoice Source"
      ,INVOICE_DETAIL_AMOUNT AS "Invoice Detail Amount" 
FROM DM.FACT_WORK_ORDER_INVOICE_DETAILS;

/*ROLLBACK*/
DROP VIEW IF EXISTS DM."Work Order Invoice Details";