/*CHANGE*/

create or replace view DATAHUB_ETL.VW_LEASE(
	LEASE_KEY,
	LEASE_ID,
	PROPERTY_KEY,
	PROPERTY_ID,
	YARDI_PROPERTY_CODE,
	UNIT_ID,
	RESIDENT_KEY,
	RESIDENT_ID,
	RESIDENT_CODE,
	LEASE_CLASSIFICATION,
	LEASE_STATUS,
	LEASE_NUMBER,
	RESIDENT_STATUS,
	LEASE_START_DATE,
	LEASE_END_DATE,
	LEASE_TERM_MONTHS,
	LEASE_SIGN_DATE,
	LEASE_RENEWAL_DATE,
	MOVE_IN_DATE,
	MOVE_OUT_DATE,
	RENT,
	PET_RENT,
	MONTH_TO_MONTH_RENT,
	SHORT_TERM_LEASE_RENT,
	ADDITIONAL_RENT,
	BASE_RENT,
	AMENITY_FEE
) as
SELECT 
    LEASE_KEY,
    LEASE_ID,
    PROPERTY_KEY,
    PROPERTY_ID,
    YARDI_PROPERTY_CODE,
    UNIT_ID,
    RESIDENT_KEY,
    RESIDENT_ID,
    RESIDENT_CODE,
    CASE 
        WHEN RESIDENT_STATUS = 'Future' THEN 'New Lease'
        WHEN LEASE_STATUS = 'New Tenant Scheduled' THEN 'New Lease'
        WHEN LEASE_STATUS = 'Scheduled' THEN 'Renewed Lease'
        WHEN LEASE_STATUS = 'Approved' THEN 'Lease Proposal'
        WHEN LEASE_STATUS = 'Denied' THEN 'Lease Proposal'
        WHEN LEASE_STATUS = 'Proposed' THEN 'Lease Proposal'
        WHEN LEASE_STATUS = 'Month to Month' THEN 'Month to Month Lease'
        WHEN LEASE_STATUS IN ('Current', 'Past', 'Final') AND LEASE_NUMBER = 1  -- Need to check logic with mike
        THEN 'New Lease' 
        WHEN LEASE_STATUS IN ('Current', 'Past', 'Final') AND LEASE_NUMBER > 1  -- Need to check logic with mike
        THEN 'Renewed Lease' 
        ELSE 'Unknown' 
    END AS LEASE_CLASSIFICATION,
    CASE 
        WHEN RESIDENT_STATUS IN ('Current','Notice','Eviction') AND LEASE_STATUS = 'Month to Month' AND LEASE_START_DATE <= current_date() AND LEASE_END_DATE >= current_date() THEN 'Current'
         WHEN RESIDENT_STATUS = 'Past' AND LEASE_STATUS IN ('Current','Month to Month') AND LEASE_END_DATE >= MOVE_OUT_DATE THEN 'Final'
         WHEN LEASE_STATUS IN ('Current','Month to Month') AND LEASE_END_DATE < DATEADD(DAY,-1,current_date())  THEN 'Past' /*Need to add one day for the delay in Yardi renewal lease script*/
         ELSE LEASE_STATUS 
    END AS LEASE_STATUS,
    LEASE_NUMBER,
    RESIDENT_STATUS,
    LEASE_START_DATE,
    LEASE_END_DATE,
    LEASE_TERM_MONTHS,
    CASE WHEN LEASE_NUMBER = 1 THEN LEASE_SIGN_DATE ELSE NULL END LEASE_SIGN_DATE,
    LEASE_RENEWAL_DATE,
    MOVE_IN_DATE,
    MOVE_OUT_DATE,
    RENT,
    PET_RENT,
    MONTH_TO_MONTH_RENT,
    SHORT_TERM_LEASE_RENT,
    ADDITIONAL_RENT,
    BASE_RENT,
    AMENITY_FEE
FROM (
    SELECT
        HASH(hist.HLEASEHISTORY) AS LEASE_KEY,
        hist.HLEASEHISTORY AS LEASE_ID,
        HASH(tent.HPROPERTY) AS PROPERTY_KEY,
        tent.HPROPERTY AS PROPERTY_ID,
        prop.SCODE AS YARDI_PROPERTY_CODE,
        tent.HUNIT AS UNIT_ID,
        HASH(tent.HMYPERSON) AS RESIDENT_KEY,
        tent.HMYPERSON AS RESIDENT_ID,
        tent.SCODE AS RESIDENT_CODE,
        NVL(stat.STATUS,'Unkown') AS RESIDENT_STATUS, 
        hist.LEASE_STATUS AS LEASE_STATUS,
        DENSE_RANK() OVER (PARTITION BY hist.htenant ORDER BY hist.DTLEASEFROM ASC) AS LEASE_NUMBER,
        hist.DTLEASEFROM AS LEASE_START_DATE,
        hist.DTLEASETO AS LEASE_END_DATE,
        ROUND((DATEDIFF(DAY, hist.DTLEASEFROM::DATE, hist.DTLEASETO::DATE) / 30.4), 0) AS LEASE_TERM_MONTHS,
        tent.DTSIGNDATE AS LEASE_SIGN_DATE,
        hist.RENEWAL_DATE AS LEASE_RENEWAL_DATE,
        CASE WHEN tent.SFIELDS9 = 'Inherited' AND tent.DTMOVEIN < sfhh.DTPURCHASE THEN sfhh.DTPURCHASE 
        	ELSE tent.DTMOVEIN END AS MOVE_IN_DATE,
        tent.DTMOVEOUT AS MOVE_OUT_DATE,
        hist.RENT AS RENT,
        hist.PET_RENT AS PET_RENT,
        hist.MTM_RENT AS MONTH_TO_MONTH_RENT,
        hist.STL_RENT AS SHORT_TERM_LEASE_RENT,
        hist.ADDITIONAL_RENT AS ADDITIONAL_RENT,
        hist.BASE_RENT AS BASE_RENT,
        hist.AMENITY_FEE AS AMENITY_FEE
    FROM RAW_YARDI.KL_LEASE_HISTORY_TEMP hist
        INNER JOIN RAW_YARDI.TENANT tent
            ON hist.htenant = tent.hmyperson
        LEFT OUTER JOIN RAW_YARDI.SFHHOME sfhh
            ON sfhh.hproperty = tent.hproperty
        LEFT OUTER JOIN  RAW_YARDI.TENSTATUS stat
            ON stat.istatus = tent.istatus
        LEFT OUTER JOIN RAW_YARDI.PROPERTY prop
            ON tent.HPROPERTY = prop.HMY
    WHERE hist.IINACTIVEPROPOSAL = 0
)
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_LEASE;