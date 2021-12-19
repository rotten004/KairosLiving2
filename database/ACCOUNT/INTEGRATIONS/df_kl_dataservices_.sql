--DO NOT RUN THIS AS PART OF AN IMPLEMENTATION
--THIS CODE IS PRESERVED FOR REFERENCE ONLY

CREATE OR REPLACE STORAGE INTEGRATION df_kl_dataservices_[non]prod 
  TYPE = EXTERNAL_STAGE
  STORAGE_PROVIDER = AZURE
  AZURE_TENANT_ID = 'eca3d788-d344-4317-a6f3-83bd58ca7d74'
  ENABLED = TRUE 
  STORAGE_ALLOWED_LOCATIONS = ('azure://sakldataservices[non]prod.blob.core.windows.net/source/')
  COMMENT = 'Integration for [Development / Production] Blob Storage'
;

DESC INTEGRATION df_kl_dataservices_[non]prod;

--admin user on Azure account must execute AZURE_CONSENT_URL link to activate and grant IAM authority to integration on Azure

GRANT USAGE ON INTEGRATION df_kl_dataservices_nonprod TO ROLE SYSADMIN;
GRANT USAGE ON INTEGRATION df_kl_dataservices_prod TO ROLE SYSADMIN;
GRANT USAGE ON INTEGRATION df_kl_dataservices_nonprod TO ROLE ADMIN_ETL_MANAGEMENT_PROD;
GRANT USAGE ON INTEGRATION df_kl_dataservices_nonprod TO ROLE ADMIN_ETL_MANAGEMENT_DEV;
GRANT USAGE ON INTEGRATION df_kl_dataservices_prod TO ROLE ADMIN_ETL_MANAGEMENT_PROD;

--stage can now be created