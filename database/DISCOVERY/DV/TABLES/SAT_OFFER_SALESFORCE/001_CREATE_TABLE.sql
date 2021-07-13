/*CHANGE*/
DROP TABLE IF EXISTS DV.SAT_OFFER;
DROP TABLE IF EXISTS DV.SAT_SALESFORCE_OFFER;

CREATE OR REPLACE TABLE DV.SAT_OFFER_SALESFORCE (
	TABLE_KEY								VARCHAR(50) NOT NULL 		
	,OFFER_KEY 					            VARCHAR(50) NOT NULL
	,EFFECTIVE_FROM_DATE 					TIMESTAMP_NTZ(9) NOT NULL 
	,EFFECTIVE_TO_DATE 						TIMESTAMP_NTZ(9) NOT NULL 

	,ID 									VARCHAR(50) NOT NULL 
    ,LEAD_KEY                              	VARCHAR(50) NOT NULL 
    ,BUYER_KEY                            	VARCHAR(50) NOT NULL 

	,Acquisition_Fees__c                    NUMBER(38,0)
	,Actual_Buyer_Offer__c                  NUMBER(38,0)
	,Amortization_Months__c                 NUMBER(38,0)
	,Annual_Vacant_Utilities__c             NUMBER(38,0)
	,Annualized_Return__c                   NUMBER(38,0)
	,Assumed_Exit_Cap__c                    NUMBER(9,5)
	,Bad_Debt__c                            NUMBER(38,0)
	,Bad_Debt_And_Vacancy__c                NUMBER(38,0)
	,Bad_Debt_Percent__c                    NUMBER(9,5)
	,Best_And_Final_Price__c                NUMBER(38,0)
	,Buyer__c                               VARCHAR(50)
	,Cap_Rate__c                            NUMBER(9,5)
	,Cap_Rate_Max_Bid__c                    NUMBER(38,0)
	,Capex__c                               NUMBER(38,0)
	,Cash_Flow__c                           NUMBER(38,0)
	,Cost_Basis__c                          NUMBER(38,0)
	,Counter_Offer_Price__c                 NUMBER(38,0)
	,CreatedById                            VARCHAR(50)
	,CreatedDate                            TIMESTAMP_NTZ(9)
	,Days_on_Market__c                      NUMBER(38,0)
	,Discount_at_Max_Bid__c                 NUMBER(9,5)
	,Discount_Max_Bid__c                    NUMBER(38,0)
	,Earnest_Money__c                       NUMBER(38,0)
	,Equity_Contribution__c                 NUMBER(38,0)
	,Equity_Multiple__c                     NUMBER(38,0)
	,Estimated_ARV__c                       NUMBER(38,0)
	,Estimated_Gross_Income__c              NUMBER(38,0)
	,Exit_Costs__c                          NUMBER(9,5)
	,Exit_Value_Cap_Rate__c                 NUMBER(38,0)
	,EXIT_VALUE_HPA_ADJUSTED_ARV__c         NUMBER(38,0)
	,Expense_Growth__c                      NUMBER(9,5)
	,First_Loan_Payment_Securitization__c   NUMBER(38,0)
	,First_Loan_Payment_Warehouse__c        NUMBER(38,0)
	,Gross_Rent__c                          NUMBER(38,0)
	,Hold__c                                VARCHAR(255)
	,Holding_Costs__c                       NUMBER(38,0)
	,Holding_Costs_Flip__c                  NUMBER(38,0)
	,Holding_Costs_Rent__c                  NUMBER(38,0)
	,Homes_ID__c                            VARCHAR(50)
	,I_O_Period_Months__c                   NUMBER(38,0)
	,Initial_Bid_Price__c                   NUMBER(38,0)
	,Initial_Vacancy__c                     VARCHAR(255)
	,Insurance__c                           NUMBER(38,0)
	,Interest_Expense__c                    NUMBER(38,0)
	,Interest_Expense_Percent__c            NUMBER(9,5)
	,Interest_Rate_Spread__c                NUMBER(9,5)
	,IsDeleted                              BOOLEAN
	,LastActivityDate                       DATE
	,LastModifiedById                       VARCHAR
	,LastModifiedDate                       DATE
	,LastReferencedDate                     DATE
	,LastViewedDate                         DATE
	,Lead_ID__c                             VARCHAR(50)
	,Lease_Days__c                          NUMBER(38,0)
	,Leasing_Fee__c                         NUMBER(38,0)
	,Leasing_Fee_Percent__c                 NUMBER(9,5)
	,Levered_Equity__c                      NUMBER(38,0)
	,List_Price__c                          NUMBER(38,0)
	,Loan_Amount_Securitization__c          NUMBER(38,0)
	,Loan_Amount_Warehouse__c               NUMBER(38,0)
	,Loan_Fees__c                           NUMBER(9,5)
	,Loan_Refinance__c                      NUMBER(38,0)
	,LTV_Securitization__c                  NUMBER(9,5)
	,LTV_Underwriting__c                    NUMBER(9,5)
	,Marketing_and_Tech__c                  NUMBER(38,0)
	,Max_Bid_of_List_Price__c               NUMBER(9,5)
	,Max_Offer_Price__c                     NUMBER(38,0)
	,Max_Offer_to_List__c                   NUMBER(38,0)
	,Meets_BuyBox__c                        BOOLEAN
	,Name                                   VARCHAR(255)
	,Net_Operating_Income__c                NUMBER(38,0)
	,Offer_ARV__c                           NUMBER(9,5)
	,Offer_Status__c                        VARCHAR(255)
	,Offercalculation__c                    VARCHAR
	,Opportunity__c                         VARCHAR(50)
	,OwnerId                                VARCHAR(50)
	,P_I_Payment_Securitization__c          NUMBER(38,0)
	,P_I_Payment_Warehouse__c               NUMBER(38,0)
	,Partner__c                             VARCHAR(50)
	,portfolio__c                           VARCHAR(50)
	,Pre_Contract_Buyer__c                  BOOLEAN
	,Pre_Secur_Period__c                    DATE
	,Project_Return__c                      NUMBER(38,0)
	,Projected_Acquisition_Date__c          DATE
	,Projected_Disposition_Date__c          DATE
	,Projected_HPA__c                       NUMBER(9,5)
	,Projected_List_Date__c                 DATE
	,Projected_Profit__c                    NUMBER(38,0)
	,Property_Management_Fee__c             NUMBER(38,0)
	,Property_Management_Fee_Percent__c     NUMBER(9,5)
	,Rehab_Auction_PSF__c                   NUMBER(38,0)
	,Rehab_Budget__c                        NUMBER(38,0)
	,Rehab_Estimate_PSF__c                  NUMBER(38,0)
	,Rehab_Fee__c                           NUMBER(38,0)
	,Rehab_Fee_Percent__c                   NUMBER(9,5)
	,Reject_Reason__c                       VARCHAR
	,Rent_Growth__c                         NUMBER(9,5)
	,Repairs_and_Maintenance__c             NUMBER(38,0)
	,Required_Annual_Return__c              NUMBER(38,0)
	,Required_Cap_Rate__c                   NUMBER(9,5)
	,Required_Cap_Rate_Newer__c             NUMBER(9,5)
	,Required_Discount__c                   NUMBER(9,5)
	,Required_Flip_Profit__c                NUMBER(38,0)
	,Required_Profit__c                     NUMBER(38,0)
	,Start_Date__c                          DATE
	,Swift_Fee__c                           NUMBER(38,0)
	,SystemModstamp                         TIMESTAMP_NTZ(9)
	,Total_Days__c                          NUMBER(38,0)
	,Turn__c                                NUMBER(38,0)
	,Unlevered_IRR__c                       NUMBER(9,5)
	,Vacancy__c                             NUMBER(38,0)
	,Vacancy_Loss_Percent__c                NUMBER(9,5)
	,Year_1_Expenses__c                     NUMBER(38,0)
	,Year_1_Interest_Securitization__c      NUMBER(38,0)
	,Year_1_Interest_Warehouse__c           NUMBER(38,0)
	,Year_1_Levered_Cash_Flow__c            NUMBER(38,0)
	,Year_1_Revenue__c                      NUMBER(38,0)
	,Year_1_Taxes__c                        NUMBER(38,0)
	,Year_1_Unlevered_Cash_Flow__c          NUMBER(38,0)
	,Year_2_Expenses__c                     NUMBER(38,0)
	,Year_2_Interest_Securitization__c      NUMBER(38,0)
	,Year_2_Interest_Warehouse__c           NUMBER(38,0)
	,Year_2_Levered_Cash_Flow__c            NUMBER(38,0)
	,Year_2_Revenue__c                      NUMBER(38,0)
	,Year_2_Taxes__c                        NUMBER(38,0)
	,Year_2_Unlevered_Cash_Flow__c          NUMBER(38,0)
	,Year_3_Expenses__c                     NUMBER(38,0)
	,Year_3_Interest_Securitization__c      NUMBER(38,0)
	,Year_3_Interest_Warehouse__c           NUMBER(38,0)
	,Year_3_Levered_Cash_Flow__c            NUMBER(38,0)
	,Year_3_Revenue__c                      NUMBER(38,0)
	,Year_3_Taxes__c                        NUMBER(38,0)
	,Year_3_Unlevered_Cash_Flow__c          NUMBER(38,0)
	,Year_4_Expenses__c                     NUMBER(38,0)
	,Year_4_Interest_Securitization__c      NUMBER(38,0)
	,Year_4_Interest_Warehouse__c           NUMBER(38,0)
	,Year_4_Levered_Cash_Flow__c            NUMBER(38,0)
	,Year_4_Revenue__c                      NUMBER(38,0)
	,Year_4_Taxes__c                        NUMBER(38,0)
	,Year_4_Unlevered_Cash_Flow__c          NUMBER(38,0)
	,Year_5_Expenses__c                     NUMBER(38,0)
	,Year_5_Interest_Securitization__c      NUMBER(38,0)
	,Year_5_Interest_Warehouse__c           NUMBER(38,0)
	,Year_5_Levered_Cash_Flow__c            NUMBER(38,0)
	,Year_5_Revenue__c                      NUMBER(38,0)
	,Year_5_Taxes__c                        NUMBER(38,0)
	,Year_5_Unlevered_Cash_Flow__c          NUMBER(38,0)
	,Year_6_Taxes__c                        NUMBER(38,0)

	,ETL_INSERTED_DATE      	            TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY        	            VARCHAR(100) NOT NULL
	,IS_CURRENT 							BOOLEAN NOT NULL 
	,ETL_TASK_KEY           	            NUMBER(38,0) NOT NULL
	,HASH_DIFF_KEY							VARCHAR(40) NOT NULL 
    ,CONSTRAINT PK_SAT_OFFER_SALESFORCE  PRIMARY KEY(TABLE_KEY)
    ,CONSTRAINT AK1_SAT_OFFER_SALESFORCE UNIQUE(OFFER_KEY, LEAD_KEY, BUYER_KEY, EFFECTIVE_FROM_DATE)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS DV.SAT_OFFER_SALESFORCE;