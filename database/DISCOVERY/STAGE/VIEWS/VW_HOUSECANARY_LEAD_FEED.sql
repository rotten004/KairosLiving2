/*CHANGE*/
CREATE OR REPLACE VIEW stage.vw_housecanary_lead_feed 
AS 
SELECT * 
  FROM stage.housecanary_lead_feed
 WHERE id IS NOT NULL 
   AND id <> 'UNKNOWN'
QUALIFY ROW_NUMBER() OVER (PARTITION BY id ORDER BY recorded_at DESC) = 1
;

/*ROLLBACK*/
select 1;