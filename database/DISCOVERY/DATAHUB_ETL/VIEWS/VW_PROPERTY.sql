/*CHANGE*/

create or replace view DATAHUB_ETL.VW_PROPERTY(
	PROPERTY_KEY,
	PROPERTY_ID,
	UNIT_ID,
	YARDI_PROPERTY_CODE,
	ADDRESS,
	CITY,
	STATE,
	ZIP_CODE,
	COUNTY,
	REGION,
	MARKET_MSA,
	SERVICE_AREA,
	LATITUDE,
	LONGITUDE,
	LEGAL_ENTITY,
	DIRECT_OWNER,
	DEAL_NAME,
	INVESTMENT_TYPE,
	ACQUISITION_TYPE,
	ACQUISITION_SOURCE,
	ACQUISITION_STATUS,
	TAX_PIN,
	PROPERTY_TYPE,
	COMMUNITY_SUBDIVISION,
	LOT,
	LOT_SIZE,
	FLOORPLAN,
	LEVELS,
	YEAR_BUILT,
	SQUARE_FEET,
	BEDROOMS,
	BATHROOMS,
	BASEMENT,
	POOL,
	ACQUISITION_DATE,
	DISPOSITION_DATE,
	DISPOSITION_STATUS,
	INITIAL_REHAB_COMPLETION_DATE,
	STABILIZATION_DATE,
	IN_SERVICE_DATE,
	FINANCED_DATE,
	SECURITIZATION_DATE,
	LENDER,
	HOA,
	FUND,
	PURCHASE_PRICE,
	INVESTMENT_BASIS,
	DEBT_OUTSTANDING,
	LATEST_VALUATION_DATE,
	LATEST_VALUATION_TYPE,
	LATEST_VALUATION,
	YARDI_EXCLUDED_IND,
	YARDI_URL,
	MAILBOX_INFORMATION,
	LOCKBOX_CODE,
	LOCKBOX_INTERIOR_CODE,
	SALESFORCE_HOME_ID,
	RENT_CAFE_PROPERTY_ID,
	RENT_CAFE_PROPERTY_CODE,
	RENTCHECK_PROPERTY_ID,
	RENTCHECK_URL,
	RENTLY_PROPERTY_ID,
	RENTLY_ASSET_ID,
	RENTLY_STATUS,
	RENTLY_URL,
	RENTLY_ASSET_URL
) as

SELECT DISTINCT 
    HASH (prop.HMY) AS PROPERTY_KEY	
	, prop.HMY AS PROPERTY_ID
	, kl_prop.hUNIT AS UNIT_ID
	, prop.SCODE AS YARDI_PROPERTY_CODE
	, prop.SADDR1 AS ADDRESS
	, prop.SCITY AS CITY
	, prop.SSTATE AS STATE
	, prop.SZIPCODE AS ZIP_CODE
	, kl_prop.county AS COUNTY
	, kl_prop.region AS REGION
	, kl_prop.market_msa AS MARKET_MSA
	, kl_prop.SERVICE_AREA AS SERVICE_AREA
	, kl_prop.latitude AS LATITUDE
	, kl_prop.longitude AS LONGITUDE
	, kl_prop.legal_entity AS LEGAL_ENTITY
	, kl_prop.direct_owner AS DIRECT_OWNER
	, kl_prop.deal_name AS DEAL_NAME
	, kl_prop.investment_type AS INVESTMENT_TYPE
	, kl_prop.ACQUISITION_TYPE AS ACQUISITION_TYPE
	, kl_prop.acquisition_source AS ACQUISITION_SOURCE
	, kl_prop.acquisition_status AS ACQUISITION_STATUS
	, kl_prop.tax_pin AS TAX_PIN
	, kl_prop.property_type AS PROPERTY_TYPE
	, kl_prop.community_subdivision AS COMMUNITY_SUBDIVISION
	, kl_prop.lot AS LOT
	, sfhh.dLotSize AS LOT_SIZE
	, kl_prop.floorplan AS FLOORPLAN
	, kl_prop.levels AS LEVELS
	, kl_prop.year_built AS YEAR_BUILT
	, round(kl_prop.square_feet, 0) AS SQUARE_FEET
	, kl_prop.bedrooms AS BEDROOMS
	, CASE 
		WHEN round(kl_prop.bathrooms, 1) = 1.1
			THEN 1.5
		WHEN round(kl_prop.bathrooms, 1) = 2.1
			THEN 2.5
		WHEN round(kl_prop.bathrooms, 1) = 3.1
			THEN 3.5
		ELSE round(kl_prop.bathrooms, 1)
		END AS BATHROOMS
	, kl_prop.basement AS BASEMENT
	, kl_prop.pool AS POOL
	, kl_prop.ACQUISITION_DATE AS ACQUISITION_DATE
	, kl_prop.SALE_DATE AS DISPOSITION_DATE
 	, kl_prop.DISPOSITION_STATUS AS DISPOSITION_STATUS  
	, kl_prop.INITIAL_REHAB_COMPLETION AS INITIAL_REHAB_COMPLETION_DATE
	, kl_prop.STABILIZATION_DATE AS STABILIZATION_DATE
	, kl_prop.IN_SERVICE_DATE AS IN_SERVICE_DATE
	, kl_prop.FINANCED_DATE AS FINANCED_DATE
	, kl_prop.securitization_date AS SECURITIZATION_DATE
	, kl_prop.LENDER AS LENDER
	, kl_prop.HOA AS HOA
	, kl_prop.fund AS FUND
	, kl_bal.PURCHASE_PRICE AS PURCHASE_PRICE
	, kl_bal.INVESTMENT_BASIS AS INVESTMENT_BASIS
	, kl_bal.DEBT_OUTSTANDING AS DEBT_OUTSTANDING
	, pro_value.VALUATIONDT AS LATEST_VALUATION_DATE
	, pro_value.VALUATIONTYPE AS LATEST_VALUATION_TYPE
	, pro_value.ASISVALUE AS LATEST_VALUATION
	, CASE 
		WHEN unit.EXCLUDE = - 1
			THEN 1
		ELSE 0
		END YARDI_EXCLUDED_IND
	, CONCAT (
		'https://www.yardipca.com/75881kairospc/pages/UnitSwitch.aspx?UnitId='
		, kl_prop.hUNIT
		) AS YARDI_URL
    , unit.SFIELD1 AS MAILBOX_INFORMATION
    , unit.SFIELD8 AS LOCKBOX_CODE
    , unit.SFIELD9 AS LOCKBOX_INTERIOR_CODE
        
	, kl_prop.SALESFORCE_HOME_ID AS SALESFORCE_HOME_ID
	, apiprop.RENTCAFEPROPERTYID AS RENT_CAFE_PROPERTY_ID
	, apiprop.RENTCAFEPROPERTYCODE AS RENT_CAFE_PROPERTY_CODE
	, units.RENTCHECK_PROPERTY_ID AS RENTCHECK_PROPERTY_ID
	, CONCAT (
		'https://app.getrentcheck.com/properties/'
		, units.RENTCHECK_PROPERTY_ID
		) AS RENTCHECK_URL
    
    , reprop1.ID AS RENTLY_PROPERTY_ID
	, rade.PROPERTY_ID AS RENTLY_ASSET_ID
	, reprop1.STATUS_TITLE AS RENTLY_STATUS
	, reprop1.URL AS RENTLY_URL
	, CONCAT (
		'https://app2.keyless.rocks/properties/'
		, rade.PROPERTY_ID
		) AS RENTLY_ASSET_URL
