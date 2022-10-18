/*CHANGE*/
CREATE OR REPLACE VIEW RAW_ADMIN.VW_BUYER_GLOBAL_ASSUMPTIONS AS 
SELECT BUYER_ID	                               
    ,TYPE	                                            
    ,AMORTIZATION_MONTHS                                  
    ,ANNUAL_VACANT_UTILITIES_AMT                        
    ,AUCTION_COSTS_AMT                                  
    ,BAD_DEBT_PCT	                                    
    ,BD_RESERVE_IND	                                    
    ,CAPEX_AMT	                                        
    ,CLOSING_COSTS_AMT                                  
    ,DAYS_ON_MARKET                                     
    ,DILIGENCE_COSTS_AMT                                
    ,EQUITY_PARTNER_PROMOTE_INITIAL_PCT                 
    ,EQUITY_PARTNER_PROMOTE_SECOND_PCT                  
    ,EQUITY_PARTNER_PROMOTE_THIRD_PCT                   
    ,EXIT_CAP_PCT	                                    
    ,EXIT_COSTS_PCT	                                    
    ,EXPENSE_GROWTH_PCT	                                
    ,HC_Z_RENT_BASIS_PCT	                            
    ,HOLD_TERM	                                        
    ,I_O_PERIOD_MONTHS                                   
    ,INITIAL_VACANCY_TERM	                            
    ,INTEREST_EXPENSE_PCT	                            
    ,INTEREST_RATE_SPREAD_PCT	                        
    ,KAIROS_PROMOTE_INITIAL_PCT	                        
    ,KAIROS_PROMOTE_SECOND_PCT	                        
    ,KAIROS_PROMOTE_THIRD_PCT                           
    ,LEASING_FEE_FLAT_AMT                               
    ,LEASING_FEE_PCT	                                
    ,LEGAL_COSTS_AMT                                    
    ,LOAN_COSTS_AMT                                     
    ,LOAN_FEE_PCT	                                    
    ,LTV_PCT	                                        
    ,MARKETING_AND_TECH_AMT	                            
    ,MAX_OFFER_TO_LIST_PCT	                            
    ,OTHER_COSTS_FLAT_AMT                               
    ,OTHER_COSTS_PCT                                    
    ,PAYMENT_AFTER_PREFERRED_INITIAL_PCT                
    ,PAYMENT_AFTER_PREFERRED_SECOND_PCT                 
    ,PAYMENT_AFTER_PREFERRED_THIRD_PCT                  
    ,PREFERRED_RETURN_HANDLE_INITIAL_PCT                
    ,PREFERRED_RETURN_HANDLE_SECOND_PCT                 
    ,PREFERRED_RETURN_HANDLE_THIRD_PCT                  
    ,PROJECTED_HPA_PCT                                  
    ,PROPERTY_MANAGEMENT_FEE_PCT                        
    ,PROPERTY_TAX_GROWTH_PCT                            
    ,REHAB_FEE_PCT                                      
    ,RENT_GROWTH_PCT                                    
    ,REPAIRS_AND_MAINTENANCE_AMT                        
    ,REPAIRS_AND_MAINTENANCE_NEW_CONSTRUCTION_AMT       
    ,REQUIRED_ANNUAL_FLIP_RETURN_PCT                    
    ,REQUIRED_CAP_RATE_PCT                              
    ,REQUIRED_DISCOUNT_PCT                              
    ,REQUIRED_FLIP_PROFIT_AMT                           
    ,SECURITIZATION_INITIAL_LOAN_DATE          
    ,SECURITIZATION_INTEREST_RATE_PCT                   
    ,SECURITIZATION_LOAN_FEES_PCT                       
    ,SECURITZATION_LTV_PCT                              
    ,SOURCING_FEE_AMT                                   
    ,STABILIZED_LTV_BASIS_PCT                           
    ,TURN_AMT	                                        
    ,VACANCY_LOSS_PCT	                                
    ,ZILLOW_PREMIUM_PCT	                                
    ,ETL_INSERTED_DATE  	                         
	,ETL_INSERTED_BY    	                        
	,TRUE AS IS_CURRENT         	                                      
      ,TRUE AS IS_ACTIVE 
  FROM RAW_ADMIN_ETL.BUYER_GLOBAL_ASSUMPTIONS

UNION 

