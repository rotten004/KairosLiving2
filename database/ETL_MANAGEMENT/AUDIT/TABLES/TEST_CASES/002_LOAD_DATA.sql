/*CHANGE*/
INSERT OVERWRITE INTO audit.test_cases (db_name, schema_name, object_name, test_name, test_sql) VALUES 

--DISCOVERY

-- ADMIN.CENSUS
 ('DISCOVERY','ADMIN','CENSUS','PK dupes',           'SELECT TABLE_KEY, COUNT(1) FROM DISCOVERY.ADMIN.CENSUS GROUP BY TABLE_KEY HAVING COUNT(1) > 1')
,('DISCOVERY','ADMIN','CENSUS','UK dupes',           'SELECT FULL_TRACT, ETL_INSERTED_DATE, COUNT(1) FROM DISCOVERY.ADMIN.CENSUS GROUP BY FULL_TRACT, ETL_INSERTED_DATE HAVING COUNT(1) > 1') 
,('DISCOVERY','ADMIN','CENSUS','no is_current',      'SELECT FULL_TRACT, MAX(ETL_INSERTED_DATE) AS ETL_INSERTED_DATE, COUNT(1) FROM DISCOVERY.ADMIN.CENSUS GROUP BY FULL_TRACT HAVING MAX(IS_CURRENT) = FALSE')
,('DISCOVERY','ADMIN','CENSUS','multiple is_current','SELECT FULL_TRACT, COUNT(1) FROM DISCOVERY.ADMIN.CENSUS WHERE IS_CURRENT = TRUE GROUP BY FULL_TRACT HAVING COUNT(1) > 1')

-- GOOGLE.CLEAN_ADDRESS

-- OFFMARKET_ZESTIMATE.OFFMARKET_ZESTIMATE
,('DISCOVERY','OFFMARKET_ZESTIMATE','OFFMARKET_ZESTIMATE','PK dupes',               'SELECT table_key, count(1) FROM DISCOVERY.offmarket_zestimate.offmarket_zestimate GROUP BY table_key HAVING COUNT(1) > 1')
,('DISCOVERY','OFFMARKET_ZESTIMATE','OFFMARKET_ZESTIMATE','AK1 dupes',              'SELECT address_full_id, etl_inserted_date, count(*) FROM DISCOVERY.offmarket_zestimate.offmarket_zestimate GROUP BY address_full_id, etl_inserted_date HAVING COUNT(1) > 1')
,('DISCOVERY','OFFMARKET_ZESTIMATE','OFFMARKET_ZESTIMATE','AK1 no is_current',      'SELECT address_full_id, count(1) FROM DISCOVERY.offmarket_zestimate.offmarket_zestimate GROUP BY address_full_id HAVING MAX(is_current) = FALSE')
,('DISCOVERY','OFFMARKET_ZESTIMATE','OFFMARKET_ZESTIMATE','AK1 multiple is_current','SELECT address_full_id, count(1) FROM DISCOVERY.offmarket_zestimate.offmarket_zestimate WHERE is_current = true GROUP BY address_full_id HAVING COUNT(1) > 1')

-- HOUSECANARY.LEAD_FEED
,('DISCOVERY','HOUSECANARY','LEAD_FEED','PK dupes',                 'SELECT table_key, count(*) FROM DISCOVERY.housecanary.lead_feed GROUP BY table_key HAVING COUNT(*) > 1')
,('DISCOVERY','HOUSECANARY','LEAD_FEED','AK1 dupes',                'SELECT id, etl_inserted_date, count(*) FROM DISCOVERY.housecanary.lead_feed GROUP BY id, etl_inserted_date HAVING COUNT(*) > 1')
,('DISCOVERY','HOUSECANARY','LEAD_FEED','AK1 no is_current',        'SELECT id, count(*) FROM DISCOVERY.housecanary.lead_feed GROUP BY id HAVING MAX(is_current) = FALSE')
,('DISCOVERY','HOUSECANARY','LEAD_FEED','AK1 multiple is_current',  'SELECT id, count(*) FROM DISCOVERY.housecanary.lead_feed WHERE is_current = TRUE GROUP BY id HAVING COUNT(*) > 1')

