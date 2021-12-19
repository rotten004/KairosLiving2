--DO NOT RUN THIS AS PART OF AN IMPLEMENTATION
--THIS CODE IS PRESERVED FOR REFERENCE ONLY

CREATE OR REPLACE STAGE stage.AZSTAGE 
STORAGE_INTEGRATION = df_kl_dataservices_[non]prod 
url = 'azure://sakldataservices[non]prod.blob.core.windows.net/source/'
;