/*CHANGE*/
DELETE FROM utility.merge_control WHERE source_table LIKE '%FRESHDESK%';

/*ROLLBACK*/
SELECT 1;