-- ONE_OFF.ADDRESS_VALIDATOR
,('DISCOVERY','ONE_OFF','ADDRESS_VALIDATOR','PK dupes',           'SELECT TABLE_KEY, COUNT(1) FROM DISCOVERY.ONE_OFF.ADDRESS_VALIDATOR GROUP BY TABLE_KEY HAVING COUNT(1) > 1')
,('DISCOVERY','ONE_OFF','ADDRESS_VALIDATOR','UK dupes',           'SELECT ADDRESS_FULL_ID, ETL_INSERTED_DATE, COUNT(1) FROM DISCOVERY.ONE_OFF.ADDRESS_VALIDATOR GROUP BY ADDRESS_FULL_ID, ETL_INSERTED_DATE HAVING COUNT(1) > 1') 
,('DISCOVERY','ONE_OFF','ADDRESS_VALIDATOR','no is_current',      'SELECT ADDRESS_FULL_ID, MAX(ETL_INSERTED_DATE) AS ETL_INSERTED_DATE, COUNT(1) FROM DISCOVERY.ONE_OFF.ADDRESS_VALIDATOR GROUP BY ADDRESS_FULL_ID HAVING MAX(IS_CURRENT) = FALSE')
,('DISCOVERY','ONE_OFF','ADDRESS_VALIDATOR','multiple is_current','SELECT ADDRESS_FULL_ID, COUNT(1) FROM DISCOVERY.ONE_OFF.ADDRESS_VALIDATOR WHERE IS_CURRENT = TRUE GROUP BY ADDRESS_FULL_ID HAVING COUNT(1) > 1')

-- ONE_OFF.BUSTOFFER
,('DISCOVERY','ONE_OFF','BUSTOFFER','PK dupes',           'SELECT TABLE_KEY, COUNT(1) FROM DISCOVERY.ONE_OFF.BUSTOFFER GROUP BY TABLE_KEY HAVING COUNT(1) > 1')
,('DISCOVERY','ONE_OFF','BUSTOFFER','UK dupes',           'SELECT ADDRESS_FULL_ID, ETL_INSERTED_DATE, COUNT(1) FROM DISCOVERY.ONE_OFF.BUSTOFFER GROUP BY ADDRESS_FULL_ID, ETL_INSERTED_DATE HAVING COUNT(1) > 1') 
,('DISCOVERY','ONE_OFF','BUSTOFFER','no is_current',      'SELECT ADDRESS_FULL_ID, MAX(ETL_INSERTED_DATE) AS ETL_INSERTED_DATE, COUNT(1) FROM DISCOVERY.ONE_OFF.BUSTOFFER GROUP BY ADDRESS_FULL_ID HAVING MAX(IS_CURRENT) = FALSE')
,('DISCOVERY','ONE_OFF','BUSTOFFER','multiple is_current','SELECT ADDRESS_FULL_ID, COUNT(1) FROM DISCOVERY.ONE_OFF.BUSTOFFER WHERE IS_CURRENT = TRUE GROUP BY ADDRESS_FULL_ID HAVING COUNT(1) > 1')

