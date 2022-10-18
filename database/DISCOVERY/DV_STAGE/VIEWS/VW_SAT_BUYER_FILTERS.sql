/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_buyer_filters AS
SELECT SHA1(UPPER(TRIM(buyer)))        AS buyer_key
        ,buyer                         AS buyer_id
        ,AMI_Min
        ,AMI_Max
        ,Avg_AVM_Min
        ,Avg_AVM_Max
        ,Avg_AVM_Rent_Min
        ,Avg_AVM_Rent_Max
        ,Baths_Min
        ,Baths_Max
        ,Beds_Min
        ,Beds_Max
        ,Crime_Score_Max
        ,Exclude_Cabin
        ,Exclude_Code_Violations
        ,Exclude_Condo
        ,Exclude_Duplex
        ,Exclude_Fire_Damage
        ,Exclude_Flood_Zone
        ,Exclude_Freeway
        ,Exclude_Gated
        ,Exclude_HOA_Rent_Restrict
        ,Exclude_Industrial
        ,Exclude_Manufactured
        ,Exclude_Pool
        ,Exclude_Senior_Housing
        ,Exclude_Septic
        ,Exclude_Solar
        ,Exclude_Townhome
        ,Exclude_Train
        ,Exclude_Well
        ,Garage_Spots_Min
        ,Garage_Spots_Max
        ,HC_Rent_Min
        ,HC_Rent_Max
        ,HC_Val_Min
        ,HC_Val_Max
        ,HPA_Min
        ,HPA_Max
        ,Lot_Size_Min
        ,Lot_Size_Max
        ,Max_Bid_Min
        ,Max_Bid_Max
        ,Purchase_Price_Min
        ,Purchase_Price_Max
        ,School_Score_Min
        ,Sq_Ft_Min
        ,Sq_Ft_Max
        ,Yr_Built_Min
        ,Yr_Built_Max
        ,Z_Rent_Min
        ,Z_Rent_Max
        ,Zestimate_Min
        ,Zestimate_Max
        ,IS_ACTIVE 
        ,etl_inserted_date
        ,etl_inserted_by
        ,is_current
        ,hash_diff_key
FROM raw_admin.buyer_filter_criteria 
WHERE is_current = TRUE 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_sat_buyer_filters;