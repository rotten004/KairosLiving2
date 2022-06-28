/*CHANGE*/
DELETE FROM utility.merge_control WHERE source_table LIKE '%RENTLY%';

/*ROLLBACK*/
SELECT 1;