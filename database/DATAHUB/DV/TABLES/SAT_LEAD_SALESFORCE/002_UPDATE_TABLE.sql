/*CHANGE*/
CREATE TABLE IF NOT EXISTS dv.sat_lead_salesforce_bkp CLONE dv.sat_lead_salesforce;

ALTER TABLE dv.sat_lead_salesforce RENAME COLUMN property_key TO lead_key;
ALTER TABLE dv.sat_lead_salesforce ADD CONSTRAINT pk_sat_lead_salesforce PRIMARY KEY (lead_key, effective_to_date);
ALTER TABLE dv.sat_lead_salesforce ADD CONSTRAINT ak1_sat_lead_salesforce UNIQUE (id, effective_to_date);

/*ROLLBACK*/
ALTER TABLE dv.sat_lead_salesforce RENAME COLUMN lead_key TO property_key;
ALTER TABLE dv.sat_lead_salesforce DROP CONSTRAINT pk_sat_lead_salesforce;
ALTER TABLE dv.sat_lead_salesforce DROP CONSTRAINT ak1_sat_lead_salesforce;