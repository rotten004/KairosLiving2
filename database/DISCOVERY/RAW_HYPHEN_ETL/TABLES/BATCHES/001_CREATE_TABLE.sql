/*CHANGE*/

CREATE OR REPLACE TABLE RAW_HYPHEN_ETL.BATCHES
(
    BatchID NUMBER(38,0),
    BatchNumber VARCHAR(255),
    UserID NUMBER(38,0),
    ClientID NUMBER(38,0),
    Name VARCHAR(255),
    Description VARCHAR(255),
    TransactionSourceID NUMBER(38,0),
    CreationDateTime TIMESTAMP_NTZ,
    AccountingDate TIMESTAMP_NTZ,
    DueDate TIMESTAMP_NTZ,
    PostDateTime TIMESTAMP_NTZ,
    SelectedForUpdate VARCHAR(255),
    PostCode VARCHAR(255),
    BatchDeleted BOOLEAN,
    TransactionCount NUMBER(38,0),
    ErrorCount NUMBER(38,0),
    Amount1 NUMBER(19,4),
    Account1ID NUMBER(38,0),
    Account2ID NUMBER(38,0),
    Amount2 NUMBER(19,4),
    Amount3 NUMBER(19,4),
    Account3ID NUMBER(38,0),
    Amount4 NUMBER(19,4),
    Account4ID NUMBER(38,0),
    Amount5 NUMBER(19,4),
    Account5ID NUMBER(38,0),
    MiscData VARCHAR(255),
    SegmentID NUMBER(38,0),
    CompanyID NUMBER(38,0),
    InProcess BOOLEAN,
    CheckPrintAuthTimeStamp TIMESTAMP_NTZ,
    CheckPrintAuthUserID NUMBER(38,0),
    CheckPrintAuthIPAddress VARCHAR(255),
    GOCheckPrintAuthType VARCHAR(255),
    ARProjectID NUMBER(38,0),
    PaymentApprovalSet BOOLEAN,
    ConfirmDateTime TIMESTAMP_NTZ,
    ConfirmUserID NUMBER(38,0),
    MaintainedBy NUMBER(38,0),
    MaintainedOn TIMESTAMP_NTZ,
    WalletFundingAccountID NUMBER(38,0),
    ETL_INSERTED_BY VARCHAR DEFAULT CURRENT_USER(),
    ETL_INSERTED_DTM TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

/*ROLLBACK*/

DROP TABLE IF EXISTS RAW_HYPHEN_ETL.BATCHES;