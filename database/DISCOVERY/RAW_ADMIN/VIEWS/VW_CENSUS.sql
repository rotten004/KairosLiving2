/*CHANGE*/
CREATE OR REPLACE VIEW RAW_ADMIN.VW_CENSUS AS 
SELECT FULL_TRACT                                      
	,STATE_CODE                                     
	,COUNTRY_CODE                                   
	,TRACT_CODE_1                                    
	,TRACT_CODE_2                                   
	,FULL_TRACT_2                                   
	,TRACT_INCOME_LEVEL                             
	,DISTRESSED_OR_UNDERSERVED                      
	,TRACT_MEDIAN_FAMILY_INCOME_PCT                             
	,_2019_FFIEC_EST_MSA_MD_NON_MSA_MD_MEDIAN_FAMILY_INCOME     
	,_2019_EST_TRACT_MEDIAN_FAMILY_INCOME                       
	,_2015_TRACT_MEDIAN_FAMILY_INCOME               
	,TRACT_POPULATION                               
	,TRACT_MINORITY_PCT                             
	,MINORITY_POPULATION                            
	,OWNER_OCCUPIED_UNITS                           
	,_1_TO_4_FAMILY_UNITS                           
	,COUNTRY_CODE_2                                 
	,TRACT_CODE_DOUBLE                              
	,TRACT_INCOME_LEVEL_2                                       
	,_2015_MSA_MD_STATEWIDE_NON_MSA_MD_MEDIAN_FAMILY_INCOME_2   
	,_2019_FFIEC_EST_MSA_MD_NON_MSA_MD_MEDIAN_FAMILY_INCOME_2   
	,PCT_BELOW_POVERTY_LINE                                     
	,TRACT_MEDIAN_FAMILY_INCOME_PCT_3               
	,_2015_TRACT_MEDIAN_FAMILY_INCOME_2             
	,_2019_EST_TRACT_MEDIAN_FAMILY_INCOME_2         
	,_2015_TRACT_MEDIAN_HOUSEHOLD_INCOME_2          
	,COUNTRY_CODE_3                                 
	,TRACT_CODE_3                                   
	,TRACT_POPULATION_2                             
	,TRACT_MINOIRTY_PCT_2                           
	,NUMBER_FAMILIES                                
	,NUMBER_HOUSE_HOLDS                             
	,NON_HISP_WHITE_POPULATION                      
	,TRACT_MINOIRTY_POPULATION_3                    
	,AMERICAN_INDIAN_POPULATION                     
	,ASIAN_HAWAIIAN_PACIFIC_ISLANDER_POPULATION     
	,BLACK_POPULATION                               
	,HISPANIC_POPULATION                            
	,OTHER_POPULATION_TWO_OR_MORE_RACES             
	,COUNTRY_CODE_4                                 
	,TRACT_CODE_4                                   
	,TOTAL_HOUSING_UNITS_2                          
	,_1_TO_4_FAMILY_UNITS_2                         
	,MEDIAN_HOUSE_AGE_YEARS                         
	,INSIDE_PRINCIPAL_CITY                          
	,OWNER_OCCUPIED_UNITS_3                         
	,VACANT_UNITS                                   
	,OWNER_OCCUPIED_1_TO_4_FAMILY_UNITS             
	,RENTER_OCCUPIED_UNITS_2                        									 
	,ETL_INSERTED_DATE  
	,ETL_INSERTED_BY  
	,TRUE AS IS_CURRENT                        
      ,TRUE AS IS_ACTIVE 
  FROM RAW_ADMIN_ETL.CENSUS

UNION 

SELECT o.FULL_TRACT                                      
	,o.STATE_CODE                                     
	,o.COUNTRY_CODE                                   
	,o.TRACT_CODE_1                                    
	,o.TRACT_CODE_2                                   
	,o.FULL_TRACT_2                                   
	,o.TRACT_INCOME_LEVEL                             
	,o.DISTRESSED_OR_UNDERSERVED                      
	,o.TRACT_MEDIAN_FAMILY_INCOME_PCT                             
	,o._2019_FFIEC_EST_MSA_MD_NON_MSA_MD_MEDIAN_FAMILY_INCOME     
	,o._2019_EST_TRACT_MEDIAN_FAMILY_INCOME                       
	,o._2015_TRACT_MEDIAN_FAMILY_INCOME               
	,o.TRACT_POPULATION                               
	,o.TRACT_MINORITY_PCT                             
	,o.MINORITY_POPULATION                            
	,o.OWNER_OCCUPIED_UNITS                           
	,o._1_TO_4_FAMILY_UNITS                           
	,o.COUNTRY_CODE_2                                 
	,o.TRACT_CODE_DOUBLE                              
	,o.TRACT_INCOME_LEVEL_2                                       
	,o._2015_MSA_MD_STATEWIDE_NON_MSA_MD_MEDIAN_FAMILY_INCOME_2   
	,o._2019_FFIEC_EST_MSA_MD_NON_MSA_MD_MEDIAN_FAMILY_INCOME_2   
	,o.PCT_BELOW_POVERTY_LINE                                     
	,o.TRACT_MEDIAN_FAMILY_INCOME_PCT_3               
	,o._2015_TRACT_MEDIAN_FAMILY_INCOME_2             
	,o._2019_EST_TRACT_MEDIAN_FAMILY_INCOME_2         
	,o._2015_TRACT_MEDIAN_HOUSEHOLD_INCOME_2          
	,o.COUNTRY_CODE_3                                 
	,o.TRACT_CODE_3                                   
	,o.TRACT_POPULATION_2                             
	,o.TRACT_MINOIRTY_PCT_2                           
	,o.NUMBER_FAMILIES                                
	,o.NUMBER_HOUSE_HOLDS                             
	,o.NON_HISP_WHITE_POPULATION                      
	,o.TRACT_MINOIRTY_POPULATION_3                    
	,o.AMERICAN_INDIAN_POPULATION                     
	,o.ASIAN_HAWAIIAN_PACIFIC_ISLANDER_POPULATION     
	,o.BLACK_POPULATION                               
	,o.HISPANIC_POPULATION                            
	,o.OTHER_POPULATION_TWO_OR_MORE_RACES             
	,o.COUNTRY_CODE_4                                 
	,o.TRACT_CODE_4                                   
	,o.TOTAL_HOUSING_UNITS_2                          
	,o._1_TO_4_FAMILY_UNITS_2                         
	,o.MEDIAN_HOUSE_AGE_YEARS                         
	,o.INSIDE_PRINCIPAL_CITY                          
	,o.OWNER_OCCUPIED_UNITS_3                         
	,o.VACANT_UNITS                                   
	,o.OWNER_OCCUPIED_1_TO_4_FAMILY_UNITS             
	,o.RENTER_OCCUPIED_UNITS_2                        									 
    ,CURRENT_TIMESTAMP::timestamp_ntz(9)                                                    AS ETL_INSERTED_DATE
    ,CURRENT_USER()                                                                         AS ETL_INSERTED_BY
 	,o.IS_CURRENT                        
      ,FALSE AS IS_ACTIVE 
  FROM RAW_ADMIN.CENSUS AS o 
  LEFT JOIN RAW_ADMIN_ETL.CENSUS AS n ON n.FULL_TRACT = o.FULL_TRACT 
WHERE o.is_current = TRUE  AND n.full_tract IS NULL 
;

/*ROLLBACK*/
SELECT 1;