FROM RAW_YARDI.PROPERTY prop
LEFT JOIN RAW_YARDI.KL_PROPERTY kl_prop ON (prop.hmy = kl_prop.hproperty)
LEFT JOIN RAW_YARDI.SFHHOME sfhh ON (prop.hmy = sfhh.hproperty)
LEFT JOIN RAW_YARDI.UNIT unit ON (unit.hproperty = prop.hmy)
LEFT JOIN RAW_YARDI_ETL.API_RC_PROPERTY_DATA apiprop ON (prop.scode = apiprop.voyagerpropertycode)
LEFT JOIN RAW_RENTCHECK_ETL.UNITS units ON (prop.hmy = units.yardi_property_code)
LEFT JOIN (
	SELECT *
	FROM RAW_YARDI.KL_BALANCE_SHEET kbs1
	WHERE post_month = (
			SELECT max(post_month)
			FROM RAW_YARDI.KL_BALANCE_SHEET kbs2
			WHERE kbs2.hproperty = kbs1.hproperty
			)
	) kl_bal ON (prop.hmy = kl_bal.hproperty)
LEFT JOIN (
	SELECT *
	FROM RAW_RENTLY.PROPERTIES reprop
	WHERE reprop.RENT_UPDATED_AT || reprop.ID = (
			SELECT max(reprop2.RENT_UPDATED_AT || reprop2.ID)
			FROM RAW_RENTLY.PROPERTIES reprop2
			WHERE reprop2.UNIT_NUMBER = reprop.UNIT_NUMBER
			)
	) reprop1 ON (UPPER(prop.SCODE) = reprop1.UNIT_NUMBER)
LEFT JOIN RAW_RENTLY.ALL_DEVICES_EXPORT rade ON reprop1.HUB = rade.HUB_SERIAL_NUMBER
	AND rade.IS_CURRENT = TRUE
LEFT JOIN (
	SELECT *
	FROM RAW_YARDI.PROPBUT_VALUATIONS v1
	WHERE VALUATIONTYPE NOT IN (
			'House Canary Index'
			, 'Partners Purchase BPO'
			)
		AND v1.valuationdt || v1.scode = (
			SELECT max(v2.valuationdt || v2.scode)
			FROM RAW_YARDI.PROPBUT_VALUATIONS v2
			WHERE v2.hcode = v1.hcode
			)
	) pro_value ON (prop.hmy = pro_value.hcode)
WHERE prop.itype = 3
	AND left(prop.SCODE, 1) = 'h';

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_PROPERTY;