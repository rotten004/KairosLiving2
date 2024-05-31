/*CHANGE*/

create or replace view RAW_ZILLOW.VW_LISTING_COMPARISON_ADDRESS(
	ADDRESS,
	CITY,
	STATE,
	ZIP,
	SYSTEM_CODE,
	COMPARISON
) as

-- Zillow to Yardi
SELECT 
    zl.street AS ADDRESS, 
    zl.city, 
    zl.state, 
    zl.zip, 
    zl.zpid AS SYSTEM_CODE, 
    'Zillow address that does NOT match any Yardi address' AS Comparison
FROM RAW_ZILLOW.VW_DAILY_LISTING_REPORT zl
    LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY yv
        ON UPPER(zl.street) = UPPER(yv.address)
            AND zl.city = yv.city
            AND zl.state = yv.state
            AND zl.zip = yv.zipcode
WHERE yv.hproperty IS NULL

UNION

-- Zillow to Rently
SELECT 
    zl.street AS ADDRESS, 
    zl.city, 
    zl.state, 
    zl.zip, 
    zl.zpid AS SYSTEM_CODE, 
    'Zillow address that does NOT match any Rently address' AS Comparison
FROM RAW_ZILLOW.VW_DAILY_LISTING_REPORT zl
    LEFT OUTER JOIN RAW_RENTLY.PROPERTIES rp
        ON UPPER(LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 1)))) = UPPER(zl.street)
            AND LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 2))) = zl.city
            AND LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 3))) = zl.state
            AND LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 4))) = zl.zip
WHERE rp.ID IS NULL

UNION

-- Yardi to Zillow
SELECT 
    p.address, 
    p.city, 
    p.state, 
    p.zipcode AS ZIP, 
    p.yardi_id AS SYSTEM_CODE, 
    'Yardi address that does NOT match any Zillow address' AS Comparison
FROM RAW_YARDI.KL_PROPERTY p
    LEFT OUTER JOIN RAW_YARDI.KL_CURRENT_STATUS cs
        ON cs.hproperty = p.hproperty
    LEFT OUTER JOIN RAW_ZILLOW.VW_DAILY_LISTING_REPORT zl
        ON UPPER(zl.street) = UPPER(p.address)
            AND zl.city = p.city
            AND zl.state = p.state
            AND zl.zip = p.zipcode
WHERE cs.UNIT_STATUS = 'Vacant Unrented Ready'
    AND zl.zpid IS NULL

UNION

-- Yardi to Rently
SELECT 
    p.address,
	p.city,
	p.state,
	p.zipcode AS ZIP,
	p.yardi_id AS SYSTEM_CODE,
	'Yardi address that does NOT match any Rently address' AS Comparison
FROM RAW_YARDI.KL_PROPERTY p
    LEFT OUTER JOIN RAW_YARDI.KL_CURRENT_STATUS cs 
        ON cs.hproperty = p.hproperty
    LEFT JOIN RAW_RENTLY.PROPERTIES rp 
        ON UPPER(LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 1)))) = UPPER(p.address)
            AND LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 2))) = p.city
            AND LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 3))) = p.state
            AND LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 4))) = p.zipcode
WHERE  cs.UNIT_STATUS = 'Vacant Unrented Ready'
    AND rp.ID IS NULL

UNION

-- Rently to Yardi    
SELECT 
    LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 1))) AS ADDRESS,
    LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 2))) AS CITY,
    LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 3))) AS STATE,
    LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 4))) AS ZIP,
    TO_VARCHAR(rp.ID) AS SYSTEM_CODE,
    'Rently address that does NOT match any Yardi address' AS Comparison
FROM RAW_RENTLY.PROPERTIES rp
    LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY p 
        ON UPPER(LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 1)))) = UPPER(p.address)
            AND LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 2))) = p.city
            AND LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 3))) = p.state
            AND LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 4))) = p.zipcode
WHERE rp.STATUS_TITLE NOT IN ('Inactive', 'Leased')   
    AND p.YARDI_ID IS NULL

UNION

-- Rently to Zillow    
SELECT 
    LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 1))) AS ADDRESS,
    LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 2))) AS CITY,
    LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 3))) AS STATE,
    LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 4))) AS ZIP,
    TO_VARCHAR(rp.ID) AS SYSTEM_CODE,
    'Rently address that does NOT match any Zillow address' AS Comparison
FROM RAW_RENTLY.PROPERTIES rp
    LEFT OUTER JOIN RAW_ZILLOW.VW_DAILY_LISTING_REPORT zl
        ON UPPER(LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 1)))) = UPPER(zl.street)
            AND LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 2))) = zl.city
            AND LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 3))) = zl.state
            AND LTRIM(RTRIM(SPLIT_PART(rp.STARDARD_ADDRESS, ',', 4))) = zl.zip
WHERE rp.STATUS_TITLE NOT IN ('Inactive', 'Leased')   
    AND zl.zpid IS NULL

;

/*ROLLBACK*/
DROP VIEW RAW_ZILLOW.VW_LISTING_COMPARISON_ADDRESS;