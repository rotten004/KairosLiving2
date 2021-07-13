/*CHANGE*/
CREATE OR REPLACE VIEW admin.vw_buyer_superfilters 
AS
SELECT MIN(NVL(AMI_Min,0.0))::NUMBER(38,1)                          AS AMI_Min
        ,MAX(NVL(AMI_Max,9999999999.9))::NUMBER(38,1)               AS AMI_Max
        ,MIN(NVL(Avg_AVM_Min,0.0))::NUMBER(38,1)                    AS Avg_AVM_Min 
        ,MAX(NVL(Avg_AVM_Max,9999999999.9))::NUMBER(38,1)           AS Avg_AVM_Max 
        ,MIN(NVL(Avg_AVM_Rent_Min,0.0))::NUMBER(38,1)               AS Avg_AVM_Rent_Min 
        ,MAX(NVL(Avg_AVM_Rent_Max,9999999999.9))::NUMBER(38,1)      AS Avg_AVM_Rent_Max 
        ,MIN(NVL(Baths_Min,0.0))::NUMBER(38,1)                      AS Baths_Min 
        ,MAX(NVL(Baths_Max,999.9))::NUMBER(38,1)                    AS Baths_Max 
        ,MIN(NVL(Beds_Min,0.0))::NUMBER(38,1)                       AS Beds_Min 
        ,MAX(NVL(Beds_Max,999.9))::NUMBER(38,1)                     AS Beds_Max 
        ,MAX(NVL(Crime_Score_Max,9999999999.9))::NUMBER(38,1)       AS Crime_Score_Max 
        ,MIN(NVL(Garage_Spots_Min,0.0))::NUMBER(38,1)               AS Garage_Spots_Min 
        ,MAX(NVL(Garage_Spots_Max,9999999.9))::NUMBER(38,1)         AS Garage_Spots_Max 
        ,MIN(NVL(HC_Rent_Min,0.0))::NUMBER(38,1)                    AS HC_Rent_Min 
        ,MAX(NVL(HC_Rent_Max,999999999.9))::NUMBER(38,1)            AS HC_Rent_Max 
        ,MIN(NVL(HC_Val_Min,0.0))::NUMBER(38,1)                     AS HC_Val_Min 
        ,MAX(NVL(HC_Val_Max,999999999.9))::NUMBER(38,1)             AS HC_Val_Max 
        ,MIN(NVL(HPA_Min,0.0))::NUMBER(38,1)                        AS HPA_Min 
        ,MAX(NVL(HPA_Max,999999999.9))::NUMBER(38,1)                AS HPA_Max 
        ,MIN(NVL(Lot_Size_Min,0.0))::NUMBER(38,1)                   AS Lot_Size_Min 
        ,MAX(NVL(Lot_Size_Max,999999999.9))::NUMBER(38,1)           AS Lot_Size_Max 
        ,MIN(NVL(Max_Bid_Min,0.0))::NUMBER(38,1)                    AS Max_Bid_Min 
        ,MAX(NVL(Max_Bid_Max,999999999.9))::NUMBER(38,1)            AS Max_Bid_Max 
        ,MIN(NVL(Purchase_Price_Min,0.0))::NUMBER(38,1)             AS Purchase_Price_Min 
        ,MAX(NVL(Purchase_Price_Max,999999999.9))::NUMBER(38,1)     AS Purchase_Price_Max 
        ,MIN(NVL(School_Score_Min,0.0))::NUMBER(38,1)               AS School_Score_Min 
        ,MIN(NVL(Sq_Ft_Min,0.0))::NUMBER(38,1)                      AS Sq_Ft_Min 
        ,MAX(NVL(Sq_Ft_Max,999999999.9))::NUMBER(38,1)              AS Sq_Ft_Max 
        ,MIN(NVL(Yr_Built_Min,0.0))::NUMBER(38,1)                   AS Yr_Built_Min 
        ,MAX(NVL(Yr_Built_Max,9999.9))::NUMBER(38,1)                AS Yr_Built_Max 
        ,MIN(NVL(Z_Rent_Min,0.0))::NUMBER(38,1)                     AS Z_Rent_Min 
        ,MAX(NVL(Z_Rent_Max,999999999.9))::NUMBER(38,1)             AS Z_Rent_Max 
        ,MIN(NVL(Zestimate_Min,0.0))::NUMBER(38,1)                  AS Zestimate_Min 
        ,MAX(NVL(Zestimate_Max,999999999.9))::NUMBER(38,1)          AS Zestimate_Max 
FROM admin.buyer_filter_criteria AS b 
JOIN dv.hub_buyer AS h ON h.buyer_name = b.buyer 
WHERE b.is_current = TRUE AND h.accepts_mls_ind = TRUE 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS admin.vw_buyer_superfilters;