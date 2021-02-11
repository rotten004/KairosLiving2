/*CHANGE*/
CREATE OR REPLACE VIEW google.vw_address_to_process AS
/*** his query identifies the records that will be sent to the 3rd party APIs ***/
SELECT DISTINCT formatted_address AS address
  FROM google.clean_address
 WHERE is_processed = false
   QUALIFY ROW_NUMBER() OVER (ORDER BY place_id) < 5000
;

/*ROLLBACK*/
DROP VIEW IF EXISTS google.vw_address_to_process;