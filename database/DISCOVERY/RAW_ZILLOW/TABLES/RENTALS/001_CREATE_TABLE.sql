/*CHANGE*/

CREATE OR REPLACE TABLE RAW_ZILLOW.RENTALS (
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
    ,ETL_INSERTED_BY VARCHAR DEFAULT CURRENT_USER()
	,ETL_INSERTED_DTM TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP()
	);

    /*ROLLBACK*/

