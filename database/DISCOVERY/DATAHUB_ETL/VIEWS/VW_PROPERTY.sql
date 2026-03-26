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
	ECONOMIC_OCCUPANCY_STATUS,
	PROPERTY_STATUS,
	PROPERTY_STATUS_START_DATE,
	MASTER_STATUS,
	MASTER_STATUS_START_DATE,
	ON_HOLD,
	ON_HOLD_START_DATE,
	ON_HOLD_REASON,
    CONSTRUCTION_CERTIFICATION_WARNINGS,
    INSPECTION_REQUIREMENTS,
    OTHER_REQUIREMENTS,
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
	RENT_CHECK_PROPERTY_ID,
	RENTCHECK_URL,
	RENTLY_PROPERTY_ID,
	RENTLY_ASSET_ID,
	RENTLY_STATUS,
	RENTLY_URL,
	RENTLY_ASSET_URL,
	RENTLY_IMAGES
) as
SELECT DISTINCT 
    HASH (prop.HMY) AS PROPERTY_KEY,
    prop.HMY AS PROPERTY_ID,
    kl_prop.hUNIT AS UNIT_ID,
    prop.SCODE AS YARDI_PROPERTY_CODE,
    prop.SADDR1 AS ADDRESS,
    prop.SCITY AS CITY,
    prop.SSTATE AS STATE,
    prop.SZIPCODE AS ZIP_CODE,
    kl_prop.county AS COUNTY,
    kl_prop.region AS REGION,
    kl_prop.market_msa AS MARKET_MSA,
    kl_prop.SERVICE_AREA AS SERVICE_AREA,
    COALESCE(ap.LATITUDE, ul.LATITUDE, kl_prop.latitude) AS LATITUDE,
    COALESCE(ap.LONGITUDE, ul.LONGITUDE, kl_prop.longitude) AS LONGITUDE,    
    kl_prop.legal_entity AS LEGAL_ENTITY,
    kl_prop.direct_owner AS DIRECT_OWNER,
    kl_prop.deal_name AS DEAL_NAME,
    kl_prop.investment_type AS INVESTMENT_TYPE,
    kl_prop.ACQUISITION_TYPE AS ACQUISITION_TYPE,
    kl_prop.acquisition_source AS ACQUISITION_SOURCE,
    kl_prop.acquisition_status AS ACQUISITION_STATUS,
    kl_prop.tax_pin AS TAX_PIN,
    kl_prop.property_type AS PROPERTY_TYPE,
    LISTAGG(DISTINCT ktcs.ECONOMIC_OCCUPANCY_STATUS, ' | ') WITHIN GROUP (ORDER BY ktcs.ECONOMIC_OCCUPANCY_STATUS) 
        OVER (PARTITION BY prop.HMY) AS ECONOMIC_OCCUPANCY_STATUS,
    ktcs.PROPERTY_STATUS AS PROPERTY_STATUS,
    ktcs.PROPERTY_STATUS_START_DATE AS PROPERTY_STATUS_START_DATE,
    ktcs.master_status AS MASTER_STATUS,
    ktcs.master_status_start_date AS MASTER_STATUS_START_DATE,
    ktcs.on_hold AS ON_HOLD,
    ktcs.ON_HOLD_START_DATE AS ON_HOLD_START_DATE,
    ktcs.ON_HOLD_REASON AS ON_HOLD_REASON,
    ktcs.CONSTRUCTION_CERTIFICATION_WARNINGS,
    pro_auth.INSPECTION_REQUIREMENTS,
    pro_auth.OTHER_REQUIREMENTS,
    kl_prop.community_subdivision AS COMMUNITY_SUBDIVISION,
    kl_prop.lot AS LOT,
    sfhh.dLotSize AS LOT_SIZE,
    kl_prop.floorplan AS FLOORPLAN,
    kl_prop.levels AS LEVELS,
    kl_prop.year_built AS YEAR_BUILT,
    ROUND(kl_prop.square_feet, 0) AS SQUARE_FEET,
    kl_prop.bedrooms AS BEDROOMS,
    CASE 
        WHEN ROUND(kl_prop.bathrooms, 1) = 1.1 THEN 1.5
        WHEN ROUND(kl_prop.bathrooms, 1) = 2.1 THEN 2.5
        WHEN ROUND(kl_prop.bathrooms, 1) = 3.1 THEN 3.5
        ELSE ROUND(kl_prop.bathrooms, 1)
    END AS BATHROOMS,
    kl_prop.basement AS BASEMENT,
    kl_prop.pool AS POOL,
    kl_prop.ACQUISITION_DATE AS ACQUISITION_DATE,
    kl_prop.SALE_DATE AS DISPOSITION_DATE,
    kl_prop.DISPOSITION_STATUS AS DISPOSITION_STATUS,
    kl_prop.INITIAL_REHAB_COMPLETION AS INITIAL_REHAB_COMPLETION_DATE,
    kl_prop.STABILIZATION_DATE AS STABILIZATION_DATE,
    kl_prop.IN_SERVICE_DATE AS IN_SERVICE_DATE,
    kl_prop.FINANCED_DATE AS FINANCED_DATE,
    kl_prop.securitization_date AS SECURITIZATION_DATE,
    kl_prop.LENDER AS LENDER,
    kl_prop.HOA AS HOA,
    kl_prop.fund AS FUND,
    kl_bal.PURCHASE_PRICE AS PURCHASE_PRICE,
    kl_bal.INVESTMENT_BASIS AS INVESTMENT_BASIS,
    kl_bal.DEBT_OUTSTANDING AS DEBT_OUTSTANDING,
    pro_value.VALUATIONDT AS LATEST_VALUATION_DATE,
    pro_value.VALUATIONTYPE AS LATEST_VALUATION_TYPE,
    pro_value.ASISVALUE AS LATEST_VALUATION,
    CASE 
        WHEN unit.EXCLUDE = -1 THEN 1
        ELSE 0
    END AS YARDI_EXCLUDED_IND,
    CONCAT('https://www.yardipca.com/75881kairospc/pages/UnitSwitch.aspx?UnitId=', kl_prop.hUNIT) AS YARDI_URL,
    unit.SFIELD1 AS MAILBOX_INFORMATION,
    unit.SFIELD8 AS LOCKBOX_CODE,
    unit.SFIELD9 AS LOCKBOX_INTERIOR_CODE,
    kl_prop.SALESFORCE_HOME_ID AS SALESFORCE_HOME_ID,
    apiprop.RENTCAFEPROPERTYID AS RENT_CAFE_PROPERTY_ID,
    apiprop.RENTCAFEPROPERTYCODE AS RENT_CAFE_PROPERTY_CODE,
    units.RENTCHECK_PROPERTY_ID AS RENT_CHECK_PROPERTY_ID,
    CONCAT('https://app.getrentcheck.com/properties/', units.RENTCHECK_PROPERTY_ID) AS RENTCHECK_URL, 
    COALESCE(TO_VARCHAR(reprop.ID), TO_VARCHAR(ul.RENTLY_PROPERTY_ID)) AS RENTLY_PROPERTY_ID,    
    --TO_VARCHAR(rade.PROPERTY_ID) AS RENTLY_ASSET_ID,
    TO_VARCHAR(ap.PROPERTY_ID) AS RENTLY_ASSET_ID,
    reprop.STATUS_TITLE AS RENTLY_STATUS,
    IFF(reprop.STATUS_TITLE = 'Inactive', null, reprop.URL) AS RENTLY_URL,
    --CONCAT('https://app2.keyless.rocks/properties/', rade.PROPERTY_ID) AS RENTLY_ASSET_URL,
    CONCAT('https://app2.keyless.rocks/properties/', ap.PROPERTY_ID) AS RENTLY_ASSET_URL,
    ul.IMAGE_JSON AS RENTLY_IMAGES
