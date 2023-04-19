/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_wf_tran_step_current;

CREATE OR REPLACE TABLE raw_yardi_etl.WF_TRAN_STEP_CURRENT (
hMy NUMBER(18,0) NULL,
hStep NUMBER(18,0) NULL,
hTranHeader NUMBER(18,0) NULL,  
iStatus SMALLINT NULL,
iType SMALLINT NULL,
hRecord NUMBER(18,0) NULL,
sName VARCHAR NULL,
dtStart DATETIME NULL,
dtApprove DATETIME NULL,
dtCancel DATETIME NULL,
dtDeny DATETIME NULL,
sReason VARCHAR NULL,
sNotes VARCHAR NULL,
bCurrent INT NULL,
iDays INT NULL,
sTablename VARCHAR NULL,
sUrl VARCHAR NULL,
sUrlCaption VARCHAR NULL,
hStep_Appr NUMBER(18,0) NULL,
hStep_Deny NUMBER(18,0) NULL,
sInstructions VARCHAR NULL,
hUserStart NUMBER(9,0) NULL,
hUserApprove NUMBER(18,0) NULL,
hUserDeny NUMBER(18,0) NULL,
hUserCancel NUMBER(18,0) NULL,
hTaskType NUMBER(18,0) NULL,
sPriority VARCHAR NULL,
sActivity VARCHAR NULL,
bApproval SMALLINT NULL,
hStep_Complete NUMBER(18,0) NULL,
hStep_Cancel NUMBER(18,0) NULL,
dtComplete DATETIME NULL,
hUserComplete NUMBER(18,0) NULL,
hEmployee NUMBER(18,0) NULL,
dtCreated DATETIME NULL,
hUserCreated NUMBER(18,0) NULL,
dtDue DATETIME NULL,
iSequence SMALLINT NULL,
bCompletionStep SMALLINT NULL,
bRejectionStep SMALLINT NULL,
hPrefApprover NUMBER(18,0) NULL,
hWFTranStep NUMBER(18,0) NULL,
hPreviousTranStep NUMBER(18,0) NULL,
etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP


    ,CONSTRAINT pk_wf_tran_step_current PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_wf_tran_step_current;