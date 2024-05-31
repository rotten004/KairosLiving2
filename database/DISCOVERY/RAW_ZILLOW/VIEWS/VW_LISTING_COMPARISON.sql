/*CHANGE*/

create or replace view RAW_ZILLOW.VW_LISTING_COMPARISON(
	ADDRESS,
	CITY,
	STATE,
	ZIP,
	SYSTEM_CODE,
	BEDROOMS,
	BATHROOMS,
	SQUARE_FEET,
	PRICE,
	SOURCE
) as

-- Zillow listings
SELECT
    zl.street AS ADDRESS, 
    zl.city, 
    zl.state, 
    zl.zip, 
    p.YARDI_ID AS SYSTEM_CODE,
    REPLACE(LTRIM(RTRIM(SPLIT_PART(NAME, ',', 1))),' bed','') AS BEDROOMS,
    REPLACE(LTRIM(RTRIM(SPLIT_PART(NAME, ',', 2))),' bath','') AS BATHROOMS,
    replace(LTRIM(RTRIM(SPLIT_PART(NAME, ',', 3))),' sqft','') AS SQUARE_FEET,
    cast(replace(ltrim(
        concat(LTRIM(RTRIM(SPLIT_PART(NAME, ',', 4))),',',LTRIM(RTRIM(SPLIT_PART(NAME, ',', 5))))
    ,'$'),',','') as DECIMAL(10,0)) AS PRICE,
    'Zillow' AS SOURCE
FROM RAW_ZILLOW.VW_DAILY_LISTING_REPORT zl
    INNER JOIN RAW_YARDI.KL_PROPERTY p
        ON UPPER(zl.street) = UPPER(p.address)
            AND zl.city = p.city
            AND zl.state = p.state
            AND zl.zip = p.zipcode

UNION

-- Rently listings
SELECT 
    LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 1))) AS ADDRESS,
    LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 2))) AS CITY,
    LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 3))) AS STATE,
    LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 4))) AS ZIP,
    TO_VARCHAR(p.YARDI_ID) AS SYSTEM_CODE,
    --TO_VARCHAR(rp.ID) AS "SYSTEM CODE",
    rp.BEDROOMS,
    rp.BATHROOMS,
    rp.SQUARE_FEET,
    rp.PRICE,
    'Rently' AS SOURCE
FROM RAW_RENTLY.PROPERTIES rp
    INNER JOIN RAW_YARDI.KL_PROPERTY p
        ON TRIM(rp.UNIT_NUMBER) = TRIM(p.Rent_Cafe_Code_2)
WHERE STATUS_TITLE NOT IN ('Inactive', 'Leased')

UNION

-- Voyager listings
SELECT 
    rp.address,
	rp.city,
	rp.state,
	rp.zipcode AS ZIP,
	rp.yardi_id AS SYSTEM_CODE,
    rp.BEDROOMS,
    rp.BATHROOMS,
    rp.SQUARE_FEET,
    rt.Base_Rent + rt.Tech_Fee AS PRICE,
    'Voyager' AS SOURCE
FROM RAW_YARDI.KL_PROPERTY rp
    INNER JOIN RAW_YARDI.KL_CURRENT_STATUS cs
        ON cs.hproperty = rp.hproperty
    LEFT OUTER JOIN (
        SELECT SFHHome.hProperty AS Property_ID,  UNIT.SRENT AS Base_Rent, AmentityFee.damount AS Tech_Fee
    	FROM RAW_YARDI.SFHHome 
    	   INNER JOIN RAW_YARDI.UNIT  
            ON UNIT.hproperty = SFHHome.hproperty
    	LEFT OUTER JOIN
        	(SELECT
        		hMarket
        		,MAX(damount) as damount
        		FROM RAW_YARDI.SFHUnitDet 
        		WHERE hacct = 392
        		GROUP BY hMarket) AmentityFee 
            ON AmentityFee.hMarket = SFHHome.hMarket
    ) rt ON rp.HPROPERTY = rt.Property_ID
WHERE cs.UNIT_STATUS IN ('Vacant Unrented Ready')
        
UNION

-- Rent Cafe listings
SELECT 
    rp.address,
	rp.city,
	rp.state,
	rp.zipcode,
    p.VOYAGERPROPERTYCODE AS SYSTEM_CODE,
    p.BEDS AS BEDROOMS,
    p.BATHS AS BATHROOMS,
    p.SQFT AS SQUARE_FEET,
    p.MINIMUMRENT AS PRICE,
    'Rent_Cafe' AS SOURCE
FROM RAW_YARDI.VW_APARTMENT_AVAILABILITY as p 
    LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY rp
        ON p.VOYAGERPROPERTYCODE = rp.yardi_id
;

/*ROLLBACK*/
DROP VIEW RAW_ZILLOW.VW_LISTING_COMPARISON;