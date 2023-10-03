/*CHANGE*/

CREATE VIEW RAW_ZILLOW_ETL.VW_RENTALS (zpid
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
,LoadedDate)
AS 
SELECT *,to_char(current_date(),'DD/MM/YYYY') FROM RAW_ZILLOW_ETL.RENTALS;

/*ROLLBACK*/
