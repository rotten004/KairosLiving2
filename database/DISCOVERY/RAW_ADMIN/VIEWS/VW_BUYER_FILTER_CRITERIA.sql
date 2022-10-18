/*CHANGE*/
CREATE OR REPLACE VIEW RAW_ADMIN.VW_BUYER_FILTER_CRITERIA AS 
SELECT Buyer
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
	,ETL_INSERTED_DATE 
	,ETL_INSERTED_BY 
	,TRUE AS IS_CURRENT 
      ,TRUE AS IS_ACTIVE 
  FROM RAW_ADMIN_ETL.BUYER_FILTER_CRITERIA

UNION 

SELECT o.Buyer
    ,o.AMI_Min                    
    ,o.AMI_Max                    
    ,o.Avg_AVM_Min                
    ,o.Avg_AVM_Max                
    ,o.Avg_AVM_Rent_Min           
    ,o.Avg_AVM_Rent_Max           
    ,o.Baths_Min                  
    ,o.Baths_Max                  
    ,o.Beds_Min                   
    ,o.Beds_Max                   
    ,o.Crime_Score_Max	        
    ,o.Exclude_Cabin	            
    ,o.Exclude_Code_Violations	
    ,o.Exclude_Condo	            
    ,o.Exclude_Duplex	            
    ,o.Exclude_Fire_Damage	    
    ,o.Exclude_Flood_Zone	        
    ,o.Exclude_Freeway	        
    ,o.Exclude_Gated	            
    ,o.Exclude_HOA_Rent_Restrict	
    ,o.Exclude_Industrial	        
    ,o.Exclude_Manufactured	    
    ,o.Exclude_Pool               
    ,o.Exclude_Senior_Housing     
    ,o.Exclude_Septic	            
    ,o.Exclude_Solar	            
    ,o.Exclude_Townhome	        
    ,o.Exclude_Train	            
    ,o.Exclude_Well	            
    ,o.Garage_Spots_Min           
    ,o.Garage_Spots_Max           
    ,o.HC_Rent_Min                
    ,o.HC_Rent_Max                
    ,o.HC_Val_Min                 
    ,o.HC_Val_Max                 
    ,o.HPA_Min	                
    ,o.HPA_Max	                
    ,o.Lot_Size_Min               
    ,o.Lot_Size_Max               
    ,o.Max_Bid_Min                
    ,o.Max_Bid_Max                
    ,o.Purchase_Price_Min         
    ,o.Purchase_Price_Max         
    ,o.School_Score_Min	        
    ,o.Sq_Ft_Min                  
    ,o.Sq_Ft_Max                  
    ,o.Yr_Built_Min               
    ,o.Yr_Built_Max               
    ,o.Z_Rent_Min                 
    ,o.Z_Rent_Max                 
    ,o.Zestimate_Min              
    ,o.Zestimate_Max              
    ,CURRENT_TIMESTAMP::timestamp_ntz(9)                                                    AS ETL_INSERTED_DATE
    ,CURRENT_USER()                                                                         AS ETL_INSERTED_BY
 	  ,o.IS_CURRENT 
    ,FALSE AS IS_ACTIVE 
FROM RAW_ADMIN.BUYER_FILTER_CRITERIA AS o 
LEFT JOIN RAW_ADMIN_ETL.BUYER_FILTER_CRITERIA AS n ON n.buyer = o.buyer 
WHERE o.is_current = TRUE and n.buyer IS NULL 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_ADMIN_ETL.VW_BUYER_FILTER_CRITERIA;