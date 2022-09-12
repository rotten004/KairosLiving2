/*CHANGE*/
CREATE OR REPLACE VIEW raw_rently.vw_lockboxes AS (
SELECT lockbox,
       address,
       unit_number,
       account,
       memo,
       last_activity,
       created_at,
       updated_at,
       assigned_at,
       manager_id,
       last_unshackle_agent,
       extended_codes,
       is_lockbox,
	     etl_inserted_date,
       etl_inserted_by 
  FROM raw_rently_etl.lockboxes
)
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently.vw_lockboxes;