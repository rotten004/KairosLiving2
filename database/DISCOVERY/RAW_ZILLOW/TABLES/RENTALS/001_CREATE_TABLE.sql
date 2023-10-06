/*CHANGE*/
CREATE OR REPLACE TABLE RAW_ZILLOW.RENTALS (
	zpid VARCHAR(20)
	,detailUrl VARCHAR(60)
	,unformattedPrice INT
	,addressStreet VARCHAR(20)
	,addressCity VARCHAR(20)
	,addressState VARCHAR(20)
	,addressZipcode VARCHAR(20)
	,beds INT
	,baths INT
	,area INT
	,latitude FLOAT
	,longitude FLOAT
	,type VARCHAR(20)
	,TEXT VARCHAR(20)
	,datePriceChanged BigINT
	,homeType VARCHAR(20)
	,homeStatus VARCHAR(20)
	,zestimate INT
	,rentZestimate INT
	,priceReduction VARCHAR(20)
	,LOADEDDATE DATE
	);
/*ROLLBACK*/

DROP TABLE IF EXISTS RAW_ZILLOW.RENTALS;