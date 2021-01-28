/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_LINK_AGENT_PROPERTY AS(

/***********************************************************************************************
VIEW:            VW_LINK_PROPERTY_AGENT

DESCRIPTION:     LINKS UP A PROPERTY TO AN AGENT


NOTES:

DATE             AUTHOR              DESCRIPTION
----------       --------------      --------------------------------------------------------
07/28/20     APTITIVE            INITIAL VERSION
08/11/20     APTITIVE            UPDATED KEYS FOR PROPERTY
08/28/20     APTITIVE            UPDATE TO PULL FROM STAGE
***********************************************************************************************/

  SELECT
  DISTINCT
         SHA1(
           CONCAT(SHA1(TRIM(NVL(CONCAT(L.LISTING_OFFICE_NAME, ' ', L.listing_agent_name, ' ',L.LISTING_AGENT_PHONE, ' ',L.LISTING_AGENT_EMAIL)::STRING, 'UNKNOWN'))),
            SHA1(NVL(L.FORMATTED_ADDRESS::STRING,'UNKNOWN')) )
         ) AS AGENT_PROPERTY_KEY
         ,SHA1(TRIM(NVL(CONCAT(L.LISTING_OFFICE_NAME, ' ', L.listing_agent_name, ' ',L.LISTING_AGENT_PHONE, ' ',L.LISTING_AGENT_EMAIL)::STRING, 'UNKNOWN'))) AS AGENT_KEY
         ,SHA1(NVL(L.FORMATTED_ADDRESS::STRING,'UNKNOWN'))  AS PROPERTY_KEY
         , L.ETL_TASK_KEY AS ETL_TASK_KEY
		 , CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::TIMESTAMP_NTZ AS ETL_INSERTED_DATE
		 , CURRENT_USER  AS ETL_INSERTED_BY
    FROM STAGE.LINK_AGENT_PROPERTY L --- Raw Lead
    -- FILTER OUT LATEST RECORDS
    WHERE AGENT_PROPERTY_KEY NOT IN (SELECT AGENT_PROPERTY_KEY
                               FROM DV.LINK_AGENT_PROPERTY)
  

);

/*ROLLBACK*/
