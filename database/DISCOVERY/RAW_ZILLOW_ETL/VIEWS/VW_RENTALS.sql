/*CHANGE*/

CREATE OR REPLACE VIEW RAW_ZILLOW_ETL.VW_RENTALS 
AS 

SELECT 
    zpid
    ,detailUrl
    ,unformattedPrice
    ,addressStreet
    ,addressCity
    ,addressState
    ,addressZipcode
    ,beds
    ,baths
    ,area
    ,latitude
    ,longitude
    ,type
    ,TEXT
    ,datePriceChanged
    ,homeType
    ,homeStatus
    ,zestimate
    ,rentZestimate
    ,priceReduction
    ,COUNTY
    ,CURRENT_USER()                               AS ETL_INSERTED_BY
    ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)          AS ETL_INSERTED_DTM
FROM RAW_ZILLOW_ETL.RENTALS;

/*ROLLBACK*/