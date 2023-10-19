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
SELECT *,to_char(CURRENT_TIMESTAMP(2),'YYYYMMDD HH:MI:SS') FROM RAW_ZILLOW_ETL.RENTALS;

/*ROLLBACK*/
