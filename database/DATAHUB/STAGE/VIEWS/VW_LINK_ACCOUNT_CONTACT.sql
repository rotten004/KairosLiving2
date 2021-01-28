/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_LINK_ACCOUNT_CONTACT AS(

/***********************************************************************************************
VIEW:            VW_LINK_ACCOUNT_CONTACT

DESCRIPTION:     LINKS UP A ACCOUNT TO AN CONTACT


NOTES:

DATE             AUTHOR              DESCRIPTION
----------       --------------      --------------------------------------------------------
08/14/20     APTITIVE            UPDATED KEYS FOR PROPERTY 
***********************************************************************************************/

    SELECT
  --- ACCOUNT FEED ---
  DISTINCT
         SHA1(CONCAT(TRIM(NVL( 
          UPPER(CONCAT(NULLIF(rtrim(ltrim(L.NAME)),''), ' ', L.BILLINGSTREET, 
          ' ', L.BILLINGPOSTALCODE))::STRING, 'UNKNOWN'))
         ,TRIM(NVL(UPPER(L.NAME)::STRING,'UNKNOWN')))) AS ACCOUNT_CONTACT_KEY

         ,SHA1(CONCAT(TRIM(NVL(UPPER(CONCAT(L.NAME, ' ',L.BILLINGSTREET, ' ',L.BILLINGPOSTALCODE))::STRING, 'UNKNOWN')))) AS ACCOUNT_KEY

         , SHA1(CONCAT(TRIM(NVL(UPPER(CONCAT(L.NAME))::STRING, 'UNKNOWN')))) AS CONTACT_KEY
    FROM DISCOVERY_PROD.SALESFORCE.ACCOUNT L --- Raw ACCOUNT
    -- FILTER OUT LATEST RECORDS
    WHERE ACCOUNT_CONTACT_KEY NOT IN (SELECT AGENT_PROPERTY_KEY
                               FROM DV.LINK_AGENT_PROPERTY)
                               );

/*ROLLBACK*/
