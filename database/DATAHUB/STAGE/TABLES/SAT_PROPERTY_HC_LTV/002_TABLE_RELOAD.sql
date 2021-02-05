/*CHANGE*/
INSERT INTO DATAHUB_PROD.STAGE.SAT_PROPERTY_HC_LTV
SELECT NVL(C.FORMATTED_ADDRESS_ID, L.ADDRESS_FULL)  AS FORMATTED_ADDRESS_ID
        ,NVL(C.FORMATTED_ADDRESS, 'UNKNOWN')        AS FORMATTED_ADDRESS 
        ,NVL(C.ORIGINAL_ADDRESS_ID, 'UNKNOWN')      AS ORIGINAL_ADDRESS_ID 
        ,l.as_of_month
        ,l.fsd
        ,l.in_default
        ,l.last_default_date
        ,l.ltv_lwr
        ,l.ltv_mean
        ,l.ltv_upr
        ,l.property_value_lwr
        ,l.property_value_mean
        ,l.property_value_upr
        ,l.total_equity_lwr
        ,l.total_equity_mean
        ,l.total_equity_upr
        ,l.total_lien
        ,l.total_monthly_payments
        ,l.total_notice_ids
        ,L.CURRENT_LIENS_INFO 
        ,L.ETL_INSERTED_DATE
        ,L.ETL_INSERTED_BY 
        ,L.IS_CURRENT
        ,L.ETL_TASK_KEY 
FROM DISCOVERY_PROD.HOUSECANARY.LTV_DETAILS    AS L
LEFT JOIN DISCOVERY_PROD.GOOGLE.CLEAN_ADDRESS  AS C ON C.FORMATTED_ADDRESS_ID = L.ADDRESS_FULL AND C.IS_PROCESSED = TRUE 
;

/*ROLLBACK*/