-- ONE_OFF.DEAL_UPLOAD
,('DISCOVERY','ONE_OFF','DEAL_UPLOAD','PK dupes',           'SELECT TABLE_KEY, COUNT(1) FROM DISCOVERY.ONE_OFF.DEAL_UPLOAD GROUP BY TABLE_KEY HAVING COUNT(1) > 1')
,('DISCOVERY','ONE_OFF','DEAL_UPLOAD','UK dupes',           'SELECT ADDRESS_FULL_ID, ETL_INSERTED_DATE, COUNT(1) FROM DISCOVERY.ONE_OFF.DEAL_UPLOAD GROUP BY ADDRESS_FULL_ID, ETL_INSERTED_DATE HAVING COUNT(1) > 1') 
,('DISCOVERY','ONE_OFF','DEAL_UPLOAD','no is_current',      'SELECT ADDRESS_FULL_ID, MAX(ETL_INSERTED_DATE) AS ETL_INSERTED_DATE, COUNT(1) FROM DISCOVERY.ONE_OFF.DEAL_UPLOAD GROUP BY ADDRESS_FULL_ID HAVING MAX(IS_CURRENT) = FALSE')
,('DISCOVERY','ONE_OFF','DEAL_UPLOAD','multiple is_current','SELECT ADDRESS_FULL_ID, COUNT(1) FROM DISCOVERY.ONE_OFF.DEAL_UPLOAD WHERE IS_CURRENT = TRUE GROUP BY ADDRESS_FULL_ID HAVING COUNT(1) > 1')

-- SALESFORCE.LEAD
,('DISCOVERY','SALESFORCE','LEAD','PK dupes',           'SELECT TABLE_KEY, COUNT(1) FROM DISCOVERY.SALESFORCE.LEAD GROUP BY TABLE_KEY HAVING COUNT(1) > 1')
,('DISCOVERY','SALESFORCE','LEAD','UK dupes',           'SELECT ID, ETL_INSERTED_DATE, COUNT(1) FROM DISCOVERY.SALESFORCE.LEAD GROUP BY ID, ETL_INSERTED_DATE HAVING COUNT(1) > 1') 
,('DISCOVERY','SALESFORCE','LEAD','no is_current',      'SELECT ID, MAX(ETL_INSERTED_DATE) AS ETL_INSERTED_DATE, COUNT(1) FROM DISCOVERY.SALESFORCE.LEAD GROUP BY ID HAVING MAX(IS_CURRENT) = FALSE')
,('DISCOVERY','SALESFORCE','LEAD','multiple is_current','SELECT ID, COUNT(1) FROM DISCOVERY.SALESFORCE.LEAD WHERE IS_CURRENT = TRUE GROUP BY ID HAVING COUNT(1) > 1')

-- ZILLOW.ZESTIMATES
,('DISCOVERY','ZILLOW','ZESTIMATES','PK dupes',           'SELECT TABLE_KEY, COUNT(1) FROM DISCOVERY.ZILLOW.ZESTIMATES GROUP BY TABLE_KEY HAVING COUNT(1) > 1')
,('DISCOVERY','ZILLOW','ZESTIMATES','UK dupes',           'SELECT ZPID, ETL_INSERTED_DATE, COUNT(1) FROM DISCOVERY.ZILLOW.ZESTIMATES GROUP BY ZPID, ETL_INSERTED_DATE HAVING COUNT(1) > 1') 
,('DISCOVERY','ZILLOW','ZESTIMATES','no is_current',      'SELECT ZPID, MAX(ETL_INSERTED_DATE) AS ETL_INSERTED_DATE, COUNT(1) FROM DISCOVERY.ZILLOW.ZESTIMATES GROUP BY ZPID HAVING MAX(IS_CURRENT) = FALSE')
,('DISCOVERY','ZILLOW','ZESTIMATES','multiple is_current','SELECT ZPID, COUNT(1) FROM DISCOVERY.ZILLOW.ZESTIMATES WHERE IS_CURRENT = TRUE GROUP BY ZPID HAVING COUNT(1) > 1')


--DATAHUB

-- HUB_AGENT
,('DATAHUB','DV','HUB_AGENT','PK dupes','SELECT agent_key, count(*) FROM DATAHUB.dv.hub_agent GROUP BY agent_key HAVING COUNT(*) > 1')

