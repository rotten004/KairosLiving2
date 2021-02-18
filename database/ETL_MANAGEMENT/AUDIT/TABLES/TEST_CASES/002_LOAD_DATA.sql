/*CHANGE*/
INSERT OVERWRITE INTO audit.test_cases (db_name, schema_name, object_name, test_name, test_sql) VALUES 
-- GOOGLE.CLEAN_ADDRESS

-- ZILLOW.ZESTIMATES

-- ZILLOW.OFFMARKET_ZESTIMATE
('DISCOVERY','OFFMARKET_ZESTIMATE','OFFMARKET_ZESTIMATE','PK dupes','SELECT table_key, count(*) FROM DISCOVERY.offmarket_zestimate.offmarket_zestimate GROUP BY table_key HAVING COUNT(*) > 1'),
('DISCOVERY','OFFMARKET_ZESTIMATE','OFFMARKET_ZESTIMATE','AK1 dupes','SELECT address_full, etl_inserted_date, count(*) FROM DISCOVERY.offmarket_zestimate.offmarket_zestimate GROUP BY address_full, etl_inserted_date HAVING COUNT(*) > 1'),
('DISCOVERY','OFFMARKET_ZESTIMATE','OFFMARKET_ZESTIMATE','AK1 no is_current','SELECT address_full, count(*) FROM DISCOVERY.offmarket_zestimate.offmarket_zestimate GROUP BY address_full HAVING MAX(is_current) = FALSE'),
('DISCOVERY','OFFMARKET_ZESTIMATE','OFFMARKET_ZESTIMATE','AK1 multiple is_current','SELECT address_full, count(*) FROM DISCOVERY.offmarket_zestimate.offmarket_zestimate WHERE is_current = true GROUP BY address_full HAVING COUNT(*) > 1'),

-- HOUSECANARY.LEAD_FEED
('DISCOVERY','HOUSECANARY','LEAD_FEED','PK dupes','SELECT table_key, count(*) FROM DISCOVERY.housecanary.lead_feed GROUP BY table_key HAVING COUNT(*) > 1'),
('DISCOVERY','HOUSECANARY','LEAD_FEED','AK1 dupes','SELECT id, etl_inserted_date, count(*) FROM DISCOVERY.housecanary.lead_feed GROUP BY id, etl_inserted_date HAVING COUNT(*) > 1'),
('DISCOVERY','HOUSECANARY','LEAD_FEED','AK1 no is_current','SELECT id, count(*) FROM DISCOVERY.housecanary.lead_feed GROUP BY id HAVING MAX(is_current) = FALSE'),
('DISCOVERY','HOUSECANARY','LEAD_FEED','AK1 multiple is_current','SELECT id, count(*) FROM DISCOVERY.housecanary.lead_feed WHERE is_current = TRUE GROUP BY id HAVING COUNT(*) > 1'),

-- HUB_AGENT
('DATAHUB','DV','HUB_AGENT','PK dupes','SELECT agent_key, count(*) FROM DATAHUB.dv.hub_agent GROUP BY agent_key HAVING COUNT(*) > 1'),

-- HUB_LEAD
('DATAHUB','DV','HUB_LEAD','PK dupes','SELECT lead_key, count(*) FROM DATAHUB.dv.hub_lead GROUP BY lead_key HAVING COUNT(*) > 1'),
('DATAHUB','DV','HUB_LEAD','AK1 dupes','SELECT salesforce_lead_id, count(*) FROM DATAHUB.dv.hub_lead GROUP BY salesforce_lead_id HAVING COUNT(*) > 1'),

-- HUB_PROPERTY
('DATAHUB','DV','HUB_PROPERTY','PK dupes','SELECT property_key, count(*) FROM DATAHUB.dv.hub_property GROUP BY property_key HAVING COUNT(*) > 1'),
('DATAHUB','DV','HUB_PROPERTY','AK1 dupes','SELECT formatted_address_id, count(*) FROM DATAHUB.dv.hub_property GROUP BY formatted_address_id HAVING COUNT(*) > 1'),

-- LINK_AGENT_PROPERTY
('DATAHUB','DV','LINK_AGENT_PROPERTY','PK dupes','SELECT agent_property_key, count(*) FROM DATAHUB.dv.link_agent_property GROUP BY agent_property_key HAVING COUNT(*) > 1'),
('DATAHUB','DV','LINK_AGENT_PROPERTY','AK1 dupes','SELECT agent_key, property_key, count(*) FROM DATAHUB.dv.link_agent_property GROUP BY agent_key, property_key HAVING COUNT(*) > 1'),

