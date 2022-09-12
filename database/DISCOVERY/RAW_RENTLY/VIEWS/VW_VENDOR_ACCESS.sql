/*CHANGE*/
CREATE OR REPLACE VIEW raw_rently.vw_vendor_access AS 
SELECT id,
       name,
       call_in_date,
       phone,
       property,
       lockbox,
       unit_number,
       accesstype,
       vendor_phone,
       vendor_email,
       etl_inserted_date,
       etl_inserted_by 
  FROM raw_rently_etl.vendor_access
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently.vw_vendor_access;