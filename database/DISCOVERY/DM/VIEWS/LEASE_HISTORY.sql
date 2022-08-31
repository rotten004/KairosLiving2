/*CHANGE*/
CREATE OR REPLACE VIEW DM."Lease History" AS 
SELECT LEASE_HISTORY_ID AS "Lease History ID" 
      ,PROPERTY_KEY AS "Property Key" 
      ,PROPERTY_ID AS "Property ID" 
      ,UNIT_ID AS "Unit ID" 
      ,RESIDENT_ID AS "Resident ID" 
      ,PROSPECT_ID AS "Prospect ID" 
      ,LEASE_STATUS AS "Lease Status" 
      ,RESIDENT_STATUS AS "Resident Status" 
      ,PROPERTY_PURCHASE_DATE AS "Property Purchase Date" 
      ,LEASE_START_DATE AS "Lease Start Date" 
      ,LEASE_END_DATE AS "Lease End Date" 
      ,LEASE_TERM AS "Lease Term" 
      ,DERIVED_LEASE_START_DATE AS "Derived Lease Start Date" 
      ,DERIVED_LEASE_END_DATE AS "Derived Lease End Date" 
      ,LEASE_DERIVED_TERM AS "Lease Derived Term" 
      ,LEASE_SIGN_DATE AS "Lease Sign Date" 
      ,LEASE_RENEWAL_DATE AS "Lease Renewal Date" 
      ,TENANT_LEASE_NUMBER AS "Tenant Lease Number" 
      ,PROPERTY_LEASE_NUMBER AS "Property Lease Number" 
      ,LEASE_RENT_CALCULATION_SCENARIO AS "Lease Rent Calculation Scenario" 
      ,LEASE_RENT AS "Lease Rent" 
      ,LEASE_PET_RENT AS "Lease Pet Rent" 
      ,LEASE_MONTH_TO_MONTH_RENT AS "Lease Month To Month Rent" 
      ,LEASE_SHORT_TERM_LEASE_FEE AS "Lease Short Term Lease Fee" 
      ,LEASE_ADDITIONAL_RENT AS "Lease Additional Rent" 
      ,PREVIOUS_LEASE_RENT AS "Previous Lease Rent" 
      ,LEASE_BASE_RENT_ABSOLUTE_INCREASE AS "Lease Base Rent Absolute Increase" 
      ,LEASE_BASE_RENT_PERCENTAGE_INCREASE AS "Lease Base Rent Percentage Increase" 
FROM DM.FACT_LEASE_HISTORY;

/*ROLLBACK*/
DROP VIEW IF EXISTS DM."Lease History";