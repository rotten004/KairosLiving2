/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_PROPERTY_LEAD_DEAL_UPLOAD 
AS
SELECT DISTINCT 
        C.FORMATTED_ADDRESS_ID
        ,L.ADDRESS_FULL_ID                  AS ORIGINAL_ADDRESS_ID 
        ,L.ADDRESS
        ,L.CITY 
        ,L.STATE_CODE 
        ,L.ZIP    
        ,L.BATHROOMS          
        ,L.BEDROOMS          
        ,L.COMMUNITY_NAME  
        ,L.DEAL_SOURCE     
        ,L.DEAL_TYPE       
        ,NVL(L.EXTERNAL_ID, 'UNKNOWN')      AS EXTERNAL_ID     
        ,L.FLOORPLAN_MODEL    
        ,L.HAS_BACKYARD_PATIO      
        ,L.HAS_BASEMENT_FINISHED   
        ,L.HAS_BASEMENT_UNFINISHED 
        ,L.HAS_CARPET              
        ,L.HAS_CEILING_FANS
        ,L.HAS_FENCED_IN_YARD      
        ,L.HAS_FIREPLACE           
        ,L.HAS_GARBAGE_DISPOSAL    
        ,L.HAS_GRANITE_COUNTERTOPS 
        ,L.HAS_HARDWOOD_FLOORS     
        ,L.HAS_HIGH_CEILINGS       
        ,L.HAS_LARGE_BACKYARD      
        ,L.HAS_MASTER_SUITE        
        ,L.HAS_OPEN_LAYOUT_FLOORPLAN   
        ,L.HAS_SCREENED_IN_PORCH   
        ,L.HAS_STAINLESS_STEEL_APPLIANCES  
        ,L.HAS_STORM_SHELTER        
        ,L.HAS_WALK_IN_CLOSETS      
        ,L.HOA_FEE        
        ,L.HOA_FREQUENCY   
        ,L.HOME_WARRANTY_EXPIRATION_DATE   
        ,L.HOME_WARRANTY_TYPE      
        ,NVL(L.IBUYER_COMMENT, 'UNKNOWN')   AS IBUYER_COMMENT
        ,L.ETL_INSERTED_DATE                AS LEAD_DATE
        ,L.LEASE_END_DATE         
        ,L.LIST_PRICE              
        ,L.LOT_NUMBER      
        ,L.MSA             
        ,L.OCCUPANCY_V_O   
        ,TRY_TO_NUMBER(L.OFFER,38,0)        AS OFFER                       
        ,L.PIN             
        ,L.PORTFOLIO_TAG   
        ,L.PROPERTY_TYPE   
        ,L.REJECT_REASON            
        ,L.RENT_MONTHLY_IN_PLACE    
        ,L.RESULT          
        ,L.SOURCE_TYPE     
        ,L.SQUARE_FOOTAGE                 
        ,L.YEAR_BUILT     
        ,'DEAL UPLOAD'                      AS KL_SOURCE 
        ,'ONE OFF - DEAL UPLOAD'            AS SOURCE_NAME
        ,L.ETL_INSERTED_DATE
        ,L.ETL_INSERTED_BY
        ,TRUE                               AS IS_CURRENT 
FROM ONE_OFF.DEAL_UPLOAD  AS L 
JOIN GOOGLE.CLEAN_ADDRESS AS C ON C.ORIGINAL_ADDRESS_ID = L.ADDRESS_FULL_ID AND C.IS_PROCESSED = TRUE 
WHERE L.IS_CURRENT = TRUE 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DV_STAGE.VW_SAT_PROPERTY_LEAD_DEAL_UPLOAD
;