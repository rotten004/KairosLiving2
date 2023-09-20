/*CHANGE*/ 

INSERT INTO  ETL_MGMT.PIPELINE_CHANGE_ADDRESS_NOTIFICATION_BKP (
	THIRD_PARTY
	,INTERVAL
	,EXECUTE_DAY
	,EXECUTE_TIME
	--,EXECUTE_PERIOD
	,EMAIL_SUBJECT
	--,TXT_QUERY_FILE_NAME
	,TO_EMAIL
	,CC_EMAIL
	,EMAIL_BODY
	--,ATTACHMENTS_PATH
	--,subject
	)
VALUES (
	'Kairos Living'
	,'Daily'
	,'Daily'
	,'09:00'
	--,'Everyday at 9AM Central Time'
	,'Notification For Address Change'
	--,'AddressChange.csv'
	,'yvora@kairosliving.com;botten@kairosliving.com;deisenstein@kairosliving.com'
	,'yvora@kairosliving.com;botten@kairosliving.com;deisenstein@kairosliving.com'
	,'<HTML><br>Kairos Partner,Please note that there has been a change in the property address for one or more of our Homes. 
	Details of the changes are in the attached file.<br><br>Thank you,<br>Kairos Living</HTML>'
	--,'/exportdata/AddressChange/'
	--,'Notification For Address Change'
	)
	;

/*ROLLBACK*/
SELECT 1;