-- HUB_LEAD
,('DATAHUB','DV','HUB_LEAD','PK dupes', 'SELECT lead_key, count(*) FROM DATAHUB.dv.hub_lead GROUP BY lead_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','HUB_LEAD','AK1 dupes','SELECT salesforce_lead_id, count(*) FROM DATAHUB.dv.hub_lead GROUP BY salesforce_lead_id HAVING COUNT(*) > 1')

-- HUB_PROPERTY
,('DATAHUB','DV','HUB_PROPERTY','PK dupes', 'SELECT property_key, count(*) FROM DATAHUB.dv.hub_property GROUP BY property_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','HUB_PROPERTY','AK1 dupes','SELECT formatted_address_id, count(*) FROM DATAHUB.dv.hub_property GROUP BY formatted_address_id HAVING COUNT(*) > 1')

-- LINK_AGENT_PROPERTY
,('DATAHUB','DV','LINK_AGENT_PROPERTY','PK dupes', 'SELECT agent_property_key, count(*) FROM DATAHUB.dv.link_agent_property GROUP BY agent_property_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','LINK_AGENT_PROPERTY','AK1 dupes','SELECT agent_key, property_key, count(*) FROM DATAHUB.dv.link_agent_property GROUP BY agent_key, property_key HAVING COUNT(*) > 1')

-- SAT_ADDRESS_VALIDATOR
,('DATAHUB','DV','SAT_ADDRESS_VALIDATOR','PK dupes',             'SELECT table_key, count(1) FROM DATAHUB.DV.SAT_ADDRESS_VALIDATOR GROUP BY table_key HAVING COUNT(1) > 1')
,('DATAHUB','DV','SAT_ADDRESS_VALIDATOR','AK dupes',             'SELECT original_address_id, etl_inserted_date, count(1) FROM DATAHUB.DV.SAT_ADDRESS_VALIDATOR GROUP BY original_address_id, etl_inserted_date HAVING COUNT(1) > 1')
,('DATAHUB','DV','SAT_ADDRESS_VALIDATOR','no is_current',        'SELECT original_address_id, count(1) FROM DATAHUB.DV.SAT_ADDRESS_VALIDATOR GROUP BY ORIGINAL_ADDRESS_ID HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_ADDRESS_VALIDATOR','multiple is_current',  'SELECT original_address_id, count(2) FROM DATAHUB.DV.SAT_ADDRESS_VALIDATOR WHERE is_current = TRUE GROUP BY ORIGINAL_ADDRESS_ID HAVING COUNT(1) > 1')
,('DATAHUB','DV','SAT_ADDRESS_VALIDATOR','multiple effective-to','SELECT original_address_id, EFFECTIVE_TO_DATE, count(1) FROM DATAHUB.DV.SAT_ADDRESS_VALIDATOR GROUP BY ORIGINAL_ADDRESS_ID, EFFECTIVE_TO_DATE HAVING COUNT(1) > 1')

-- SAT_AGENT_DEAL_UPLOAD
,('DATAHUB','DV','SAT_AGENT_DEAL_UPLOAD','PK dupes', 'SELECT agent_key, count(*) FROM DATAHUB.dv.SAT_AGENT_DEAL_UPLOAD GROUP BY agent_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_AGENT_DEAL_UPLOAD','AK1 dupes','SELECT LISTING_OFFICE_NAME, LISTING_AGENT_NAME, LISTING_AGENT_PHONE, LISTING_AGENT_EMAIL, count(*) FROM DATAHUB.dv.SAT_AGENT_DEAL_UPLOAD GROUP BY LISTING_OFFICE_NAME, LISTING_AGENT_NAME, LISTING_AGENT_PHONE, LISTING_AGENT_EMAIL HAVING COUNT(*) > 1')

