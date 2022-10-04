/*CHANGE*/
CREATE OR REPLACE VIEW RAW_RENTLY.VW_PROPERTIES_STATUS_HISTORY_HISTORY_SQL AS 
WITH cte AS (
    SELECT unit, max(id) AS id FROM raw_rently_history_etl.custom_properties WHERE unit IS NOT NULL GROUP BY unit
)
SELECT cte.id                                                                   AS id
      ,h.date                                                                   AS status_date 
      ,IFF(h.status_title IN ('Inactive', 'Archived', 'Leased'), FALSE, TRUE)   AS active 
      ,h.status_title
      ,h.price 
      ,h.etl_inserted_date
      ,h.etl_inserted_by
  FROM raw_rently_history_etl.rentlydailystatus AS h 
  JOIN cte ON cte.unit = h.unit 
QUALIFY ROW_NUMBER() OVER (PARTITION BY id, status_date ORDER BY active ASC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_RENTLY.VW_PROPERTIES_STATUS_HISTORY_HISTORY_HISTORY_SQL;