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
	SALE_DATE,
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
	SALESFORCE_HOME_ID,
	RENT_CAFE_PROPERTY_ID,
	RENT_CAFE_PROPERTY_CODE,
	RENTCHECK_PROPERTY_ID,
	RENTLY_PROPERTY_ID
) as
select distinct Hash(prop.HMY)--||kl_prop.hUNIT)	
PROPERTY_KEY,
prop.HMY	PROPERTY_ID,
kl_prop.hUNIT	UNIT_ID,
prop.SCODE	YARDI_PROPERTY_CODE,
prop.SADDR1	ADDRESS,
prop.SCITY	CITY,
prop.SSTATE	STATE,
prop.SZIPCODE	ZIP_CODE,
kl_prop.county COUNTY,
kl_prop.region REGION,
kl_prop.market_msa MARKET_MSA,
kl_prop.SERVICE_AREA	SERVICE_AREA,
kl_prop.latitude LATITUDE,
kl_prop.longitude LONGITUDE,
kl_prop.legal_entity LEGAL_ENTITY,
kl_prop.direct_owner DIRECT_OWNER,
kl_prop.deal_name DEAL_NAME,
kl_prop.investment_type INVESTMENT_TYPE,
kl_prop.ACQUISITION_TYPE ACQUISITION_TYPE,
kl_prop.acquisition_source ACQUISITION_SOURCE,
kl_prop.acquisition_status,
kl_prop.tax_pin TAX_PIN,
kl_prop.property_type PROPERTY_TYPE,
kl_prop.community_subdivision COMMUNITY_SUBDIVISION,
kl_prop.lot LOT,
sfhh.dLotSize LOT_SIZE,
kl_prop.floorplan FLOORPLAN,
kl_prop.levels	LEVELS,
kl_prop.year_built YEAR_BUILT,
round(kl_prop.square_feet,0) SQUARE_FEET,
kl_prop.bedrooms BEDROOMS,
CASE
WHEN round(kl_prop.bathrooms,1) = 1.1 THEN 1.5
WHEN round(kl_prop.bathrooms,1) = 2.1 THEN 2.5
WHEN round(kl_prop.bathrooms,1) = 3.1 THEN 3.5
ELSE round(kl_prop.bathrooms,1) END BATHROOMS,
kl_prop.basement BASEMENT,
kl_prop.pool POOL,
kl_prop.ACQUISITION_DATE ACQUISITION_DATE,
kl_prop.SALE_DATE SALE_DATE,
kl_prop.INITIAL_REHAB_COMPLETION INITIAL_REHAB_COMPLETION_DATE,
kl_prop.STABILIZATION_DATE	STABILIZATION_DATE,
kl_prop.IN_SERVICE_DATE	IN_SERVICE_DATE,
--kl_prop.FIG_INCLUDE_DATE	FIG_INCLUDE_DATE,
kl_prop.FINANCED_DATE	FINANCED_DATE,
kl_prop.securitization_date SECURITIZATION_DATE,
kl_prop.LENDER	LENDER,
kl_prop.HOA	HOA,
kl_prop.fund FUND,
kl_bal.PURCHASE_PRICE PURCHASE_PRICE,
kl_bal.INVESTMENT_BASIS INVESTMENT_BASIS,
kl_bal.DEBT_OUTSTANDING DEBT_OUTSTANDING,
pro_value.VALUATIONDT  LATEST_VALUATION_DATE,
pro_value.VALUATIONTYPE LATEST_VALUATION_TYPE,
pro_value.ASISVALUE LATEST_VALUATION,
case when unit.EXCLUDE = -1 then 1 else 0 end YARDI_EXCLUDED_IND,
kl_prop.SALESFORCE_HOME_ID SALESFORCE_HOME_ID,
apiprop.RENTCAFEPROPERTYID RENT_CAFE_PROPERTY_ID,
apiprop.RENTCAFEPROPERTYCODE RENT_CAFE_PROPERTY_CODE,
units.RENTCHECK_PROPERTY_ID RENTCHECK_PROPERTY_ID,
reprop1.ID RENTLY_PROPERTY_ID
from RAW_YARDI.PROPERTY prop
left outer  join RAW_YARDI.KL_PROPERTY kl_prop
on (prop.hmy = kl_prop.hproperty)
left outer  join RAW_YARDI.SFHHOME sfhh
on (prop.hmy = sfhh.hproperty)
left outer join RAW_YARDI.UNIT unit
on (unit.hproperty = prop.hmy)
left outer join RAW_YARDI_ETL.API_RC_PROPERTY_DATA apiprop
on (prop.scode = apiprop.voyagerpropertycode)
left join RAW_RENTCHECK_ETL.UNITS units
on (prop.hmy = units.yardi_property_code)
left join (select *
from RAW_YARDI.KL_BALANCE_SHEET kbs1
where post_month = (select max(post_month) from RAW_YARDI.KL_BALANCE_SHEET kbs2
where kbs2.hproperty= kbs1.hproperty)) kl_bal
on (prop.hmy = kl_bal.hproperty)
left join (SELECT * FROM RAW_RENTLY.PROPERTIES reprop
						WHERE reprop.RENT_UPDATED_AT||reprop.ID  = (select max(reprop2.RENT_UPDATED_AT||reprop2.ID )
															FROM RAW_RENTLY.PROPERTIES reprop2
															where reprop2.UNIT_NUMBER = reprop.UNIT_NUMBER)) reprop1
on (UPPER(prop.SCODE) = reprop1.UNIT_NUMBER)
left join (select * from RAW_YARDI.PROPBUT_VALUATIONS v1
where VALUATIONTYPE not in ('House Canary Index','Partners Purchase BPO')
and v1.valuationdt||v1.scode = (select max(v2.valuationdt||v2.scode) from RAW_YARDI.PROPBUT_VALUATIONS v2
where v2.hcode = v1.hcode)) pro_value
on (prop.hmy  = pro_value.hcode)
where prop.itype =3
and left(prop.SCODE,1) = 'h';

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_PROPERTY;