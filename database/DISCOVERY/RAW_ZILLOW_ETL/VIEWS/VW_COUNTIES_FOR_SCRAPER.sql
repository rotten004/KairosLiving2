/*CHANGE*/

CREATE OR REPLACE VIEW RAW_ZILLOW_ETL.VW_COUNTIES_FOR_SCRAPER
AS
-- counties where we have properties
SELECT DISTINCT CONCAT(cs.COUNTY,' ', cs.STATE) AS COUNTY 
FROM RAW_ZILLOW_ETL.COUNTIES_FOR_SCRAPER cs
    INNER JOIN RAW_YARDI.KL_PROPERTY p
        ON cs.zipcode = p.zipcode

UNION

-- counties we are interested in, but no properties
SELECT DISTINCT CONCAT(cs.COUNTY,' ', cs.STATE) AS COUNTY 
FROM RAW_ZILLOW_ETL.COUNTIES_FOR_SCRAPER cs
WHERE CONCAT(cs.COUNTY,' ', cs.STATE) IN ('Bradley County TN', 'Hamilton County TN')
;

/*ROLLBACK*/