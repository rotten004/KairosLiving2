/*CHANGE*/

-- drop table if EXISTS RAW_ZILLOW_ETL.RENTALS;

DROP TABLE IF EXISTS RAW_ZILLOW_ETL.RENTALS;
CREATE OR REPLACE TABLE IF NOT EXISTS RAW_ZILLOW_ETL.RENTALS (
	zpid VARCHAR(20)
	,detailUrl VARCHAR(1000)
	,unformattedPrice INT
	,addressStreet VARCHAR(200)
	,addressCity VARCHAR(200)
	,addressState VARCHAR(200)
	,addressZipcode VARCHAR(200)
	,beds INT
	,baths INT
	,area INT
	,latitude FLOAT
	,longitude FLOAT
	,type VARCHAR(200)
	,TEXT VARCHAR(200)
	,datePriceChanged BigINT
	,homeType VARCHAR(200)
	,homeStatus VARCHAR(200)
	,zestimate INT
	,rentZestimate INT
	,priceReduction VARCHAR(200)
	,COUNTY VARCHAR(100)
	,STATES VARCHAR(100)
	);
/*ROLLBACK*/
