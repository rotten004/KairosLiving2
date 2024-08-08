/*CHANGE*/

TRUNCATE ETL_MGMT.PIPELINE_SEND_RESIDENT_EMAIL_CONFIG;
INSERT INTO  ETL_MGMT.PIPELINE_SEND_RESIDENT_EMAIL_CONFIG(
	 CONFIG_KEY
	,CATEGORY
	,QUERY
	,SUBJECT
	,EMAIL_BODY
	,ATTACHMENT_PATH
    ,ATTACHMENT_NAME
    ,ACTIVE_IND
    ,ETL_INSERTED_DATE
    ,ETL_INSERTED_BY
	) VALUES 
    ('test'
    ,'TEST_PROCESS'
    ,'select ''Yash Vora'' AS NAME, ''yvora@kairosliving.com'' AS EMAIL, CONCAT(''TEST '', GETDATE()) AS MESSAGE;'
    ,'Test Process'
    ,'This is a test email with attachment.'
    ,'/exportdata/'
    ,'Test.pdf'
    ,'Y'
    ,getdate()
    ,current_role());

/*ROLLBACK*/
