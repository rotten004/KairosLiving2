/*CHANGE*/
create table ZILLOW.RENTALS
(zpid	varchar(20)
,detailUrl	varchar(60)
,unformattedPrice	int
,addressStreet	varchar(20)
,addressCity	varchar(20)
,addressState	varchar(20)
,addressZipcode	varchar(20)
,beds	int
,baths	int
,area	int
,latitude	float
,longitude	float
,type	varchar(20)
,text	varchar(20)
,datePriceChanged	Big int
,homeType	varchar(20)
,homeStatus	varchar(20)
,zestimate	int
,rentZestimate	int
,priceReduction	varchar(20));
/*ROLLBACK*/

DROP TABLE IF EXISTS ZILLOW.RENTALS;