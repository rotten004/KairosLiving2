/*
 * DO NOT EXECUTE AS PART OF AN INSTALLATION
 * use to create Call statements to ETL_MGMT.ADD_NEW_SOURCE_OBJECT_TO_PIPELINE_FRAMEWORK for the list of Yardi selected objects, the resulting script can be copied in to an anon block and run
*/
SELECT 'CALL ETL_MGMT.ADD_NEW_SOURCE_OBJECT_TO_PIPELINE_FRAMEWORK(''' || SYSTEM_KEY || ''', ''' || DATABASE_NAME || ''', ''' || SCHEMA_NAME || ''', ''' || OBJECT_NAME || ''', TRUE, FALSE);' AS SCRIPT
FROM ETL_MGMT.SOURCE_OBJECT_SELECTION
WHERE SELECTED = TRUE
ORDER BY SCHEMA_NAME, OBJECT_NAME;