/*CHANGE*/

create or replace view RAW_YARDI.VW_KL_RENT_ROLL_HISTORY(
	"Calculation Period",
	"Last Data Refresh",
	"Books Selected",
	"Yardi ID",
	"Address",
	"City",
	"State",
	"Zip Code",
	"Deal Name",
	"Occupancy Status",
	"Resident ID",
	"Resident Name",
	"Organic or Inherited",
	"Subsidy or Market",
	"Move In Date",
	"Upcoming Move Out Date",
	"Lease Start",
	"Lease End",
	"Lease Term (Months)",
	"Remaining Term (Months)",
	"Lease Renewal Date",
	"Responsibility Date",
	MTM,
	"Rent (Per Month)",
	"MTM Charges (Per Month)",
	"STL Charges (Per Month)",
	"Additional Recurring Charges (Per Month)",
	"Security Deposit",
	"Pet Deposit",
	"Last Months Rent",
	"Jetty Deposit",
	"Rhino Deposit",
	"Lease Lock Deposit",
	"Total Days Occupied",
	"Base Rent Only",
	"Amenity Fee"
) as  
-- LAST_DAY_PRIOR_MONTH
SELECT *
FROM TABLE(UTILITY.FN_KL_RENT_ROLL_FOR_DATE(LAST_DAY(DATEADD(MONTH, -1, LAST_DAY(CURRENT_DATE())))))
UNION
-- LAST_DAY_CURRENT_MONTH
SELECT *
FROM TABLE(UTILITY.FN_KL_RENT_ROLL_FOR_DATE(LAST_DAY(CURRENT_DATE())))
UNION
-- LAST_DAY_NEXT_MONTH
SELECT *
FROM TABLE(UTILITY.FN_KL_RENT_ROLL_FOR_DATE(LAST_DAY(DATEADD(DAY, 1, LAST_DAY(CURRENT_DATE())))))
;

/*ROLLBACK*/

DROP VIEW RAW_YARDI.VW_KL_RENT_ROLL_HISTORY;