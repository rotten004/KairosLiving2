/*CHANGE*/
INSERT OVERWRITE INTO stage.google_clean_address
SELECT *, -1
  FROM stage.vw_google_clean_address__insert AS buybox
 WHERE buybox.original_address_id NOT IN (SELECT original_address_id FROM google.clean_address);

INSERT OVERWRITE INTO google.clean_address
SELECT * FROM stage.vw_google_clean_address; 

UPDATE google.clean_address 
   SET etl_inserted_date = '2021-02-09'
 WHERE etl_task_key = -1;

/*ROLLBACK*/
SELECT 1;