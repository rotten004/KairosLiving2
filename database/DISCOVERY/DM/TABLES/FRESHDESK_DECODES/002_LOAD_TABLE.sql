/*CHANGE*/
INSERT OVERWRITE INTO DM.FRESHDESK_DECODES(FD_TYPE, FD_CODE, FD_VALUE) 
SELECT Column1 AS FD_TYPE 
     , Column2 AS FD_CODE 
     , Column3 AS FD_VALUE
FROM VALUES 
 ('Status',2,'Open')
,('Status',3,'Pending')
,('Status',4,'Resolved')
,('Status',5,'Closed')
,('Priority',1,'Low')
,('Priority',2,'Medium')
,('Priority',3,'High')
,('Priority',4,'Urgent')
;

/*ROLLBACK*/
SELECT 1;