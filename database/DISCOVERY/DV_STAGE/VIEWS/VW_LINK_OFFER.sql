/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_link_offer AS 
WITH buyer AS (
    SELECT b.buyer_name,
           b.buyer_type,
           f.*
      FROM dv.hub_buyer b
      JOIN dv.sat_buyer_filters f
           ON f.buyer_key = b.buyer_key
           AND f.is_current = true
), lead AS (
    SELECT l.lead_key, 
           l.contact_key,
           l.salesforce_lead_id,
           l.salesforce_lead_status,
           l.property_key,
           l.etl_inserted_date,
           p.formatted_address_id,
           p.zip,
           s.deal_source,
           s.channel,
           COALESCE(NULLIF(s.baths,0), NULLIF(d.bath_total_count_hc,0), NULLIF(d.bath_total_count_ml,0)) AS calc_baths,
           COALESCE(NULLIF(s.beds,0), NULLIF(d.bedroom_count_hc,0), NULLIF(d.bedroom_count_ml,0)) AS calc_beds, 
           COALESCE(NULLIF(s.square_footage,0), NULLIF(d.building_square_feet_hc,0), NULLIF(d.building_square_feet_ml,0)) AS calc_square_feet,
           COALESCE(s.year_built, d.year_built_hc, d.year_built_ml) AS calc_year_built,
           s.list_price,
           s.property_type,
           d.property_site_acres_count,
           d.ami_median_income_households,
           d.estimated_rent,
           d.garage_car_count,
           d.water_delivery_type,
           d.flood_zone_code,
           m.estimated_arv,
           m.estimated_value,
           m.zestimate_amt,
           m.zestimate_rental_amt,
           m.assessment_total_value_hc,
           m.assessment_total_value_ml,
           m.rental_mean_amt,
           COALESCE(s.pool_ind, d.pool_ind) AS calc_pool_ind,
           s.septic_ind,
           s.sewage_ind
      FROM dv.link_lead l
      JOIN dv.hub_property p
           ON l.property_key = p.property_key
      JOIN dv.sat_property_details d
           ON d.property_key = p.property_key 
           AND d.is_current = true
      JOIN dv.sat_property_metrics m
           ON m.property_key = p.property_key 
           AND m.is_current = true
      JOIN dv.sat_property_source s
           ON s.property_key = p.property_key
           AND s.is_current = true
)
SELECT DISTINCT
       b.buyer_key,
       l.lead_key,
       l.property_key,
       l.contact_key,
       l.formatted_address_id,
       b.buyer_id,
       b.buyer_name,
       b.buyer_type,
       l.etl_inserted_date,
       CURRENT_USER() AS etl_inserted_by

  FROM lead l
  JOIN buyer b                       --creates a record per lead for each buyer
       ON 1=1
  JOIN dv.sat_buyer_zip_codes z      --filters to just appropriate zip codes for buyer   
       ON b.buyer_key = z.buyer_key
       AND l.zip = z.zip           

 WHERE calc_baths BETWEEN b.baths_min AND b.baths_max                                                   --Baths
   AND calc_beds BETWEEN b.beds_min AND b.beds_max                                                      --Beds
   AND calc_square_feet BETWEEN b.sq_ft_min AND b.sq_ft_max                                             --Square Feet
   AND l.property_site_acres_count BETWEEN b.lot_size_min AND b.lot_size_max                            --Lot Size
   AND calc_year_built BETWEEN b.yr_built_min AND b.yr_built_max                                        --Year Built
   AND l.ami_median_income_households BETWEEN b.ami_min AND b.ami_max                                   --AMI
   AND l.zestimate_amt BETWEEN b.zestimate_min AND b.zestimate_max                                      --Zestimate
   AND l.zestimate_rental_amt BETWEEN b.z_rent_min AND b.z_rent_max                                     --Zestimate Rent ??
   AND l.assessment_total_value_hc BETWEEN b.hc_val_min AND b.hc_val_max                                --HC Value ??
   AND l.list_price BETWEEN b.purchase_price_min AND b.purchase_price_max                               --List Price
   AND l.estimated_arv BETWEEN b.avg_avm_min AND b.avg_avm_max                                          --Estimated AVM
   AND l.estimated_rent BETWEEN b.avg_avm_rent_min AND b.avg_avm_rent_max                               --Estimated Rent     
   AND l.rental_mean_amt BETWEEN b.hc_rent_min AND b.hc_rent_max                                        --HC Rental Mean
   AND l.garage_car_count BETWEEN b.garage_spots_min AND b.garage_spots_max                             --Garage Spots
   
   AND (NVL(b.exclude_pool,false) = false OR NVL(calc_pool_ind,false) = false)                          --Pool Ind
   AND (NVL(b.exclude_septic,false) = false OR NVL(l.septic_ind,false) = false)                         --Septic Ind
   AND (NVL(b.exclude_well,false) = false OR NVL(l.water_delivery_type,'xxx') <> 'well')                --Well
   AND (NVL(b.exclude_townhome,false) = false OR NVL(l.property_type,'xxx') <> 'Townhome')              --Townhome
   AND (NVL(b.exclude_condo,false) = false OR NVL(l.property_type,'xxx') <> 'Condominium')              --Condo          --no data to test
   AND (NVL(b.exclude_duplex,false) = false OR NVL(l.property_type,'xxx') <> 'Multi Family')            --Duplex         --no data to test
   AND (NVL(b.exclude_flood_zone,false) = false OR l.flood_zone_code IS NULL)                           --flood zone
; 

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_link_offer;