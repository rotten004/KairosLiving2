/*CHANGE*/
TRUNCATE ETL_MGMT.AZURE_BLOB_STORAGE_FILE_PATH;
INSERT INTO ETL_MGMT.AZURE_BLOB_STORAGE_FILE_PATH (
    ATTACHMENT_PATH,
    RetentionInDays,
    ACTIVE_IND
) 
VALUES 
    ('importdata/Accounting/Archive/', 365, '1'),
    ('importdata/Central Operations/Archive/', 365, '1'),
    ('importdata/Conservice SFTP/Archive/', 365, '1'),
    ('importdata/Task Easy/Archive/', 365, '1'),
    ('importdata/Zillow/Archive/', 365, '1'),
    ('findigs/Archive/',30,'1'),
    ('five9/import/', 60 , '1'),
    ('five9/export/', 60 , '1'),
    ('five9/Archive/',90,'1');

/*ROLLBACK*/
SELECT 1;
