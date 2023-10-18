/*CHANGE*/

CREATE OR REPLACE VIEW RAW_ZILLOW_ETL.VW_RENTALS (zpid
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
,STATES
,LoadedDate)
AS 
SELECT *,cast(to_char(current_date(),'YYYYMMDD') as DATE) FROM RAW_ZILLOW_ETL.RENTALS;

/*ROLLBACK*/
