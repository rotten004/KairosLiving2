/*CHANGE*/
CREATE OR REPLACE VIEW DV.VW_PRE_LEAD_SWIFT AS    
SELECT DISTINCT
        NULL                                                                            AS "Id" --We will have two processes. This one will only insert so you do not pass the id.
        --,false                                                                        AS "IsDeleted" --DO NOT SEND COLUMN TO SF
        ,NULL                                                                           AS "MasterRecordId"
        --For swift we want to use the Agent unless there is no agent. Then use the Seller 
        ,CASE WHEN NVL(sat_agent.LISTING_AGENT_NAME,'UNKNOWN') <> 'UNKNOWN' THEN
                    IFF(RTRIM(LTRIM(REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1)))) = ''
                        ,sat_agent.LISTING_AGENT_NAME 
                        ,REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1))
                    )
              WHEN NVL(sat_swift.SELLER_NAME_1,'UNKNOWN') <> 'UNKNOWN' THEN
                    IFF(REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1)))) - 1)) = ''
                        ,sat_swift.SELLER_NAME_1
                        ,REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1)))) - 1))
                    )
              ELSE COALESCE(sat_swift.KL_SOURCE_NAME, 'UNKNOWN')
         END                                                                            AS "LastName"
        ,CASE WHEN NVL(sat_agent.LISTING_AGENT_NAME,'UNKNOWN') <> 'UNKNOWN' 
               AND RTRIM(LTRIM(REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1)))) <> '' 
                   THEN SUBSTRING(sat_agent.LISTING_AGENT_NAME, 1, CHARINDEX(' ', sat_agent.LISTING_AGENT_NAME) - 1)
              WHEN NVL(sat_swift.SELLER_NAME_1,'UNKNOWN') <> 'UNKNOWN' 
               AND REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1)))) - 1)) <> '' 
                   THEN SUBSTRING(sat_swift.SELLER_NAME_1, 1, CHARINDEX(' ', sat_swift.SELLER_NAME_1) - 1)
              ELSE NULL 
         END                                                                            AS "FirstName"  
        ,NULL                                                                           AS "Salutation"     --null
        ,NULL                                                                           AS "MiddleName"     --null
        ,NULL                                                                           AS "Suffix"         --null
        ,'0123h000000roXCAAY'                                                           AS "RecordTypeId"   --Swift 
        ,NULL                                                                           AS "Title"          --NULL
        ,REPLACE(NVL(hub.FORMATTED_ADDRESS, UTILITY.FN_BUILD_ADDRESS(sat_swift.ADDRESS_1, sat_swift.ADDRESS_2, sat_swift.CITY, sat_swift.STATE_CODE, sat_swift.ZIP)), ',', '')  AS "Company"    --concat with space the full address
        ,hub.STREET_ADDRESS                                                             AS "Street"         --address of lead
        ,hub.CITY                                                                       AS "City"           --city of lead
        ,hub.STATE_CODE                                                                 AS "State"          --state of lead
        ,hub.ZIP                                                                        AS "PostalCode"     --zip of lead
        ,'USA'                                                                          AS "Country"        --Set to USA
        ,hub.latitude                                                                   AS "Latitude" 
        ,hub.longitude                                                                  AS "Longitude"
        ,NULL                                                                           AS "GeocodeAccuracy" --NULL
        ,NVL(sat_agent.listing_agent_phone,sat_swift.seller_phone_1)                    AS "Phone" 
        ,NULL                                                                           AS "MobilePhone"    --NULL
        ,IFF(RLIKE(NVL(sat_agent.listing_agent_email,sat_swift.seller_email_1),'[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}')
             ,NVL(sat_agent.listing_agent_email,sat_swift.seller_email_1)
             ,NULL)                                                                     AS "Email" 
        ,NULL                                                                           AS "Website"        --NULL
        ,sat_swift.pictures_link                                                        AS "PhotoUrl"       --NULL
        ,NULL                                                                           AS "LeadSource"     --NULL
        ,'Underwriting'                                                                 AS "Status"         -- Status should be set to Underwriting
        ,NULL                                                                           AS "Industry"       --NULL
        ,NULL                                                                           AS "Rating"         --NULL
        ,NULL                                                                           AS "NumberOfEmployees" --NULL
        ,'0053h000001nRi9AAE'                                                           AS "OwnerId"        --SF SERVICE ACCOUNT OWNER ID
        ,NULL                                                                           AS "IsConverted"
        ,NULL                                                                           AS "ConvertedDate"          --NULL
        ,NULL                                                                           AS "ConvertedAccountId"     --NULL
        ,NULL                                                                           AS "ConvertedContactId"     --NULL
        ,NULL                                                                           AS "ConvertedOpportunityId" --NULL
        ,TRUE                                                                           AS "IsUnreadByOwner"        --TRUE
        --,to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "CreatedDate"        --DO NOT SEND COLUMN TO SF
        --,'0053h000001nRi9AAE'                                                             AS "CreatedById"        --DO NOT SEND COLUMN TO SF
        --,to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastModifiedDate"   --DO NOT SEND COLUMN TO SF
        --'0053h000001nRi9AAE'                                                              AS "LastModifiedById"   --DO NOT SEND COLUMN TO SF
        ,NULL                                                                           AS "SystemModstamp"     --NULL
        ,NULL                                                                           AS "LastActivityDate"   --NULL
        --,to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastViewedDate"     --DO NOT SEND COLUMN TO SF
        --,to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastReferencedDate" --DO NOT SEND COLUMN TO SF
        ,NULL                                                                           AS "Jigsaw"             --NULL
        ,NULL                                                                           AS "JigsawContactId"    --NULL
        ,NULL                                                                           AS "EmailBouncedReason" --NULL
        ,NULL                                                                           AS "EmailBouncedDate"   --NULL
        ,'Swift'                                                                        AS "Type__c"                    --TODO MLS OR SWIFT DEPENDING ON HUB SOURCE
        ,'Single Property'                                                              AS "Subtype__c" --???
        ,hub.property_key                                                               AS "Unique_ID__c"
        ,sat_swift.bedrooms                                                             AS "Beds__c"
        ,sat_swift.bathrooms                                                            AS "Baths__c"
        ,SUBSTRING(sat_swift.SELLER_NAME_1, 1, CHARINDEX(' ', sat_swift.SELLER_NAME_1) - 1)                             AS "Additional_Seller_First_Name__c"
        ,REVERSE(SUBSTRING(REVERSE(sat_swift.SELLER_NAME_1), 1, CHARINDEX(' ', REVERSE(sat_swift.SELLER_NAME_1)) - 1))  AS "Additional_Seller_Last_Name__c"
        ,SUBSTRING(sat_swift.SELLER_NAME_2, 1, CHARINDEX(' ', sat_swift.SELLER_NAME_2) - 1)                             AS "Additional_Seller_First_Name_2__c"
        ,REVERSE(SUBSTRING(REVERSE(sat_swift.SELLER_NAME_2), 1, CHARINDEX(' ', REVERSE(sat_swift.SELLER_NAME_2)) - 1))  AS "Additional_Seller_Last_Name_2__c"
        ,NVL(SUBSTRING(sat_agent.LISTING_AGENT_NAME, 1, CHARINDEX(' ', sat_agent.LISTING_AGENT_NAME) - 1), 'Unknown')                            AS "Additional_Broker_First_Name__c" 
        ,NVL(REVERSE(SUBSTRING(REVERSE(sat_agent.LISTING_AGENT_NAME), 1, CHARINDEX(' ', REVERSE(sat_agent.LISTING_AGENT_NAME)) - 1)), 'Unknown') AS "Additional_Broker_Last_Name__c"
        ,sat_swift.kl_source_name                                                                                                                AS "Lead_Source__c"
        ,(NVL(sat_hc_details.V_PRICE_MEAN, 0) + NVL(sat_zillow.zestimate, 0) + NVL(sat_melissa.estimatedvalue_estimatedvalue,0)) 
            / 
         (IFF((NVL(sat_hc_details.V_PRICE_MEAN, 0) + NVL(sat_zillow.zestimate, 0) + NVL(sat_melissa.estimatedvalue_estimatedvalue,0)) = 0
                , 1 
                ,(IFF(sat_melissa.estimatedvalue_estimatedvalue > 0, 1, 0) + IFF(sat_hc_details.V_PRICE_MEAN > 0, 1, 0) + IFF(sat_zillow.zestimate > 0, 1, 0)))
         )                                                                              AS "Estimated_ARV__c"
        ,NULL                                                                           AS "Estimated_As_Is_Value__c"
        ,NVL(sat_swift.hoa_fee, 0) * NVL(sat_assumptions.HOA_MULTIPLIER, 0)             AS "Estimated_HOA__c"
        ,NULL                                                                           AS "Initial_Bid_Price__c"
        ,NULL                                                                           AS "Counter_Offer_Price__c"
        ,NULL                                                                           AS "Best_and_Final_Price__c"
        ,NULL                                                                           AS "Title_Company__c"
        ,NULL                                                                           AS "Parcel_PIN__c"
        ,sat_swift.year_built                                                           AS "Year_Built__c"
        ,NVL(sat_swift.square_footage, 900)                                             AS "Square_Footage__c"
        ,sat_swift.occupancy_v_o                                                        AS "Tenanted_Yes_No__c"
        ,'Vacant'                                                                       AS "Owner_Occupied_Yes_No__c" --Assume Vacant
        ,0                                                                              AS "Earnest_Money__c"
        ,0                                                                              AS "Credit_at_Closing__c"
        ,NULL                                                                           AS "Title_Diligence_Objection_Date__c"
        ,NULL                                                                           AS "Inspection_Diligence_Objection_Date__c"
        ,NULL                                                                           AS "Survey_Diligence_Objection_Date__c"
        ,NULL                                                                           AS "Contract_Expiration_Date__c"
        ,NULL                                                                           AS "Closing_Date__c"
        ,NULL                                                                           AS "Pre_Opportunity_Offer_Amount__c"
        ,NULL                                                                           AS "Landing_URL__c"
        ,NULL                                                                           AS "Referral_URL__c"
        ,NULL                                                                           AS "Swift_Fee__c"
        ,NULL                                                                           AS "Debt__c"
        ,NULL                                                                           AS "Rent_Comp_1__c"
        ,NULL                                                                           AS "Rent_Comp_1_Comments__c"
        ,NULL                                                                           AS "Rent_Comp_2__c"
        ,NULL                                                                           AS "Rent_Comp_2_Comments__c"
        ,NULL                                                                           AS "Rent_Comp_3__c"
        ,NULL                                                                           AS "Rent_Comp_3_Comments__c"
        ,NULL                                                                           AS "Rent_Input__c"
        ,NULL                                                                           AS "Value_Comp_1__c"
        ,NULL                                                                           AS "Value_Comp_1_Comments__c"
        ,NULL                                                                           AS "Value_Comp_2__c"
        ,NULL                                                                           AS "Value_Comp_2_Comments__c"
        ,NULL                                                                           AS "Value_Comp_3__c"
        ,NULL                                                                           AS "Value_Comp_3_Comments__c"
        ,NULL                                                                           AS "Value_Input__c"
        ,sat_zillow.zestimate                                                           AS "Zestimate__c"
        ,sat_hc_ltv.property_value_mean                                                 AS "House_Canary_Value__c" --ltv property_value_mean
        ,sat_melissa.estimatedvalue_estimatedvalue                                      AS "Melissa_Value__c"
        ,sat_zillow.rental_zestimate                                                    AS "Zillow_Rent__c"
        ,sat_hc_details.rv_price_mean                                                   AS "House_Canary_Rent__c"
        ,NULL                                                                           AS "Construction_Estimate__c"
        ,sat_swift.asking_price                                                         AS "List_Price__c"
        ,IFF(NVL("List_Price__c", 0) > NVL("Melissa_Value__c", 0), NVL("List_Price__c", 0) * 0.9, NVL("Melissa_Value__c", 0) * 0.9) 
            * NVL(sat_assumptions.county_avg, sat_assumptions.state_tax_rate)           AS "Estimated_Taxes__c"             
        ,NULL                                                                           AS "Approval_Comments__c"
        ,NULL                                                                           AS "Reject_Reason__c"
        ,sat_zillow.zillow_url                                                          AS "Zillow_Link__c"
        ,REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(CONCAT('https://pexp.housecanary.com/search?address_slug=', REPLACE(trim(sat_swift.address_1 || ' ' || NVL(sat_swift.address_2, '')) || ' ' || sat_swift.city || ' ' || sat_swift.state_code || ' ' || CAST(sat_swift.zip AS STRING), ' ', '-'), '&street_address=', REPLACE(trim(sat_swift.address_1 || ' ' || NVL(sat_swift.address_2, '')), ' ', '%20'), '&zipcode=', CAST(sat_swift.zip AS STRING) ), 'Road', 'Rd'), 'Avenue', 'Ave'), 'Street', 'St'), 'Lane', 'LN'), 'Trail', 'Trl'), 'Circle', 'Cir'), 'Place', 'PL'), 'Court', 'Ct'), 'Drive', 'Dr'),'Northeast', 'NE'), 'Northwest', 'NW'), 'Southeast', 'SE'), 'southwest', 'southwest'), 'North', 'N'), 'South', 'S'), 'West', 'W'), 'East', 'E')  AS "House_Canary_Link__c" --235%20Krause%20Ave%20W/55328/Delano/MN/45.027752/-93.801094?listing_id=5620196&listing_source=385)
        ,CONCAT('https://www.google.com/maps/place/'
                ,REPLACE(NVL(hub.FORMATTED_ADDRESS, UTILITY.FN_BUILD_ADDRESS(sat_swift.ADDRESS_1, sat_swift.ADDRESS_2, sat_swift.CITY, sat_swift.STATE_CODE, sat_swift.ZIP)), ',', '')
               )                                                                        AS "Google_Search_Link__c"
        ,NULL                                                                           AS "Offer_ARV__c"
        ,NULL                                                                           AS "Dual_Track__c"
        ,NULL                                                                           AS "Restricted_Source__c"
        ,CASE WHEN (NVL(sat_zillow.rental_zestimate,0) = 0 AND (NVL(sat_hc_details.rv_price_mean,0) > 0)) THEN -- No Zillow, yes HC
                    CASE WHEN (NVL(sat_hc_details.rv_price_mean,0) / (sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME / 3)) <= 1 THEN sat_hc_details.rv_price_mean -- Compare HC Rent to AMI Rent. If less, use it.
                         ELSE sat_hc_details.rv_price_lwr                                                                                                         -- If HC Rent > AMI Rent, use HC Rent Lower.
                    END 
              WHEN (NVL(sat_zillow.rental_zestimate,0) > 0 AND (NVL(sat_hc_details.rv_price_mean,0) > 0))       -- Both populated
                    THEN (sat_zillow.rental_zestimate + sat_hc_details.rv_price_mean) / 2                       -- The logic here is to try and compare the two numbers and see if they are within the HC Z Rent Basis number (15%). Because if not then it just goes to the 'Use Zillow'
              WHEN (NVL(sat_zillow.rental_zestimate,0) > 0 AND (NVL(sat_hc_details.rv_price_mean,0) = 0)) THEN  -- Yes Zillow, no HC
                    CASE WHEN ((sat_zillow.rental_zestimate * (1 + sat_assumptions.ZILLOW_PREMIUM)) > (sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME / 3)) THEN sat_zillow.rental_zestimate -- compare z rent with premium to census tract
                         ELSE (sat_zillow.rental_zestimate * (1 + sat_assumptions.ZILLOW_PREMIUM)) 
                    END
              ELSE 950 
         END                                                                                            AS "Estimated_Rent__c"     
        ,"Estimated_Rent__c" * 12                                                                       AS "Gross_Rent__c"
        ,"Gross_Rent__c" * (NVL(sat_assumptions.vacancy, .04) + nvl(sat_assumptions.bad_debt, .01))     AS "Bad_Debt_and_Vacancy__c"        
        ,"Gross_Rent__c" - "Bad_Debt_and_Vacancy__c"                                                    AS "Estimated_Gross_Income__c"
        ,"Estimated_Gross_Income__c" * sat_assumptions.prop_mgmt                                        AS "Property_Management_Fee__c"
        ,"Estimated_Rent__c" * (sat_assumptions.lease_fee) + 250 * (sat_assumptions.lease_fee) + 250    AS "Leasing_Fee__c"
        ,((IFF(900 > NVL("Square_Footage__c", 0), 900, "Square_Footage__c") * 75) + "Estimated_Gross_Income__c") 
                * 
          (COALESCE(sat_assumptions.MSA_RATE,sat_assumptions.state_insurance_rate, 0) + NVL(sat_assumptions.FLOOD_INSURANCE_RATE,0)) 
                / 100 + 125                                                                             AS "Insurance__c"
        ,NULL                                                                                           AS "Cap_Rate__c"     
        ,NULL                                                                                           AS "Portfolio__c"
        ,IFF(RLIKE(CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, NULL) AS "Additional_Broker_Email__c"
        ,IFF(RLIKE(sat_swift.seller_email_1, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), sat_swift.seller_email_1, NULL) AS "Additional_Seller_Email__c"
        ,IFF(RLIKE(sat_swift.seller_email_2, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), sat_swift.seller_email_2, NULL) AS "Additional_Seller_Email_2__c"
        ,IFF(RLIKE(CASE WHEN NVL(sat_agent.listing_agent_email,'UNKNOWN') <> 'UNKNOWN' THEN sat_agent.listing_agent_email WHEN NVL(sat_swift.seller_email_1,'UNKNOWN') <> 'UNKNOWN' THEN sat_swift.seller_email_1 ELSE NULL END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN NVL(sat_agent.listing_agent_email,'UNKNOWN') <> 'UNKNOWN' THEN sat_agent.listing_agent_email WHEN NVL(sat_swift.seller_email_1,'UNKNOWN') <> 'UNKNOWN' THEN sat_swift.seller_email_1 ELSE NULL END, NULL) AS "Primary_Contact_Email__c"      
        ,NULL                                                                           AS "Title_Email__c"
        ,sat_agent.listing_agent_phone                                                  AS "Additional_Broker_Phone__c"
        ,sat_swift.seller_phone_1                                                       AS "Additional_Seller_Phone__c"
        ,sat_swift.seller_phone_2                                                       AS "Additional_Seller_Phone_2__c"
        ,NVL(sat_agent.listing_agent_phone,sat_swift.seller_phone_1)                    AS "Primary_Contact_Phone__c"      
        ,NULL                                                                           AS "Ready_for_Offer__c"
        ,NULL                                                                           AS "County__c"
        ,NULL                                                                           AS "opportunityflag__c"
        ,NULL                                                                           AS "State__c"           --Set to null per Anand via 7/23
        ,NULL                                                                           AS "Address__c"         --Set to null per Anand via 7/23
        ,NULL                                                                           AS "Zip__c"             --Set to null per Anand via 7/23
        ,NULL                                                                           AS "City__c"            --Set to null per Anand via 7/23
        ,NULL                                                                           AS "stateformula__c"
        ,NULL                                                                           AS "Zipformula__c"
        ,NULL                                                                           AS "City_Formula__c"
        ,sat_hc_details.CENSUS_MSA_NAME                                                 AS "MSA__c"
        ,sat_swift.lease_end_date                                                       AS "In_Place_Lease_End_Date__c"
        ,sat_swift.rent_monthly_in_place                                                AS "In_Place_Rent__c"
        ,dateadd(day, 30, CURRENT_DATE)                                                 AS "Projected_Acquisition_Date__c" --30 days after the lead date
        ,sat_assumptions.dom_flip                                                       AS "Days_on_Market_Flip__c"
        ,sat_assumptions.dom_rent                                                       AS "Days_on_Market_Rent__c"
        ,sat_assumptions.m_t                                                            AS "Marketing_And_Tech__c"
        ,sat_assumptions.Traditional                                                                                                                AS "Acquisition_Fees__c"
        ,"Square_Footage__c" * (IFF("Type__c" LIKE 'Auction', NVL(sat_assumptions.REHAB_AUCTION_PSF, 30), NVL(sat_assumptions.REHAB_MLS_PSF, 20)))  AS "Rehab_Budget__c"
        ,DATEADD(DAY, LEAST(21,(("Rehab_Budget__c" / 1000) + 7)), "Projected_Acquisition_Date__c")                                                  AS "Projected_List_Date__c"      
        ,sat_zillow.zpid                                                                                                                            AS "Zillow_ID__c"
        ,sat_hc_details.assessment_tax_amount                                           AS "House_Canary_Taxes__c"
        ,sat_zillow.offmarket_zestimate                                                 AS "Off_Market_Zestimate__c"
        ,NULL                                                                           AS "Blind_House_Canary_AVM__c"
        ,sat_zillow.zest_lower                                                          AS "Zestimate_Low__c"
        ,sat_zillow.zest_upper                                                          AS "Zestimate_High__c"
        ,sat_hc_details.v_price_lower                                                   AS "House_Canary_Value_Low__c"
        ,sat_hc_details.v_price_upper                                                   AS "House_Canary_Value_High__c"
        ,sat_zillow.rental_lower                                                        AS "Zillow_Rent_Low__c"
        ,sat_zillow.rental_upper                                                        AS "Zillow_Rent_High__c"
        ,sat_hc_details.rv_price_lwr                                                    AS "House_Canary_Rent_Low__c" --Rental Value Price Lower
        ,sat_hc_details.rv_price_upr                                                    AS "House_Canary_Rent_High__c"--Rental Value Price Upper
        ,sat_assumptions.r_m                                                            AS "Repairs_and_Maintenance__c"
        ,sat_assumptions.turn                                                           AS "Turn__c"
        ,sat_assumptions.capex                                                          AS "CapEx__c"
        ,NULL                                                                           AS "Tax_Input__c"
        ,NULL                                                                           AS "HOA_Input_Annual__c"
        ,NULL                                                                           AS "Public_Remarks__c"
        ,NULL                                                                           AS "Private_Remarks__c"
        ,NULL                                                                           AS "Broker_Company__c"--NULL for Swift
        ,sat_agent.listing_agent_phone                                                  AS "Broker_Phone__c"
        ,sat_swift.seller_phone_1                                                       AS "Seller_Phone__c"
        ,NULL                                                                           AS "Deal_Name_Portfolio_Tag__c"
        ,"Rehab_Budget__c" * sat_assumptions.rehab_fee                                  AS "Rehab_Fee__c" 
        ,NULL                                                                           AS "Projected_Sale_Date__c"
        ,NULL                                                                           AS "Projected_Lease_Date__c"
        ,(("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c") / 365 * (sat_assumptions.ANNUAL_VACANT_UTILITIES + "Insurance__c" + "Estimated_HOA__c" + "Estimated_Taxes__c") AS "Holding_Costs_Flip__c"        
        ,(("Projected_List_Date__c" + "Days_on_Market_Rent__c") - "Projected_Acquisition_Date__c") / 365 * (sat_assumptions.ANNUAL_VACANT_UTILITIES + "Insurance__c" + "Estimated_HOA__c" + "Estimated_Taxes__c") AS "Holding_Costs_Rent__c"
        ,"Holding_Costs_Flip__c" + "Rehab_Budget__c" + "Acquisition_Fees__c" + "List_Price__c"                      AS "Cost_Basis_Flip__c"        
        ,"List_Price__c" + "Marketing_And_Tech__c" + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c"     AS "Cost_Basis_Rent__c"
        ,NULL                                                                                                       AS "Max_Bid_of_List_Price__c"
        ,NULL                                                                           AS "Unlevered_IRR__c"
        ,sat_assumptions.ami_median_income_households                                   AS "Area_Median_Income__c"
        ,TRY_TO_NUMERIC("Area_Median_Income__c") / 36                                   AS "Area_Median_Income_Rent__c"
        ,NULL                                                                           AS "AMI_Rent_Variance__c"
        ,sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME                                 AS "Census_Tract_Income__c"
        ,("Census_Tract_Income__c" / 3) / 12                                            AS "Census_Tract_Rent__c"
        ,NULL                                                                           AS "Zillow_Standard_Deviation__c"
        ,NULL                                                                           AS "House_Canary_Standard_Deviation__c" -- 7/24 took out sat_hc_ltv.fsd because it is a calculated field.
        ,NULL                                                                           AS "AVM_Standard_Deviation__c"
        ,NULL                                                                           AS "Zillow_Rent_Standard_Deviation__c"
        ,NULL                                                                           AS "House_Canary_Rent_Std_Dev__c"       --7/24 took out sat_hc_details.rv_fsd because it is a calculated field??
        ,NULL                                                                           AS "Rent_AVM_Standard_Deviation__c"
        ,NULL                                                                           AS "AVM_Variance_Check__c"
        ,sat_hc_details.flood_zone                                                      AS "Flood_Zone__c"
        ,sat_hc_details.property_number_of_bedrooms                                     AS "House_Canary_Beds__c"
        ,sat_hc_details.property_total_bath_count                                       AS "House_Canary_Baths__c"
        ,sat_hc_details.property_sqft                                                   AS "House_Canary_Square_Feet__c"
        ,sat_hc_details.property_year_built                                             AS "House_Canary_Year_Built__c"
        ,sat_melissa.INTROOMINFO_BEDROOMSCOUNT                                                  AS "Assessment_Beds__c"
        ,sat_melissa.INTROOMINFO_BATHCOUNT + (sat_melissa.INTROOMINFO_PARTIALBATHCOUNT * .5)    AS "Assessment_Baths__c"
        ,sat_melissa.propertysize_areabuilding                                                  AS "Assessment_Square_Feet__c"
        ,sat_melissa.PROPERTYUSEINFO_YEARBUILT                                          AS "Assessment_Year_Built__c"
        ,sat_hc_details.census_tract                                                    AS "House_Canary_Census_Tract__c"
        ,SUBSTR(sat_hc_details.census_tract, 1, 2)                                      AS "State_Code__c"
        ,SUBSTR(sat_hc_details.census_tract, 3, 3)                                      AS "County_Code__c"
        ,SUBSTR(sat_hc_details.census_tract, 6)                                         AS "Census_Tract_Code__c"
        ,sat_hc_ltv.total_lien                                                          AS "House_Canary_Debt__c"
        ,sat_swift.lot_size                                                             AS "Lot_Size__c"
        ,NULL                                                                           AS "Equity_Contribution__c"
        ,NULL                                                                           AS "Loan_Amount_Warehouse__c"
        ,NULL                                                                           AS "Loan_Amount_Securitization__c"
        ,NULL                                                                           AS "Loan_Refinance__c"
        ,NULL                                                                           AS "Interest_Expense_Rent__c"
        ,NULL                                                                           AS "Cash_Flow__c"
        ,NULL                                                                           AS "Total_Days_2020__c" --DATEDIFF(DAY, dateadd(day, 30, TO_DATE('2020-07-21')), LAST_DAY(TO_DATE('2020-01-01'), 'year')) AS "Total_Days_2020__c"
        ,NULL                                                                           AS "Lease_Days_2020__c"
        ,NULL                                                                           AS "First_Loan_Payment_Warehouse__c"
        ,NULL                                                                           AS "First_Loan_Payment_Securitization__c"
        ,NULL                                                                           AS "Exit_Value__c"
        ,NULL                                                                           AS "Year_1_Taxes__c"
        ,NULL                                                                           AS "Year_2_Taxes__c"
        ,NULL                                                                           AS "Year_3_Taxes__c"
        ,NULL                                                                           AS "Year_4_Taxes__c"
        ,NULL                                                                           AS "Year_5_Taxes__c"
        ,NULL                                                                           AS "Year_6_Taxes__c"
        ,NULL                                                                           AS "Year_1_Revenue__c"
        ,NULL                                                                           AS "Year_2_Revenue__c"
        ,NULL                                                                           AS "Year_3_Revenue__c"
        ,NULL                                                                           AS "Year_4_Revenue__c"
        ,NULL                                                                           AS "Year_5_Revenue__c"
        ,NULL                                                                           AS "Year_1_Expenses__c"
        ,NULL                                                                           AS "Year_2_Expenses__c"
        ,NULL                                                                           AS "Year_3_Expenses__c"
        ,NULL                                                                           AS "Year_4_Expenses__c"
        ,NULL                                                                           AS "Year_5_Expenses__c"
        ,NULL                                                                           AS "Year_1_Unlevered_Cash_Flow__c"
        ,NULL                                                                           AS "Year_2_Unlevered_Cash_Flow__c"
        ,NULL                                                                           AS "Year_3_Unlevered_Cash_Flow__c"
        ,NULL                                                                           AS "Year_4_Unlevered_Cash_Flow__c"
        ,NULL                                                                           AS "Year_5_Unlevered_Cash_Flow__c"
        ,NULL                                                                           AS "Year_1_Interest_Warehouse__c"
        ,NULL                                                                           AS "Year_2_Interest_Warehouse__c"
        ,NULL                                                                           AS "Year_3_Interest_Warehouse__c"
        ,NULL                                                                           AS "Year_4_Interest_Warehouse__c"
        ,NULL                                                                           AS "Year_5_Interest_Warehouse__c"
        ,NULL                                                                           AS "Year_1_Interest_Securitization__c"
        ,NULL                                                                           AS "Year_2_Interest_Securitization__c"
        ,NULL                                                                           AS "Year_3_Interest_Securitization__c"
        ,NULL                                                                           AS "Year_4_Interest_Securitization__c"
        ,NULL                                                                           AS "Year_5_Interest_Securitization__c"
        ,NULL                                                                           AS "Levered_Equity__c"
        ,NULL                                                                           AS "Year_1_Levered_Cash_Flow__c"
        ,NULL                                                                           AS "Year_2_Levered_Cash_Flow__c"
        ,NULL                                                                           AS "Year_3_Levered_Cash_Flow__c"
        ,NULL                                                                           AS "Year_4_Levered_Cash_Flow__c"
        ,NULL                                                                           AS "Year_5_Levered_Cash_Flow__c"
        ,NULL                                                                           AS "Exit_Value_HPA_Adjusted_ARV__c"
        ,NULL                                                                           AS "Exit_Value_Cap_Rate__c"
        ,NULL                                                                           AS "P_I_Payment_Warehouse__c"
        ,NULL                                                                           AS "P_I_Payment_Securitization__c"
        ,NULL                                                                           AS "Equity_Multiple__c"
        ,NULL                                                                           AS "Start_Date__c"
        ,NULL                                                                           AS "End_of_Period_1__c"
        ,NULL                                                                           AS "End_of_Period_2__c"
        ,NULL                                                                           AS "End_of_Period_3__c"
        ,NULL                                                                           AS "End_of_Period_4__c"
        ,NULL                                                                           AS "End_of_Period_5__c"
        ,sat_melissa.TAX_ASSESSEDVALUETOTAL                                             AS "Assessed_Value__c" 
        ,NULL                                                                           AS "AddressFormula__c"
        ,NULL                                                                           AS "External_ID_1__c"
        ,NULL                                                                           AS "External_ID_2__c"
        ,NULL                                                                           AS "External_ID_3__c"
        ,REPLACE(UTILITY.FN_BUILD_ADDRESS(sat_swift.ADDRESS_1, sat_swift.ADDRESS_2, sat_swift.CITY, sat_swift.STATE_CODE, sat_swift.ZIP), ',', '') AS "Raw_Address__c"
        ,sat_assumptions.rehab_fee                                                      AS "Rehab_Fee_Percent__c"
        ,sat_assumptions.annual_vacant_utilities                                        AS "Annual_Vacant_Utilities__c"
        ,sat_assumptions.interest_expense_flip                                          AS "Interest_Expense_Flip_Percent__c"
        ,sat_assumptions.interest_expense_rent                                          AS "Interest_Expense_Rent_Percent__c"
        ,sat_assumptions.required_flip_profit                                           AS "Required_Flip_Profit__c"
        ,sat_assumptions.max_offer_to_list                                              AS "Max_Offer_To_List__c"
        ,sat_assumptions.expense_growth                                                 AS "Expense_Growth__c"
        ,sat_assumptions.rent_growth                                                    AS "Rent_Growth__c"
        ,sat_assumptions.projected_hpa                                                  AS "Projected_HPA__c"
        ,sat_assumptions.interest_rate_spread                                           AS "Interest_Rate_Spread__c"
        ,sat_assumptions.vacancy                                                        AS "Vacancy_Loss_Percent__c"
        ,sat_assumptions.bad_debt                                                       AS "Bad_Debt_Percent__c"
        ,sat_assumptions.prop_mgmt                                                      AS "Property_Management_Fee_Percent__c"
        ,sat_assumptions.lease_fee                                                      AS "Leasing_Fee_Percent__c"
        ,sat_assumptions.ltv_underwriting                                               AS "LTV_Underwriting__c"
        ,sat_assumptions.ltv_securitization                                             AS "LTV_Securitization__c"
        ,sat_assumptions.initial_vac                                                    AS "Initial_Vacancy__c"
        ,sat_assumptions.hold                                                           AS "Hold__c"
        ,sat_assumptions.exit_cap                                                       AS "Assumed_Exit_Cap__c"
        ,sat_assumptions.req_cap_rate                                                   AS "Required_Cap_Rate_Newer__c"
        ,NULL                                                                           AS "Required_Cap_Rate_Older__c"
        ,sat_assumptions.req_discount                                                   AS "Required_Discount__c"
        ,sat_assumptions.exit_costs_flip                                                AS "Exit_Costs_Flip__c"
        ,sat_assumptions.exit_costs_rent                                                AS "Exit_Costs_Rental__c"
        ,sat_assumptions.loan_fees                                                      AS "Loan_Fees__c"
        ,sat_assumptions.pre_secur_period                                               AS "Pre_Secur_Period__c"
        ,sat_assumptions.i_o_period_mnths                                               AS "I_O_Period_Months__c"
        ,sat_assumptions.amortization_mths                                              AS "Amortization_Months__c"
        ,"Estimated_Gross_Income__c" - ("Property_Management_Fee__c" + "Leasing_Fee__c" + "Insurance__c" + "Estimated_Taxes__c" + "Estimated_HOA__c" + "Repairs_and_Maintenance__c" + "CapEx__c" + "Turn__c") AS "Net_Operating_Income__c" 
        ,"List_Price__c" + 800 + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c"                             AS "Basis__c"
        ,IFF(("Net_Operating_Income__c" / "Required_Cap_Rate_Newer__c"   - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") ) < ("Estimated_ARV__c" * (1 - "Required_Discount__c" ) - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") ) 
            ,("Net_Operating_Income__c" / "Required_Cap_Rate_Newer__c"   - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") )
            ,("Estimated_ARV__c" * (1 - "Required_Discount__c" ) - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") )
         )                                                                                                              AS "Max_Rental_Bid_Model__c"
        ,1 - (
          ("Max_Rental_Bid_Model__c" + 800 + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c") 
              / 
           IFF("Estimated_ARV__c" = 0,NULL,"Estimated_ARV__c"))                                                         AS "Discount_at_Max_Bid__c"
        ,IFF(("Estimated_ARV__c" * (1 - 0.05)) /(1 + ((0.20 / 365) * (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" )) ) - ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c") > ("Estimated_ARV__c" * (1 - 0.05)) -  ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c" + "Required_Flip_Profit__c" ) 
            ,("Estimated_ARV__c" * (1 - 0.05)) /(1 + ((0.20 / 365) * (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" ))) - ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c")           
            ,("Estimated_ARV__c" * (1 - 0.05)) -  ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c" + "Required_Flip_Profit__c" )
         )                                                                                                              AS "Max_Flip_Bid_Model__c"  
        ,("Estimated_ARV__c" * (1 - sat_assumptions.exit_costs_flip )) 
          - ("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Rehab_Budget__c" + "Acquisition_Fees__c")             AS "Projected_Flip_Profit__c"                                            
        ,"Projected_Flip_Profit__c" 
                / 
          IFF(("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Acquisition_Fees__c" + "Rehab_Budget__c") = 0
              , 1
              ,("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Acquisition_Fees__c" + "Rehab_Budget__c"))                         AS "Flip_Project_Return__c"
        ,"Flip_Project_Return__c" / ((("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" ) / 365)  AS "Annualized_Flip_Return__c"   
        ,CASE WHEN "Max_Rental_Bid_Model__c" >= ("List_Price__c" * 0.90) THEN 'Green' 
              WHEN "Max_Rental_Bid_Model__c" >= ("List_Price__c" * 0.80) THEN 'Yellow'
              ELSE 'Red' END                                                                                            AS "Deal_Color__c"  
        ,IFF("Max_Flip_Bid_Model__c" > "Max_Rental_Bid_Model__c", "Max_Flip_Bid_Model__c", "Max_Rental_Bid_Model__c")   AS "Max_Offer_Price__c"          
        ,NULL                                                                                                           AS "Libor_Rate__c"
        ,NULL                                                                                                           AS "Reprocess_Date__c"
        ,NVL(sat_assumptions.REHAB_MLS_PSF, 20)                                                                         AS "Rehab_MLS_PSF__c"
        ,NVL(sat_assumptions.REHAB_AUCTION_PSF, 30)                                                                     AS "Rehab_Auction_PSF__c"
        ,sat_assumptions.STATE_INSURANCE_RATE                                                                           AS "State_Insurance_Rate__c"
        ,NVL(sat_assumptions.FLOOD_INSURANCE_RATE,0.0000)                                                               AS "Flood_Insurance_Rate__c"
        ,GREATEST(
             NVL(sat_swift.ETL_INSERTED_DATE, '01/01/1900')
            ,NVL(sat_agent.ETL_INSERTED_DATE, '01/01/1900')
            ,NVL(sat_hc_details.ETL_INSERTED_DATE, '01/01/1900')
            ,NVL(sat_hc_ltv.ETL_INSERTED_DATE, '01/01/1900')
            ,NVL(sat_assumptions.ETL_INSERTED_DATE, '01/01/1900')
            ,NVL(sat_melissa.ETL_INSERTED_DATE, '01/01/1900')
            ,NVL(sat_zillow.ETL_INSERTED_DATE, '01/01/1900'))           AS "ETL_INSERTED_DATE"   
        ,sat_swift.ETL_INSERTED_DATE                                    AS lead_inserted_date
        ,sat_agent.ETL_INSERTED_DATE                                    AS agent_inserted_date
        ,sat_hc_details.ETL_INSERTED_DATE                               AS hc_details_inserted_date
        ,sat_hc_ltv.ETL_INSERTED_DATE                                   AS ltv_inserted_date
        ,sat_assumptions.ETL_INSERTED_DATE                              AS assumptions_inserted_date
        ,sat_melissa.ETL_INSERTED_DATE                                  AS melissa_inserted_date
        ,sat_zillow.ETL_INSERTED_DATE                                   AS zillow_inserted_date
FROM dv.hub_property                      AS hub
     JOIN dv.sat_property_lead_swift      AS sat_swift       ON sat_swift.property_key = hub.property_key AND sat_swift.is_current = TRUE
LEFT JOIN dv.link_agent_property          AS link            ON link.PROPERTY_KEY = sat_swift.PROPERTY_KEY
LEFT JOIN dv.HUB_AGENT                    AS hub_agent       ON hub_agent.AGENT_KEY = link.AGENT_KEY      
LEFT JOIN dv.SAT_AGENT_SWIFT              AS sat_agent       ON sat_agent.AGENT_KEY = hub_agent.AGENT_KEY AND sat_agent.is_current = TRUE        
     JOIN dv.sat_property_assumptions     AS sat_assumptions ON sat_assumptions.property_key = hub.property_key AND sat_assumptions.is_current = TRUE 
LEFT JOIN dv.sat_property_hc_details      AS sat_hc_details  ON sat_hc_details.property_key = hub.property_key AND sat_hc_details.is_current = TRUE
LEFT JOIN dv.sat_property_hc_ltv          AS sat_hc_ltv      ON sat_hc_ltv.property_key = hub.property_key AND sat_hc_ltv.is_current = TRUE
LEFT JOIN dv.sat_property_melissa_details AS sat_melissa     ON sat_melissa.property_key = hub.property_key AND sat_melissa.is_current = TRUE
LEFT JOIN dv.sat_property_zillow_details  AS sat_zillow      ON sat_zillow.property_key = hub.property_key AND sat_zillow.is_current = TRUE
;

/*ROLLBACK*/
SELECT 1;