/*CHANGE*/
--TRUNCATE TABLE UTILITY.MERGE_CONTROL;

delete from utility.merge_control where source_table = 'RAW_RENTLY.VW_ALL_DEVICES_EXPORT';

/*ROLLBACK*/
SELECT 1;