/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_buyer_filters AS
SELECT 
        SHA1(buyer)         AS buyer_key,
        buyer               AS buyer_id,
        ami_min,
        ami_max,
        avg_avm_min,
        avg_avm_max,
        avg_avm_rent_min,
        avg_avm_rent_max,
        baths_min,
        baths_max,
        beds_min,
        beds_max,
        garage_spots_min,
        garage_spots_max,
        hc_rent_min,
        hc_rent_max,
        hc_val_min,
        hc_val_max,
        lot_size_min,
        lot_size_max,
        max_bid_min,
        max_bid_max,
        pool_required,
        purchase_price_min,
        purchase_price_max,
        sq_ft_min,
        sq_ft_max,
        yr_built_min,
        yr_built_max,
        z_rent_min,
        z_rent_max,
        zestimate_min,
        zestimate_max,
        etl_inserted_date,
        etl_inserted_by,
        is_current,
        hash_diff_key
FROM admin.buyer_filter_criteria;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_sat_buyer_filters;