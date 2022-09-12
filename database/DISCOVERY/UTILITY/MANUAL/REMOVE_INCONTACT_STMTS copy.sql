/*CHANGE*/
DELETE FROM utility.merge_control WHERE source_table LIKE '%INCONTACT%';

/*ROLLBACK*/
SELECT 1;