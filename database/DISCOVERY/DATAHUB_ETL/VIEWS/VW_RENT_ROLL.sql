/*CHANGE*/

CREATE OR REPLACE VIEW DATAHUB_ETL.VW_RENT_ROLL AS
SELECT 
    "Calculation Period" AS CALCULATION_PERIOD,
     hash("Yardi ID") AS PROPERTY_KEY,
    "Yardi ID" AS PROPERTY_ID,
     concat("Address","City","State","Zip Code") AS PROPERTY_ADDRESS,
    hash("Resident ID") AS RESIDENT_KEY,
    "Resident ID" AS RESIDENT_ID,
    "Resident Name" AS RESIDENT_NAME,
    "Organic or Inherited" AS ORGANIC_INHERITED,
    "Subsidy or Market" AS MARKET_SUBSIDY,
    "Move In Date" AS MOVE_IN_DATE,
    "Upcoming Move Out Date" AS MOVE_OUT_DATE,
    "Lease Start" AS LEASE_START_DATE,
    "Lease End" AS LEASE_END_DATE,
    "Lease Term (Months)" AS LEASE_TERM_MONTHS,
    "Remaining Term (Months)" AS LEASE_REMAINING_TERM_MONTHS,
    "Lease Renewal Date" AS LEASE_RENEWAL_DATE,
    "Responsibility Date" AS ECONOMIC_RESPONSIBILTY_DATE,
    "MTM" AS MONTH_TO_MONTH,
    "Rent (Per Month)" AS RENT_CHARGE,
    "MTM Charges (Per Month)" AS MONTH_TO_MONTH_CHARGE,
    "STL Charges (Per Month)" AS SHORT_TERM_LEASE_CHARGE,
    "Additional Recurring Charges (Per Month)" AS ADDITIONAL_RRECURRING_CHARGE,
    "Base Rent Only" AS BASE_RENT_CHARGE,
    "Amenity Fee" AS AMENITY_CHARGE,
    "Security Deposit" AS SECURITY_DEPOSIT,
    "Pet Deposit" AS PET_DEPOSIT,
    "Jetty Deposit" AS JETTY_DEPOSIT,
    "Rhino Deposit" AS RHINO_DEPOSIT,
    "Lease Lock Deposit" AS LEASE_LOCK_DEPOSIT,
    "Total Days Occupied" AS TOTAL_OCCUPIED_DAYS
     FROM TABLE(UTILITY.FN_KL_RENT_ROLL_FOR_DATE((GETDATE())::date));


/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_RENT_ROLL;