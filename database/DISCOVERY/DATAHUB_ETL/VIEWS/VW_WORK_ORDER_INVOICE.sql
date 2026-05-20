/*CHANGE*/

create or replace view DATAHUB_ETL.VW_WORK_ORDER_INVOICE(
	WORK_ORDER_INVOICE_KEY,
	WORK_ORDER_INVOICE_ID,
	WORK_ORDER_KEY,
	WORK_ORDER_ID,
	PROPERTY_KEY,
	PROPERTY_ID,
	YARDI_PROPERTY_CODE,
	UNIT_ID,
	RESIDENT_KEY,
	RESIDENT_ID,
	VENDOR_KEY,
	VENDOR_ID,
	ACCOUNT_KEY,
	ACCOUNT_ID,
	TOTAL_AMOUNT,
	OPEN_INDICATOR,
	INVOICE_DATE,
	DUE_DATE,
	POST_MONTH,
	PAID_DATE,
    INVOICE_NUMBER,
	INVOICE_STATUS,
	INVOICE_SOURCE,
	INVOICE_NOTES,
	INVOICE_MEMO,
    WORKFLOW_STATUS,
    WORKFLOW_STEP_START_DTM,
    WORKFLOW_STEP_NAME,
	PAYABLE_ID
) as
SELECT DISTINCT
    HASH(INV.HMY || WO.HMY) as WORK_ORDER_INVOICE_KEY,
    INV.HMY as WORK_ORDER_INVOICE_ID,
    HASH(WO.HMY) as WORK_ORDER_KEY,
    WO.HMY as WORK_ORDER_ID ,
    HASH(INV.HPROP) AS PROPERTY_KEY,
    PROP.HPROPERTY as PROPERTY_ID,
    PROP.YARDI_ID as YARDI_PROPERTY_CODE,
    CASE
        WHEN WO.HUNIT > 0 THEN WO.HUNIT
        ELSE SSFH.HMYUNIT
    END AS UNIT_ID,
    HASH(WO.HOCCUPANT) as RESIDENT_KEY,
    WO.HOCCUPANT as RESIDENT_ID,
    HASH(INV.HPERSON) as VENDOR_KEY,
    INV.HPERSON as VENDOR_ID,
    HASH(INV.HOFFSETACCT) as ACCOUNT_KEY,
    INV.HOFFSETACCT as ACCOUNT_ID,
    INV.STOTALAMOUNT as TOTAL_AMOUNT,
    CASE
        WHEN INV.iStatus = 4 THEN 'Paid'
        ELSE 'Open'
    END as OPEN_INDICATOR,
    INV.SDATEOCCURRED as INVOICE_DATE,
    INV.SOTHERDATE1 as DUE_DATE,
    INV.UPOSTDATE as POST_MONTH,
    CASE
        WHEN INV.iStatus = 4 THEN INV.SDATEMODIFIED
        ELSE NULL
    END as PAID_DATE,
    INV.UREF AS INVOICE_NUMBER,
    CASE
        WHEN INV.iStatus = 4
             AND WF.WORKFLOW_STATUS IN ('Pending','Approved')
            THEN 'Paid'
        WHEN INV.iStatus = 2
             AND WF.WORKFLOW_STATUS = 'Rejected'
            THEN 'Rejected'
        WHEN INV.iStatus = 2
             AND WF.WORKFLOW_STATUS = 'Canceled'
            THEN 'Canceled'
        WHEN INV.iStatus = 2
             AND WF.WORKFLOW_STATUS IN ('Pending','Approved')
            THEN 'Pending'
        WHEN INV.iStatus = 0 THEN 'Ready for Data Entry'
        WHEN INV.iStatus = 1 THEN 'Keyed'
        WHEN INV.iStatus = 3 THEN 'Approved'
        ELSE 'Unknown'
    END AS INVOICE_STATUS,
    INV.SSOURCE as INVOICE_SOURCE,
    INV.SNOTES as INVOICE_NOTES,
    INV.SMEMO as INVOICE_MEMO,
    WF.WORKFLOW_STATUS,
    WF.WORKFLOW_STEP_START_DTM,
    WF.WORKFLOW_STEP_NAME,
    INV.HPAYABLE as PAYABLE_ID
FROM RAW_YARDI.GLINVREGTRANS INV
    LEFT OUTER JOIN RAW_YARDI.GLINVREGDETAIL INV_DTL
        ON INV.HMY = INV_DTL.HINVORREC
    LEFT OUTER JOIN RAW_YARDI.MM2WODET WO_DTL
        ON INV_DTL.HWODET = WO_DTL.HMY
    LEFT OUTER JOIN RAW_YARDI.MM2WO WO
        ON WO_DTL.HWO = WO.HMY
    LEFT OUTER JOIN RAW_YARDI.KL_PROPERTY PROP
        ON PROP.HPROPERTY = COALESCE(WO.HPROPERTY, INV.HPROP)
    LEFT OUTER JOIN RAW_YARDI.SFHHOME SSFH
        ON PROP.HPROPERTY = SSFH.HPROPERTY
    LEFT OUTER JOIN (
        SELECT *
        FROM (
            SELECT
                latest_wfh.hrecord AS WORK_ORDER_INVOICE_ID,
                CASE latest_wfh.istatus
                    WHEN 0 THEN 'Pending'
                    WHEN 1 THEN 'Approved'
                    WHEN 2 THEN 'Canceled'
                    WHEN 3 THEN 'Rejected'
                    WHEN 4 THEN 'On Hold'
                    ELSE 'Unknown'
                END AS WORKFLOW_STATUS,
                latest_wfh.dtstamp AS WORKFLOW_HEADER_DTSTAMP,
                wfs.DTSTART AS WORKFLOW_STEP_START_DTM,
                wfs.SNAME AS WORKFLOW_STEP_NAME,
                ROW_NUMBER() OVER (
                    PARTITION BY latest_wfh.hrecord
                    ORDER BY wfs.DTSTART DESC, wfs.HMY DESC
                ) AS step_rn
            FROM (
                SELECT *
                FROM RAW_YARDI.WF_TRAN_HEADER WHERE WF_TRAN_HEADER.ITYPE = 20003
                QUALIFY ROW_NUMBER() OVER (
                    PARTITION BY hrecord
                    ORDER BY dtstamp DESC
                ) = 1
            ) latest_wfh
            LEFT OUTER JOIN RAW_YARDI.WF_TRAN_STEP wfs
                ON wfs.htranheader = latest_wfh.hmy
        ) wf_final
        WHERE step_rn = 1
    ) WF
        ON INV.HMY = WF.WORK_ORDER_INVOICE_ID
WHERE (
    PROP.YARDI_ID LIKE 'h%'
    OR PROP.YARDI_ID LIKE 'u%'
)
;    

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_WORK_ORDER_INVOICE;