SELECT o.BUYER_ID	                               
    ,o.TYPE	                                            
    ,o.AMORTIZATION_MONTHS                                  
    ,o.ANNUAL_VACANT_UTILITIES_AMT                        
    ,o.AUCTION_COSTS_AMT                                  
    ,o.BAD_DEBT_PCT	                                    
    ,o.BD_RESERVE_IND	                                    
    ,o.CAPEX_AMT	                                        
    ,o.CLOSING_COSTS_AMT                                  
    ,o.DAYS_ON_MARKET                                     
    ,o.DILIGENCE_COSTS_AMT                                
    ,o.EQUITY_PARTNER_PROMOTE_INITIAL_PCT                 
    ,o.EQUITY_PARTNER_PROMOTE_SECOND_PCT                  
    ,o.EQUITY_PARTNER_PROMOTE_THIRD_PCT                   
    ,o.EXIT_CAP_PCT	                                    
    ,o.EXIT_COSTS_PCT	                                    
    ,o.EXPENSE_GROWTH_PCT	                                
    ,o.HC_Z_RENT_BASIS_PCT	                            
    ,o.HOLD_TERM	                                        
    ,o.I_O_PERIOD_MONTHS                                   
    ,o.INITIAL_VACANCY_TERM	                            
    ,o.INTEREST_EXPENSE_PCT	                            
    ,o.INTEREST_RATE_SPREAD_PCT	                        
    ,o.KAIROS_PROMOTE_INITIAL_PCT	                        
    ,o.KAIROS_PROMOTE_SECOND_PCT	                        
    ,o.KAIROS_PROMOTE_THIRD_PCT                           
    ,o.LEASING_FEE_FLAT_AMT                               
    ,o.LEASING_FEE_PCT	                                
    ,o.LEGAL_COSTS_AMT                                    
    ,o.LOAN_COSTS_AMT                                     
    ,o.LOAN_FEE_PCT	                                    
    ,o.LTV_PCT	                                        
    ,o.MARKETING_AND_TECH_AMT	                            
    ,o.MAX_OFFER_TO_LIST_PCT	                            
    ,o.OTHER_COSTS_FLAT_AMT                               
    ,o.OTHER_COSTS_PCT                                    
    ,o.PAYMENT_AFTER_PREFERRED_INITIAL_PCT                
    ,o.PAYMENT_AFTER_PREFERRED_SECOND_PCT                 
    ,o.PAYMENT_AFTER_PREFERRED_THIRD_PCT                  
    ,o.PREFERRED_RETURN_HANDLE_INITIAL_PCT                
    ,o.PREFERRED_RETURN_HANDLE_SECOND_PCT                 
    ,o.PREFERRED_RETURN_HANDLE_THIRD_PCT                  
    ,o.PROJECTED_HPA_PCT                                  
    ,o.PROPERTY_MANAGEMENT_FEE_PCT                        
    ,o.PROPERTY_TAX_GROWTH_PCT                            
    ,o.REHAB_FEE_PCT                                      
    ,o.RENT_GROWTH_PCT                                    
    ,o.REPAIRS_AND_MAINTENANCE_AMT                        
    ,o.REPAIRS_AND_MAINTENANCE_NEW_CONSTRUCTION_AMT       
    ,o.REQUIRED_ANNUAL_FLIP_RETURN_PCT                    
    ,o.REQUIRED_CAP_RATE_PCT                              
    ,o.REQUIRED_DISCOUNT_PCT                              
    ,o.REQUIRED_FLIP_PROFIT_AMT                           
    ,o.SECURITIZATION_INITIAL_LOAN_DATE          
    ,o.SECURITIZATION_INTEREST_RATE_PCT                   
    ,o.SECURITIZATION_LOAN_FEES_PCT                       
    ,o.SECURITZATION_LTV_PCT                              
    ,o.SOURCING_FEE_AMT                                   
    ,o.STABILIZED_LTV_BASIS_PCT                           
    ,o.TURN_AMT	                                        
    ,o.VACANCY_LOSS_PCT	                                
    ,o.ZILLOW_PREMIUM_PCT	                                
    ,CURRENT_TIMESTAMP::timestamp_ntz(9)                                                    AS ETL_INSERTED_DATE
    ,CURRENT_USER()                                                                         AS ETL_INSERTED_BY
 	,o.IS_CURRENT         	                                      
    ,FALSE AS IS_ACTIVE 
  FROM RAW_ADMIN.BUYER_GLOBAL_ASSUMPTIONS AS o 
  LEFT JOIN RAW_ADMIN_ETL.BUYER_GLOBAL_ASSUMPTIONS AS n ON n.buyer_id = o.buyer_id 
WHERE o.IS_CURRENT = TRUE AND n.buyer_id IS NULL 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_ADMIN.VW_BUYER_GLOBAL_ASSUMPTIONS;