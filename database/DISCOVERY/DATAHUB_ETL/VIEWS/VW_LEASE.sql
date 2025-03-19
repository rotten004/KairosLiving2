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
	MOVE_OUT_DATE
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
    		ELSE 'Unknown' END AS LEASE_CLASSIFICATION,
    LEASE_STATUS,
    LEASE_NUMBER,
    RESIDENT_STATUS,
    LEASE_START_DATE,
    LEASE_END_DATE,
    LEASE_TERM_MONTHS,
    LEASE_SIGN_DATE,
    LEASE_RENEWAL_DATE,
    MOVE_IN_DATE,
    MOVE_OUT_DATE
FROM (
    SELECT
        HASH(hist.HLEASEHISTORY)  LEASE_KEY,
        hist.HLEASEHISTORY LEASE_ID,
        HASH(tent.HPROPERTY)  PROPERTY_KEY,
        tent.HPROPERTY PROPERTY_ID,
        prop.SCODE YARDI_PROPERTY_CODE,
        tent.HUNIT UNIT_ID,
        HASH(tent.HMYPERSON) RESIDENT_KEY,
        tent.HMYPERSON RESIDENT_ID,
        tent.SCODE RESIDENT_CODE,
        NVL(stat.STATUS,'Unkown') AS RESIDENT_STATUS, 
        CASE WHEN hist.LEASE_STATUS = 'Current' AND tent.ISTATUS = 1 THEN 'Final' ELSE COALESCE(hist.LEASE_STATUS, 'New Tenant Scheduled') END AS LEASE_STATUS,
        DENSE_RANK() OVER (PARTITION BY hist.htenant ORDER BY hist.DTLEASEFROM ASC) LEASE_NUMBER,
        hist.DTLEASEFROM LEASE_START_DATE,
        hist.DTLEASETO LEASE_END_DATE,
        ROUND((DATEDIFF(DAY, hist.DTLEASEFROM::DATE, hist.DTLEASETO::DATE) / 30.4), 0) AS LEASE_TERM_MONTHS,
        hist.LEASE_SIGN_DATE LEASE_SIGN_DATE,
        hist.RENEWAL_DATE LEASE_RENEWAL_DATE,
        CASE WHEN tent.SFIELDS9 = 'Inherited' AND tent.DTMOVEIN < sfhh.DTPURCHASE THEN sfhh.DTPURCHASE 
        	ELSE tent.DTMOVEIN END AS MOVE_IN_DATE,
        tent.DTMOVEOUT MOVE_OUT_DATE
    FROM RAW_YARDI.KL_LEASE_HISTORY hist
        INNER JOIN RAW_YARDI.TENANT tent
            ON (hist.htenant = tent.hmyperson)
        LEFT OUTER JOIN RAW_YARDI.SFHHOME sfhh
            ON (sfhh.hproperty = tent.hproperty)
        LEFT OUTER JOIN  RAW_YARDI.TENSTATUS stat
            ON (stat.istatus = tent.istatus)
        LEFT OUTER JOIN RAW_YARDI.PROPERTY prop
            ON tent.HPROPERTY = prop.HMY
    WHERE hist.IINACTIVEPROPOSAL = 0
)
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_LEASE;