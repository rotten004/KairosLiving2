/*CHANGE*/
CREATE OR REPLACE VIEW DM."Property Master Status History" AS 
SELECT MASTER_STATUS_HISTORY_KEY AS "Master Status History Key"
      ,PROPERTY_LIFE_CYCLE_KEY AS "Property Life Cycle Key"
      ,PROPERTY_KEY AS "Property Key"
      ,PROPERTY_ID AS "Property ID"
      ,UNIT_ID AS "Unit ID"
      ,PROPERTY_LIFE_CYCLE_NUMBER AS "Property Life Cycle Number"
      ,PREVIOUS_MASTER_STATUS AS "Previous Master Status"
      ,MASTER_STATUS AS "Master Status"
      ,NEXT_MASTER_STATUS AS "Next Master Status"
      ,MASTER_STATUS_START_DATE AS "Master Status Start Date"
      ,MASTER_STATUS_END_DATE AS "Master Status End Date"
      ,MASTER_STATUS_DURATION_DAYS AS "Master Status Duration Days"
      ,MASTER_STATUS_WORK_ORDER_ID AS "Master Status Work Order ID" 
FROM DM.FACT_PROPERTY_MASTER_STATUS_HISTORY;


/*ROLLBACK*/
DROP VIEW IF EXISTS DM."Property Master Status History";