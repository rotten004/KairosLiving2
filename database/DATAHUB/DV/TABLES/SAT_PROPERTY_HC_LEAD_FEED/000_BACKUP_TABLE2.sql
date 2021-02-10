/*CHANGE*/
CREATE OR REPLACE TABLE dv.sat_property_hc_lead_feed_bkp CLONE dv.sat_property_hc_lead_feed;

/*ROLLBACK*/
DROP TABLE IF EXISTS dv.sat_property_hc_lead_feed_bkp;