/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ADMIN_BUYER_FILTER_CRITERIA AS 
WITH SRC AS (
    SELECT SHA1(CONCAT(TRIM(UPPER(BUYER)),'|',ETL_INSERTED_DATE::STRING))    AS TABLE_KEY
            ,*
            ,SHA1(UPPER(CONCAT_WS('|'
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
                                ,Exclude_Cabin::STRING
                                ,Exclude_Code_Violations::STRING
                                ,Exclude_Condo::STRING
                                ,Exclude_Duplex::STRING
                                ,Exclude_Fire_Damage::STRING
                                ,Exclude_Flood_Zone::STRING
                                ,Exclude_Freeway::STRING
                                ,Exclude_Gated::STRING
                                ,Exclude_HOA_Rent_Restrict::STRING
                                ,Exclude_Industrial::STRING
                                ,Exclude_Manufactured::STRING
                                ,Exclude_Pool::STRING
                                ,Exclude_Senior_Housing::STRING
                                ,Exclude_Septic::STRING
                                ,Exclude_Solar::STRING
                                ,Exclude_Townhome::STRING
                                ,Exclude_Train::STRING
                                ,Exclude_Well::STRING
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
                                                ))) AS HASH_DIFF_KEY
    FROM STAGE.ADMIN_BUYER_FILTER_CRITERIA
)
                                ,TGT AS (
    SELECT *
    FROM ADMIN.BUYER_FILTER_CRITERIA
    WHERE IS_CURRENT = TRUE 
)
-- ALL TARGET RECORDS THAT AREN'T CURRENT AND WON'T BE INCLUDED IN UPDATES
SELECT *
FROM ADMIN.BUYER_FILTER_CRITERIA
WHERE IS_CURRENT = FALSE

UNION ALL

--ALL SOURCE RECORDS NOT CURRENTLY FOUND IN TARGET OR WHOSE VALUES HAVE BEEN UPDATED
SELECT SRC.*
FROM SRC
LEFT JOIN TGT ON TGT.BUYER = SRC.BUYER 
WHERE TGT.TABLE_KEY IS NULL OR SRC.HASH_DIFF_KEY <> TGT.HASH_DIFF_KEY 

UNION ALL

--CURRENT TARGET RECORDS NOT FOUND IN SOURCE 
SELECT TGT.*
FROM TGT
LEFT JOIN SRC ON SRC.BUYER = TGT.BUYER 
WHERE SRC.TABLE_KEY IS NULL OR TGT.HASH_DIFF_KEY = SRC.HASH_DIFF_KEY

UNION ALL

--ALL TARGET RECORDS WITH CHANGES IN THE SOURCE, IS_CURRENT VALUE WILL BE UPDATED TO FALSE 
SELECT TGT.TABLE_KEY
        ,TGT.Buyer
        ,TGT.AMI_Min
        ,TGT.AMI_Max
        ,TGT.Avg_AVM_Min
        ,TGT.Avg_AVM_Max
        ,TGT.Avg_AVM_Rent_Min
        ,TGT.Avg_AVM_Rent_Max
        ,TGT.Baths_Min
        ,TGT.Baths_Max
        ,TGT.Beds_Min
        ,TGT.Beds_Max
        ,TGT.Crime_Score_Max
        ,TGT.Exclude_Cabin
        ,TGT.Exclude_Code_Violations
        ,TGT.Exclude_Condo
        ,TGT.Exclude_Duplex
        ,TGT.Exclude_Fire_Damage
        ,TGT.Exclude_Flood_Zone
        ,TGT.Exclude_Freeway
        ,TGT.Exclude_Gated
        ,TGT.Exclude_HOA_Rent_Restrict
        ,TGT.Exclude_Industrial
        ,TGT.Exclude_Manufactured
        ,TGT.Exclude_Pool
        ,TGT.Exclude_Senior_Housing
        ,TGT.Exclude_Septic
        ,TGT.Exclude_Solar
        ,TGT.Exclude_Townhome
        ,TGT.Exclude_Train
        ,TGT.Exclude_Well
        ,TGT.Garage_Spots_Min
        ,TGT.Garage_Spots_Max
        ,TGT.HC_Rent_Min
        ,TGT.HC_Rent_Max
        ,TGT.HC_Val_Min
        ,TGT.HC_Val_Max
        ,TGT.HPA_Min
        ,TGT.HPA_Max
        ,TGT.Lot_Size_Min
        ,TGT.Lot_Size_Max
        ,TGT.Max_Bid_Min
        ,TGT.Max_Bid_Max
        ,TGT.Purchase_Price_Min
        ,TGT.Purchase_Price_Max
        ,TGT.School_Score_Min
        ,TGT.Sq_Ft_Min
        ,TGT.Sq_Ft_Max
        ,TGT.Yr_Built_Min
        ,TGT.Yr_Built_Max
        ,TGT.Z_Rent_Min
        ,TGT.Z_Rent_Max
        ,TGT.Zestimate_Min
        ,TGT.Zestimate_Max
        ,TGT.ETL_INSERTED_DATE
        ,TGT.ETL_INSERTED_BY
        ,FALSE                              AS IS_CURRENT
        ,TGT.ETL_TASK_KEY
        ,TGT.HASH_DIFF_KEY
FROM TGT
JOIN SRC ON SRC.BUYER = TGT.BUYER 
WHERE TGT.HASH_DIFF_KEY <> SRC.HASH_DIFF_KEY
;

/*ROLLBACK*/
SELECT 1;