FROM RAW_YARDI.PROPERTY prop
LEFT JOIN RAW_YARDI.KL_PROPERTY kl_prop 
    ON prop.hmy = kl_prop.hproperty
LEFT JOIN RAW_YARDI.SFHHOME sfhh 
    ON prop.hmy = sfhh.hproperty
LEFT JOIN RAW_YARDI.UNIT unit 
    ON unit.hproperty = prop.hmy
LEFT JOIN RAW_YARDI_ETL.API_RC_PROPERTY_DATA apiprop 
    ON prop.scode = apiprop.voyagerpropertycode
LEFT JOIN RAW_RENTCHECK_ETL.UNITS units 
    ON prop.hmy = units.yardi_property_code
LEFT JOIN (
    SELECT DISTINCT
        cs.HPROPERTY,
        CASE 
            WHEN klt.ISTATUS IN (1) AND LEFT(cs.UNIT_STATUS, 3) <> 'Occ' AND klt.RESPONSIBILITY_DATE >= GETDATE() THEN 'Resident Responsible'
            WHEN klt.ISTATUS IN (0,3,4) THEN 'Occupied'
            WHEN klt.ISTATUS IN (2) THEN 'Lease in Place'
            WHEN klt.PROSPECT_STATUS = 'Approved' AND klt.MARKET_SUBSIDY = 'Subsidy' THEN 'Lease in Place'
            ELSE 'Vacant' 
        END AS ECONOMIC_OCCUPANCY_STATUS,
        cs.unit_status AS PROPERTY_STATUS,
        cs.unit_status_start_date AS PROPERTY_STATUS_START_DATE,
        cs.master_status AS MASTER_STATUS,
        cs.master_status_start_date AS MASTER_STATUS_START_DATE,
        cs.on_hold AS ON_HOLD,
        cs.hold_start_date AS ON_HOLD_START_DATE,
        cs.hold_reason AS ON_HOLD_REASON,
        CASE 
            WHEN MASTER_STATUS IS NULL THEN 'Home has not been acquired!'
            WHEN IFNULL(MASTER_STATUS,'') = 'Sold' THEN 'Home has been disposed!'
            WHEN IFNULL(MASTER_STATUS,'') IN ('In Repair','Stabilized In Repair') AND CONSTRUCTION_CERT_DATE IS NOT NULL THEN 'Home already certified!'              
            WHEN ON_HOLD = 'Yes' THEN CONCAT('Home on hold! ',HOLD_REASON)              
            WHEN IFNULL(MASTER_STATUS,'') NOT IN ('In Repair','Stabilized In Repair') THEN 'Home not in repair!'
            ELSE NULL 
        END AS CONSTRUCTION_CERTIFICATION_WARNINGS
    FROM RAW_YARDI.KL_CURRENT_STATUS cs
        LEFT JOIN RAW_YARDI.KL_TENANT klt 
            ON cs.HPROPERTY = klt.HPROPERTY
            AND (
                klt.ISTATUS IN (0, 2, 3, 4) 
                    OR (klt.ISTATUS IN (1) AND klt.RESPONSIBILITY_DATE >= GETDATE())
            )
) ktcs ON prop.hmy = ktcs.HPROPERTY
LEFT JOIN (
    SELECT *
    FROM RAW_YARDI.KL_BALANCE_SHEET kbs1
    WHERE post_month = (
        SELECT MAX(post_month)
        FROM RAW_YARDI.KL_BALANCE_SHEET kbs2
        WHERE kbs2.hproperty = kbs1.hproperty
    )
) kl_bal ON prop.hmy = kl_bal.hproperty
LEFT JOIN (
    SELECT 
        UNIT_NUMBER,
        ID,
        ACTIVE,
        STATUS_TITLE,
        URL,
        ETL_INSERTED_DATE
    FROM RAW_RENTLY.PROPERTIES 
    WHERE UPPER(LEFT(UNIT_NUMBER, 1)) = 'H'
        AND STATUS_TITLE <> 'Inactive'
    QUALIFY ROW_NUMBER() OVER (PARTITION BY UNIT_NUMBER ORDER BY ETL_INSERTED_DATE DESC) = 1
) reprop ON UPPER(prop.SCODE) = UPPER(reprop.UNIT_NUMBER)
-- LEFT JOIN (
--     SELECT *
--     FROM RAW_RENTLY.ALL_DEVICES_EXPORT
--     WHERE IS_CURRENT = TRUE
--         AND UPPER(PROPERTY_NAME) NOT LIKE '%BAD HUB%'
-- ) rade ON UPPER(prop.SCODE) = UPPER(rade.API_CODE)
LEFT JOIN RAW_RENTLY.VW_URL_LISTINGS ul ON prop.SCODE = ul.YARDI_PROPERTY_CODE
LEFT JOIN (
    SELECT DISTINCT
        PROPERTY_ID,
        API_CODE,
        LATITUDE,
        LONGITUDE
    FROM RAW_RENTLY_ETL.API_PROPERTIES
    WHERE UPPER(HOME_NAME) NOT LIKE '%BAD HUB%'
) ap ON prop.SCODE = ap.API_CODE
LEFT JOIN (
    SELECT *
    FROM RAW_YARDI.PROPBUT_VALUATIONS v1
    WHERE VALUATIONTYPE NOT IN ('House Canary Index', 'Partners Purchase BPO') AND v1.valuationdt || v1.scode = (
        SELECT MAX(v2.valuationdt || v2.scode)
        FROM RAW_YARDI.PROPBUT_VALUATIONS v2
        WHERE v2.hcode = v1.hcode
    )
) pro_value ON (prop.hmy = pro_value.hcode)
LEFT JOIN (
    SELECT 
         HCODE AS HPROPERTY 
        ,NULLIF(LISTAGG((CASE WHEN REQUIREMENT IN ('Inspection at Turn') THEN CONCAT(REQUIREMENT,' - ',REQUIREMENT_DETAILS) END),';'),'') AS INSPECTION_REQUIREMENTS
        ,NULLIF(LISTAGG((CASE WHEN REQUIREMENT NOT IN ('Inspection at Turn') THEN CONCAT(REQUIREMENT,' - ',REQUIREMENT_DETAILS) END),';'),'') AS OTHER_REQUIREMENTS
    FROM RAW_YARDI.PROPBUT_AUTHORITY
    GROUP BY HCODE
) pro_auth ON prop.HMY = pro_auth.HPROPERTY
WHERE prop.itype = 3 
    AND LEFT(prop.SCODE, 1) = 'h'
    AND DISPOSITION_DATE IS NULL
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_PROPERTY;