-- SAT_AGENT_HC

-- SAT_LEAD_SALESFORCE
    --need to add PK
('DATAHUB','DV','SAT_LEAD_SALESFORCE','AK1 dupes','SELECT lead_key, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_lead_salesforce GROUP BY lead_key, etl_inserted_date HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_LEAD_SALESFORCE','AK2 dupes','SELECT id, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_lead_salesforce GROUP BY id, etl_inserted_date HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_LEAD_SALESFORCE','no is_current','SELECT id, max(effective_to_date) as effective_to_date, count(*) FROM DATAHUB.dv.sat_lead_salesforce GROUP BY id HAVING MAX(is_current) = FALSE'),
('DATAHUB','DV','SAT_LEAD_SALESFORCE','multiple is_current','SELECT id, count(*) FROM DATAHUB.dv.sat_lead_salesforce WHERE is_current = TRUE GROUP BY id HAVING COUNT(*) > 1'),

-- SAT_PROPERTY_ASSUMPTIONS
('DATAHUB','DV','SAT_PROPERTY_ASSUMPTIONS','PK dupes','SELECT table_key, count(*) FROM DATAHUB.dv.sat_property_assumptions GROUP BY table_key HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_ASSUMPTIONS','AK1 dupes','SELECT property_key, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_assumptions GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_ASSUMPTIONS','no is_current','SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_assumptions GROUP BY property_key HAVING MAX(is_current) = FALSE'),
('DATAHUB','DV','SAT_PROPERTY_ASSUMPTIONS','multipe is_current','SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_assumptions WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1'),

-- SAT_PROPERTY_HC_DETAILS
('DATAHUB','DV','SAT_PROPERTY_HC_DETAILS','PK dupes','SELECT table_key, count(*) FROM DATAHUB.dv.sat_property_hc_details GROUP BY table_key HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_HC_DETAILS','AK1 dupes','SELECT property_key, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_hc_details GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_HC_DETAILS','AK2 dupes','SELECT original_address_id, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_hc_details GROUP BY original_address_id, etl_inserted_date HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_HC_DETAILS','AK1 no is_current','SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_hc_details GROUP BY property_key HAVING MAX(is_current) = FALSE'),
('DATAHUB','DV','SAT_PROPERTY_HC_DETAILS','AK1 multiple is_current','SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_hc_details WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_HC_DETAILS','AK2 no is_current','SELECT original_address_id, count(*) FROM DATAHUB.dv.sat_property_hc_details GROUP BY original_address_id HAVING MAX(is_current) = FALSE'),
('DATAHUB','DV','SAT_PROPERTY_HC_DETAILS','AK2 multiple_is_current','SELECT original_address_id, count(*) FROM DATAHUB.dv.sat_property_hc_details WHERE is_current = TRUE GROUP BY original_address_id HAVING COUNT(*) > 1'),

-- SAT_PROPERTY_HC_LEAD_FEED
('DATAHUB','DV','SAT_PROPERTY_HC_LEAD_FEED','PK dupes','SELECT table_key, count(*) FROM DATAHUB.dv.sat_property_hc_lead_feed GROUP BY table_key HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_HC_LEAD_FEED','AK1 dupes','SELECT property_key, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_hc_lead_feed GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_HC_LEAD_FEED','AK2 dupes','SELECT original_address_id, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_hc_lead_feed GROUP BY original_address_id, etl_inserted_date HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_HC_LEAD_FEED','AK1 no is_current','SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_hc_lead_feed GROUP BY property_key HAVING MAX(is_current) = FALSE'),
('DATAHUB','DV','SAT_PROPERTY_HC_LEAD_FEED','AK1 multiple is_current','SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_hc_lead_feed WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_HC_LEAD_FEED','AK2 no is_current','SELECT original_address_id, count(*) FROM DATAHUB.dv.sat_property_hc_lead_feed GROUP BY original_address_id HAVING MAX(is_current) = FALSE'),
('DATAHUB','DV','SAT_PROPERTY_HC_LEAD_FEED','AK2 multiple_is_current','SELECT original_address_id, count(*) FROM DATAHUB.dv.sat_property_hc_lead_feed WHERE is_current = TRUE GROUP BY original_address_id HAVING COUNT(*) > 1'),