-- SAT_AGENT_HC
,('DATAHUB','DV','SAT_AGENT_HC','PK dupes', 'SELECT agent_key, count(*) FROM DATAHUB.dv.SAT_AGENT_HC GROUP BY agent_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_AGENT_HC','AK1 dupes','SELECT LISTING_OFFICE_NAME, LISTING_AGENT_NAME, LISTING_AGENT_PHONE, LISTING_AGENT_EMAIL, count(*) FROM DATAHUB.dv.SAT_AGENT_HC GROUP BY LISTING_OFFICE_NAME, LISTING_AGENT_NAME, LISTING_AGENT_PHONE, LISTING_AGENT_EMAIL HAVING COUNT(*) > 1')

-- SAT_AGENT_SWIFT
,('DATAHUB','DV','SAT_AGENT_SWIFT','PK dupes', 'SELECT agent_key, count(*) FROM DATAHUB.dv.SAT_AGENT_SWIFT GROUP BY agent_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_AGENT_SWIFT','AK1 dupes','SELECT LISTING_OFFICE_NAME, LISTING_AGENT_NAME, LISTING_AGENT_PHONE, LISTING_AGENT_EMAIL, count(*) FROM DATAHUB.dv.SAT_AGENT_SWIFT GROUP BY LISTING_OFFICE_NAME, LISTING_AGENT_NAME, LISTING_AGENT_PHONE, LISTING_AGENT_EMAIL HAVING COUNT(*) > 1')

-- SAT_LEAD_SALESFORCE
,('DATAHUB','DV','SAT_LEAD_SALESFORCE','PK dupes',           'SELECT TABLE_KEY, count(*) FROM DATAHUB.dv.sat_lead_salesforce GROUP BY TABLE_KEY HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_LEAD_SALESFORCE','AK1 dupes',          'SELECT lead_key, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_lead_salesforce GROUP BY lead_key, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_LEAD_SALESFORCE','AK2 dupes',          'SELECT id, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_lead_salesforce GROUP BY id, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_LEAD_SALESFORCE','no is_current',      'SELECT id, max(effective_to_date) as effective_to_date, count(*) FROM DATAHUB.dv.sat_lead_salesforce GROUP BY id HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_LEAD_SALESFORCE','multiple is_current','SELECT id, count(*) FROM DATAHUB.dv.sat_lead_salesforce WHERE is_current = TRUE GROUP BY id HAVING COUNT(*) > 1')

-- SAT_PROPERTY_ASSUMPTIONS
,('DATAHUB','DV','SAT_PROPERTY_ASSUMPTIONS','PK dupes',             'SELECT table_key, count(*) FROM DATAHUB.dv.sat_property_assumptions GROUP BY table_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_ASSUMPTIONS','AK1 dupes',            'SELECT property_key, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_assumptions GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_ASSUMPTIONS','AK2 dupes',            'SELECT formatted_address_id, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_assumptions GROUP BY formatted_address_id, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_ASSUMPTIONS','no is_current',        'SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_assumptions GROUP BY property_key HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_PROPERTY_ASSUMPTIONS','multiple is_current',  'SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_assumptions WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_ASSUMPTIONS','multiple effective-to','SELECT FORMATTED_ADDRESS_ID, EFFECTIVE_TO_DATE, count(*) FROM DATAHUB.dv.sat_property_assumptions GROUP BY FORMATTED_ADDRESS_ID, EFFECTIVE_TO_DATE HAVING COUNT(*) > 1')

-- SAT_PROPERTY_HC_DETAILS
,('DATAHUB','DV','SAT_PROPERTY_HC_DETAILS','PK dupes',               'SELECT table_key, count(*) FROM DATAHUB.dv.sat_property_hc_details GROUP BY table_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_HC_DETAILS','AK1 dupes',              'SELECT property_key, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_hc_details GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_HC_DETAILS','AK2 dupes',              'SELECT FORMATTED_address_id, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_hc_details GROUP BY FORMATTED_address_id, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_HC_DETAILS','AK1 no is_current',      'SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_hc_details GROUP BY property_key HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_PROPERTY_HC_DETAILS','AK1 multiple is_current','SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_hc_details WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_HC_DETAILS','AK2 no is_current',      'SELECT FORMATTED_address_id, count(*) FROM DATAHUB.dv.sat_property_hc_details GROUP BY FORMATTED_address_id HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_PROPERTY_HC_DETAILS','AK2 multiple_is_current','SELECT FORMATTED_address_id, count(*) FROM DATAHUB.dv.sat_property_hc_details WHERE is_current = TRUE GROUP BY FORMATTED_address_id HAVING COUNT(*) > 1')

