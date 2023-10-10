/*CHANGE*/ 
TRUNCATE ETL_MGMT.PIPELINE_CHANGE_ADDRESS_NOTIFICATION;

INSERT INTO  ETL_MGMT.PIPELINE_CHANGE_ADDRESS_NOTIFICATION (
   NOTIFICATION_NAME,
   EMAIL_SUBJECT,
   QUERY,
   TO_EMAIL,
   CC_EMAIL,
   EMAIL_BODY
 )
SELECT Column1 as NOTIFICATION_NAME, Column2 as EMAIL_SUBJECT, Column3 as QUERY, Column4 AS TO_EMAIL, Column5 AS CC_Email, Column6 AS EMAIL_BODY
FROM VALUES (
	'Kairos_Technology_No_Match.csv'
	,'TEST Notification - Address Changes on Homes Not Matching Yardi'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NULL'
	,'deisenstein@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>Kairos Technology Team,<br><br>There are validated Salesforce addresses where the homes ID is not in Yardi. Please see list attached.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'Kairos_Technology_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'deisenstein@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>Kairos Technology Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'Kairos_Accounting_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'dl-Accounting@kairosliving.com'
	,'kairos-notifications@kairosliving.com'
	,'<HTML><br>THIS IS A TEST Kairos Accounting Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file. Please reach out to any impacted partners / lenders so they are aware.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'HomePro_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'pcole@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>HomePro Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'LeaseTrack_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'pyates@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>LeaseTrack Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'ResidentShield_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'pyates@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>Resident Shield Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'Jetty_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'rlove@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>Jetty Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'Rhino_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'rlove@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>Rhino Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'HouseLens_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'rlove@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>HouseLens Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'Kairos_Leasing_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'leasing@kairosliving.com'
	,'deisenstein@kairosliving.com;rlove@kairosliving.com;alista@kairosliving.com'
	,'<HTML><br>THIS IS A TEST Leasing Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file. Please work with RentCafe support to graveyard and recreated the impacted properties.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'AssociationOnline_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'jcoopmans@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>Association Online Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'TaskEasy_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'tyates@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>Task Easy Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'Conservice_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'wrodriguez@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>Conservice Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'ClickNotices_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'scooper@kairosliving.com'
	,'deisenstein@kairosliving.com;bhobbs@kairosliving.com'
	,'<HTML><br>Click Notices Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'Hunter_Warfield_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'scooper@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>Hunter Warfield Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'Flex_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'scooper@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>Flex Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	,
	(
	'Kairos_PropMgr_Updates.csv'
	,'TEST Notification - Address Changes'
	,'SELECT * FROM DV_STAGE.VW_CHANGED_ADDRESSES WHERE YARDI_ID IS NOT NULL'
	,'propertymgr@kairosliving.com'
	,'deisenstein@kairosliving.com;bhobbs@kairosliving.com'
	,'<HTML><br>THIS IS A TEST Property Management Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file. For majorly impacted residents, please be sure to reach out and notify them of the change in their address.<br><br>Thank you,<br>Kairos Living</HTML>'
	)
	;

/*ROLLBACK*/
SELECT 1;