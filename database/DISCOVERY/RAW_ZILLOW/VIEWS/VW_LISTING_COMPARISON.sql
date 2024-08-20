/*CHANGE*/

CREATE OR REPLACE VIEW RAW_ZILLOW.VW_LISTING_COMPARISON(
	ADDRESS,
	SYSTEM_CODE,
	BEDROOMS,
	BATHROOMS,
	SQUARE_FEET,
	PRICE,
	SOURCE,
	ADDRESS_MISMATCH,
	BED_MISMATCH,
	BATH_MISMATCH,
	SQFT_MISMATCH,
	PRICE_MISMATCH,
	MISMATCHED_SYSTEM_CODES
) AS

WITH comparison AS (
    -- Zillow listings
    SELECT
        concat(zl.street,' , ',zl.city,' ',zl.state,' ',zl.zip) AS ADDRESS, 
        p.YARDI_ID AS SYSTEM_CODE,
        REPLACE(LTRIM(RTRIM(SPLIT_PART(NAME, ',', 1))),' bed','') AS BEDROOMS,
        REPLACE(LTRIM(RTRIM(SPLIT_PART(NAME, ',', 2))),' bath','') AS BATHROOMS,
        REPLACE(LTRIM(RTRIM(SPLIT_PART(NAME, ',', 3))),' sqft','') AS SQUARE_FEET,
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
        concat(LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 1))),' , ',LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 2))),' ',LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 3))),' ',LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 4)))) AS ADDRESS,
        TO_VARCHAR(p.YARDI_ID) AS SYSTEM_CODE,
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
        concat(rp.address,' , ',rp.city,' ',rp.state,' ',rp.zipcode) AS ADDRESS,
        rp.yardi_id AS SYSTEM_CODE,
        rp.BEDROOMS,
        rp.BATHROOMS,
        rp.SQUARE_FEET,
        rt.Base_Rent AS PRICE,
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
                    hMarket,
                    MAX(damount) as damount
                FROM RAW_YARDI.SFHUnitDet 
                WHERE hacct = 392
                GROUP BY hMarket) AmentityFee 
                ON AmentityFee.hMarket = SFHHome.hMarket
        ) rt ON rp.HPROPERTY = rt.Property_ID
    WHERE cs.UNIT_STATUS IN ('Vacant Unrented Ready')
        
    UNION

    -- Rent Cafe listings
    SELECT 
        concat(rp.address,' , ',rp.city,' ',rp.state,' ',rp.zipcode) as ADDRESS,
        p.VOYAGERPROPERTYCODE AS SYSTEM_CODE,
        p.BEDS AS BEDROOMS,
        p.BATHS AS BATHROOMS,
        p.SQFT AS SQUARE_FEET,
        p.MINIMUMRENT AS PRICE,
        'Rent_Cafe' AS SOURCE
    FROM RAW_YARDI.VW_APARTMENT_AVAILABILITY as p 
        LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY rp
            ON p.VOYAGERPROPERTYCODE = rp.yardi_id
)
SELECT *,
    -- Address Mismatch
    CASE WHEN COUNT(DISTINCT ADDRESS) OVER (PARTITION BY SYSTEM_CODE) > 1 THEN 1 ELSE 0 END AS ADDRESS_MISMATCH,

    -- Bed Mismatch
    CASE WHEN COUNT(DISTINCT BEDROOMS) OVER (PARTITION BY SYSTEM_CODE) > 1 THEN 1 ELSE 0 END AS BED_MISMATCH,

    -- Bath Mismatch
    CASE WHEN COUNT(DISTINCT BATHROOMS) OVER (PARTITION BY SYSTEM_CODE) > 1 THEN 1 ELSE 0 END AS BATH_MISMATCH,

    -- Sqft Mismatch
    CASE WHEN COUNT(DISTINCT SQUARE_FEET) OVER (PARTITION BY SYSTEM_CODE) > 1 THEN 1 ELSE 0 END AS SQFT_MISMATCH,

    -- Price Mismatch
    CASE WHEN COUNT(DISTINCT PRICE) OVER (PARTITION BY SYSTEM_CODE) > 1 THEN 1 ELSE 0 END AS PRICE_MISMATCH,

    -- Mismatched System Codes
    CASE WHEN COUNT(SOURCE) OVER (PARTITION BY SYSTEM_CODE) < 4 THEN 1 ELSE 0 END AS MISMATCHED_SYSTEM_CODES

FROM comparison;


/*ROLLBACK*/
DROP VIEW RAW_ZILLOW.VW_LISTING_COMPARISON;