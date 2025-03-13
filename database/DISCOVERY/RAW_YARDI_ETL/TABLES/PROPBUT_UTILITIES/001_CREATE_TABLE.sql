/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.propbut_utilities;

CREATE OR REPLACE TABLE raw_yardi_etl.propbut_utilities
(
HMY  numeric(18, 0),
hCode numeric(18, 0) ,
sCode varchar(12) ,
sName varchar(30) ,
ELECTRIC varchar(250) ,
PROVIDER varchar(250) ,
PHONE varchar(250) ,
GAS varchar(250) ,
GASPROVIDER varchar(250) ,
GASPROVIDERPHONE varchar(250) ,
WATER varchar(250) ,
WATERPROVIDER varchar(250) ,
WATERPROVIDERPHONE varchar(250) ,
IRRIGATIONSYSTEM varchar(250) ,
MAINTENANCEPROVIDER varchar(250) ,
MAINTENANCEPHONE varchar(250) ,
NOTES varchar(500) ,
SEWER varchar(250) ,
SEWERPROVIDER varchar(250) ,
SEWERPROVIDERPHONE varchar(250) ,
TRASH varchar(250) ,
TRASHPROVIDER varchar(250) ,
TRASHPROVIDERPHONE varchar(250) ,
STORMWATER varchar(250) ,
STORMPROVIDER varchar(250) ,
STORMPROVIDERPHONE varchar(250) ,
POOL varchar(250) ,
POOLSTATUS varchar(250) ,
POOLPROVIDER varchar(250) ,
POOLPROVIDERPHONE varchar(250) ,
POOLNOTES varchar(500) ,
Bundled varchar(250) ,
GASBundled varchar(250) ,
WATERBundled varchar(250) ,
WELL varchar(250) ,
IrrigationStatus varchar(250) ,
IrrigationWater varchar(250) ,
IrrigationProvider varchar(250) ,
IrrigationPhone varchar(200) ,
Irrigationbundled varchar(200) ,
SEWERBUNDLED varchar(200) ,
SEWERSEPTIC varchar(200) ,
TrashBundled varchar(200) ,
TrashPaid varchar(200) ,
StormBundled varchar(200) ,
etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_propbut_utilities PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.propbut_utilities;