-- SAT_PROPERTY_HC_LTV
,('DATAHUB','DV','SAT_PROPERTY_HC_LTV','PK dupes',               'SELECT table_key, count(*) FROM DATAHUB.dv.sat_property_hc_ltv GROUP BY table_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_HC_LTV','AK1 dupes',              'SELECT property_key, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_hc_ltv GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_HC_LTV','AK2 dupes',              'SELECT formatted_address_id, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_hc_ltv GROUP BY formatted_address_id, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_HC_LTV','AK1 no is_current',      'SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_hc_ltv GROUP BY property_key HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_PROPERTY_HC_LTV','AK1 multiple is_current','SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_hc_ltv WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_HC_LTV','AK2 no is_current',      'SELECT formatted_address_id, count(*) FROM DATAHUB.dv.sat_property_hc_ltv GROUP BY formatted_address_id HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_PROPERTY_HC_LTV','AK2 multiple_is_current','SELECT formatted_address_id, count(*) FROM DATAHUB.dv.sat_property_hc_ltv WHERE is_current = TRUE GROUP BY formatted_address_id HAVING COUNT(*) > 1')

-- SAT_PROPERTY_LEAD_DEAL_UPLOAD
,('DATAHUB','DV','SAT_PROPERTY_LEAD_DEAL_UPLOAD','PK dupes',               'SELECT table_key, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_DEAL_UPLOAD GROUP BY table_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_DEAL_UPLOAD','AK1 dupes',              'SELECT property_key, etl_inserted_date, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_DEAL_UPLOAD GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_DEAL_UPLOAD','AK2 dupes',              'SELECT original_address_id, etl_inserted_date, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_DEAL_UPLOAD GROUP BY original_address_id, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_DEAL_UPLOAD','AK1 no is_current',      'SELECT property_key, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_DEAL_UPLOAD GROUP BY property_key HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_DEAL_UPLOAD','AK1 multiple is_current','SELECT property_key, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_DEAL_UPLOAD WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_DEAL_UPLOAD','AK2 no is_current',      'SELECT original_address_id, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_DEAL_UPLOAD GROUP BY original_address_id HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_DEAL_UPLOAD','AK2 multiple_is_current','SELECT original_address_id, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_DEAL_UPLOAD WHERE is_current = TRUE GROUP BY original_address_id HAVING COUNT(*) > 1')

-- SAT_PROPERTY_LEAD_HOUSECANARY
,('DATAHUB','DV','SAT_PROPERTY_LEAD_HOUSECANARY','PK dupes',                'SELECT table_key, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_HOUSECANARY GROUP BY table_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_HOUSECANARY','AK1 dupes',               'SELECT property_key, etl_inserted_date, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_HOUSECANARY GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_HOUSECANARY','AK2 dupes',               'SELECT original_address_id, etl_inserted_date, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_HOUSECANARY GROUP BY original_address_id, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_HOUSECANARY','AK1 no is_current',       'SELECT property_key, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_HOUSECANARY GROUP BY property_key HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_HOUSECANARY','AK1 multiple is_current', 'SELECT property_key, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_HOUSECANARY WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_HOUSECANARY','AK2 no is_current',       'SELECT original_address_id, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_HOUSECANARY GROUP BY original_address_id HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_HOUSECANARY','AK2 multiple_is_current', 'SELECT original_address_id, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_HOUSECANARY WHERE is_current = TRUE GROUP BY original_address_id HAVING COUNT(*) > 1')