-- SAT_PROPERTY_HC_LTV
('DATAHUB','DV','SAT_PROPERTY_HC_LTV','PK dupes','SELECT table_key, count(*) FROM DATAHUB.dv.sat_property_hc_ltv GROUP BY table_key HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_HC_LTV','AK1 dupes','SELECT property_key, etl_inserted_date, max(hash_diff_key) as hash_diff_key, count(*) FROM DATAHUB.dv.sat_property_hc_ltv GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_HC_LTV','AK2 dupes','SELECT formatted_address, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_hc_ltv GROUP BY formatted_address, etl_inserted_date HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_HC_LTV','AK1 no is_current','SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_hc_ltv GROUP BY property_key HAVING MAX(is_current) = FALSE'),
('DATAHUB','DV','SAT_PROPERTY_HC_LTV','AK1 multiple is_current','SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_hc_ltv WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_HC_LTV','AK2 no is_current','SELECT formatted_address, count(*) FROM DATAHUB.dv.sat_property_hc_ltv GROUP BY formatted_address HAVING MAX(is_current) = FALSE'),
('DATAHUB','DV','SAT_PROPERTY_HC_LTV','AK2 multiple_is_current','SELECT formatted_address, count(*) FROM DATAHUB.dv.sat_property_hc_ltv WHERE is_current = TRUE GROUP BY formatted_address HAVING COUNT(*) > 1'),

-- SAT_PROPERTY_MELISSA_DETAILS
('DATAHUB','DV','SAT_PROPERTY_MELISSA_DETAILS','PK dupes','SELECT table_key, count(*) FROM DATAHUB.dv.sat_property_melissa_details GROUP BY table_key HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_MELISSA_DETAILS','AK1 dupes','SELECT property_key, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_melissa_details GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_MELISSA_DETAILS','AK2 dupes','SELECT formatted_address_id, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_melissa_details GROUP BY formatted_address_id, etl_inserted_date HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_MELISSA_DETAILS','AK1 no is_current','SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_melissa_details GROUP BY property_key HAVING MAX(is_current) = FALSE'),
('DATAHUB','DV','SAT_PROPERTY_MELISSA_DETAILS','AK1 multiple is_current','SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_melissa_details WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_MELISSA_DETAILS','AK2 no is_current','SELECT formatted_address_id, count(*) FROM DATAHUB.dv.sat_property_melissa_details GROUP BY formatted_address_id HAVING MAX(is_current) = FALSE'),
('DATAHUB','DV','SAT_PROPERTY_MELISSA_DETAILS','AK2 multiple is_current','SELECT formatted_address_id, count(*) FROM DATAHUB.dv.sat_property_melissa_details WHERE is_current = TRUE GROUP BY formatted_address_id HAVING COUNT(*) > 1'),

-- SAT_PROPERTY_ZILLOW_DETAILS
--('DATAHUB','DV','SAT_PROPERTY_ZILLOW_DETAILS','PK dupes','SELECT table_key, count(*) FROM DATAHUB.dv.sat_property_zillow_details GROUP BY table_key HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_ZILLOW_DETAILS','AK1 dupes','SELECT property_key, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_zillow_details GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_ZILLOW_DETAILS','AK2 dupes','SELECT formatted_address, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_zillow_details GROUP BY formatted_address, etl_inserted_date HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_ZILLOW_DETAILS','AK1 no is_current','SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_zillow_details GROUP BY property_key HAVING MAX(is_current) = FALSE'),
('DATAHUB','DV','SAT_PROPERTY_ZILLOW_DETAILS','AK1 multiple is_current','SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_zillow_details WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1'),
('DATAHUB','DV','SAT_PROPERTY_ZILLOW_DETAILS','AK2 no is_current','SELECT formatted_address, count(*) FROM DATAHUB.dv.sat_property_zillow_details GROUP BY formatted_address HAVING MAX(is_current) = FALSE'),
('DATAHUB','DV','SAT_PROPERTY_ZILLOW_DETAILS','AK2 multiple is_current','SELECT formatted_address, count(*) FROM DATAHUB.dv.sat_property_zillow_details WHERE is_current = TRUE GROUP BY formatted_address HAVING COUNT(*) > 1')

;

/*ROLLBACK*/
--('DATAHUB','DV','SAT_PROPERTY_','',''),
