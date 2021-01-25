-- INSERT INTO datahub_prod.stage.sat_property_one_off 
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_one_off AS
SELECT DISTINCT Nvl(Coalesce(C.formatted_address, L.address), 'UNKNOWN')    AS                 ADDRESS, 
                Upper(Nvl(C.original_address, 'UKNOWN'))                    AS                 ORIGINAL_ADDRESS, 
                Upper(REPLACE(Trim(REPLACE(Nvl(Coalesce(C.formatted_address,Concat(L.address, '-',L.city,'-',L.state_code, 
                                       '-', L.zip)),'UNKNOWN'), ',', '')), ' ', '-'))        AS                 FORMATTED_ADDRESS, 
                C.street_number                                             AS                 STREET_NUMBER, 
                C.street_name                                               AS                 STREET_NAME, 
                Coalesce(C.city, L.city)                                    AS                 CITY, 
                Coalesce(C.state_code, L.state_code)                        AS                 STATE_CODE, 
                Coalesce(C.zip, L.zip)                                      AS                 ZIP, 
                C.county                                                    AS                 COUNTY, 
                C.latitude                                                  AS                 LAT, 
                C.longitude                                                 AS                 LONG, 
                L.msa                                                       AS                 MSA, 
                L.pin                                                       AS                 PIN, 
                L.bedrooms                                                  AS                 BEDROOMS, 
                L.bathrooms                                                 AS                 BATHROOMS, 
                L.square_footage                                            AS                 SQUARE_FOOTAGE, 
                L.year_built                                                AS                 YEAR_BUILT, 
                L.deal_type                                                 AS                 DEAL_TYPE, 
                L.property_type                                             AS                 PROPERTY_TYPE, 
                L.deal_source                                               AS                 DEAL_SOURCE, 
                L.source_type                                               AS                 SOURCE_TYPE, 
                Nvl(NULL, 'UNKNOWN')                                        AS                 EXTERNAL_ID, 
                L.occupancy_v_o                                             AS                 OCCUPANCY_V_O, 
                L.leas_end_date                                             AS                 LEASE_END_DATE, 
                L.rent_monthly_in_place                                     AS                 RENT_MONTHLY_IN_PLACE, 
                L.list_price                                                AS                 LIST_PRICE, 
                L.hoa_fee                                                   AS                 HOA_FEE, 
                L.hoa_frequency                                             AS                 HOA_FREQUENCY, 
                L.portfolio_tag                                             AS                 PORTFOLIO_TAG, 
                'DEAL UPLOAD'                                               AS                 KL_SOURCE, 
                Nvl(NULL, 'UNKNOWN')                                        AS                 IBUYER_COMMENT, 
                NULL                                                        AS                 OFFER, 
                'ONE OFF - DEAL UPLOAD'                                     AS                 SOURCE_NAME, 
                L.etl_inserted_date                                         AS                 LEAD_DATE, 
                -- @taskkey                                                    AS                 ETL_TASK_KEY, 
                Convert_timezone('UTC', CURRENT_TIMESTAMP) :: timestamp_ntz AS                 ETL_INSERTED_DATE, 
                CURRENT_USER                                                AS                 ETL_INSERTED_BY, 
                1                                                           AS                 IS_CURRENT 
FROM   one_off.deal_upload L 
       LEFT JOIN google.clean_address C 
              ON Upper(C.original_address) = Upper( 
                 Concat(REPLACE(L.address, ' ' 
                        , '-'), 
                 '-', 
                 L.city, '-', L.state_code, '-', 
                 L.zip)) 
WHERE  1=1
    --    AND ( L.etl_inserted_date >= To_timestamp('@CDCMinDate') 
    --       OR C.etl_inserted_date >= To_timestamp('@CDCMinDate') ) 
       AND C.is_processed = true 
       AND L.is_current = true ;