-- SAT_PROPERTY_LEAD_SWIFT
,('DATAHUB','DV','SAT_PROPERTY_LEAD_SWIFT','PK dupes',               'SELECT table_key, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_SWIFT GROUP BY table_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_SWIFT','AK1 dupes',              'SELECT property_key, etl_inserted_date, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_SWIFT GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_SWIFT','AK2 dupes',              'SELECT original_address_id, etl_inserted_date, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_SWIFT GROUP BY original_address_id, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_SWIFT','AK1 no is_current',      'SELECT property_key, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_SWIFT GROUP BY property_key HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_SWIFT','AK1 multiple is_current','SELECT property_key, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_SWIFT WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_SWIFT','AK2 no is_current',      'SELECT original_address_id, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_SWIFT GROUP BY original_address_id HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_PROPERTY_LEAD_SWIFT','AK2 multiple_is_current','SELECT original_address_id, count(*) FROM DATAHUB.dv.SAT_PROPERTY_LEAD_SWIFT WHERE is_current = TRUE GROUP BY original_address_id HAVING COUNT(*) > 1')

-- SAT_PROPERTY_MELISSA_DETAILS
,('DATAHUB','DV','SAT_PROPERTY_MELISSA_DETAILS','PK dupes',                 'SELECT table_key, count(*) FROM DATAHUB.dv.sat_property_melissa_details GROUP BY table_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_MELISSA_DETAILS','AK1 dupes',                'SELECT property_key, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_melissa_details GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_MELISSA_DETAILS','AK2 dupes',                'SELECT formatted_address_id, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_melissa_details GROUP BY formatted_address_id, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_MELISSA_DETAILS','AK1 no is_current',        'SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_melissa_details GROUP BY property_key HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_PROPERTY_MELISSA_DETAILS','AK1 multiple is_current',  'SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_melissa_details WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_MELISSA_DETAILS','AK2 no is_current',        'SELECT formatted_address_id, count(*) FROM DATAHUB.dv.sat_property_melissa_details GROUP BY formatted_address_id HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_PROPERTY_MELISSA_DETAILS','AK2 multiple is_current',  'SELECT formatted_address_id, count(*) FROM DATAHUB.dv.sat_property_melissa_details WHERE is_current = TRUE GROUP BY formatted_address_id HAVING COUNT(*) > 1')

-- SAT_PROPERTY_ZILLOW_DETAILS
,('DATAHUB','DV','SAT_PROPERTY_ZILLOW_DETAILS','PK dupes',               'SELECT table_key, count(*) FROM DATAHUB.dv.sat_property_zillow_details GROUP BY table_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_ZILLOW_DETAILS','AK1 dupes',              'SELECT property_key, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_zillow_details GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_ZILLOW_DETAILS','AK2 dupes',              'SELECT formatted_address_id, etl_inserted_date, count(*) FROM DATAHUB.dv.sat_property_zillow_details GROUP BY formatted_address_id, etl_inserted_date HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_ZILLOW_DETAILS','AK1 no is_current',      'SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_zillow_details GROUP BY property_key HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_PROPERTY_ZILLOW_DETAILS','AK1 multiple is_current','SELECT property_key, count(*) FROM DATAHUB.dv.sat_property_zillow_details WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1')
,('DATAHUB','DV','SAT_PROPERTY_ZILLOW_DETAILS','AK2 no is_current',      'SELECT formatted_address_id, count(*) FROM DATAHUB.dv.sat_property_zillow_details GROUP BY formatted_address_id HAVING MAX(is_current) = FALSE')
,('DATAHUB','DV','SAT_PROPERTY_ZILLOW_DETAILS','AK2 multiple is_current','SELECT formatted_address_id, count(*) FROM DATAHUB.dv.sat_property_zillow_details WHERE is_current = TRUE GROUP BY formatted_address_id HAVING COUNT(*) > 1')

;

/*ROLLBACK*/
SELECT 1;