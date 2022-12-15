
/*CHANGE*/
/*Used when changes are made to either the Yardi tables or the functions so that RL_POWERBI_READONLY doesn't experience any access outages*/

GRANT SELECT ON ALL TABLES IN SCHEMA RAW_YARDI TO ROLE RL_POWERBI_READONLY;
GRANT USAGE ON ALL FUNCTIONS IN SCHEMA UTILITY TO ROLE RL_POWERBI_READONLY;

/*ROLLBACK*/
SELECT 1;
