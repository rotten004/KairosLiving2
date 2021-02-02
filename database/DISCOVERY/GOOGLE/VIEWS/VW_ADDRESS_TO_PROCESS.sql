/*CHANGE*/
CREATE OR REPLACE VIEW google.vw_address_to_process AS
SELECT DISTINCT formatted_address AS address
  FROM google.clean_address
 WHERE IS_PROCESSED = FALSE
   AND IS_CURRENT = TRUE
   QUALIFY ROW_NUMBER() OVER (ORDER BY place_id) < 5000
;

/*ROLLBACK*/
DROP VIEW IF EXISTS google.vw_address_to_process;