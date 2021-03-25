/*CHANGE*/
--INITIAL LOAD

DELETE FROM utility.merge_control WHERE target_table = 'DV.HUB_CONTACT';

TRUNCATE TABLE dv.hub_contact;
CREATE OR REPLACE TABLE dv_stage.hub_contact_tmp AS 
SELECT agent_key as contact_key,
       listing_office_name,
       listing_agent_name as contact_name,
       listing_agent_phone as contact_phone,
       listing_agent_email as contact_email,
       etl_inserted_date,
       etl_inserted_by,
       etl_task_key,
       hash_diff_key
  FROM datahub_prod.dv.hub_agent;

CALL UTILITY.PROC_MERGE('DV_STAGE.HUB_CONTACT_TMP','DV.HUB_CONTACT','TYPE1', '{"FORCE_BUILD":true,"USE_INSERTED_DATE_FROM_SRC":true}');
DROP TABLE IF EXISTS dv_stage.hub_contact_tmp;


--ONGOING LOAD (use from ADF)
CALL UTILITY.PROC_MERGE('DV_STAGE.VW_HUB_CONTACT','DV.HUB_CONTACT','TYPE1', '{"TASK_KEY":-2}');


/*ROLLBACK*/
