/*CHANGE*/
CREATE OR REPLACE VIEW stage.vw_offmarket_zestimate_offmarket_zestimate__insert AS
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(metadata$filename, '/', 3), '_', 1), '')) AS address_full, 
       NULLIF(t.value:offMarketModel, '')                                    AS offmarket_zestimate, 
       CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                   AS etl_inserted_date, 
       CURRENT_USER()                                                        AS etl_inserted_by, 
       true                                                                  AS is_current 
  FROM @STAGE.AZSTAGE/OFFMARKET_ZESTIMATE/OFFMARKET_ZESTIMATE (FILE_FORMAT => 'STAGE.JSON_FORMAT') a, 
       LATERAL FLATTEN(INPUT => parse_json(a.$1:data)) t
;

/*ROLLBACK*/
SELECT 1;
