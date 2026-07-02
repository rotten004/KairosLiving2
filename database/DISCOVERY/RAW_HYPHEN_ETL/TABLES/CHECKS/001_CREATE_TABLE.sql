/*CHANGE*/

CREATE OR REPLACE TABLE RAW_HYPHEN_ETL.CHECKS
(
    CheckID NUMBER(38,0),
    ClientID NUMBER(38,0),
    CashProjectID NUMBER(38,0),
    CashAccountID NUMBER(38,0),
    BatchID NUMBER(38,0),
    CheckNumber VARCHAR(255),
    VendorID NUMBER(38,0),
    VendorName VARCHAR(255),
    EmployeeID NUMBER(38,0),
    CheckDate TIMESTAMP_NTZ,
    NetAmount NUMBER(19,4),
    CheckType NUMBER(38,0),
    AccountingDate TIMESTAMP_NTZ,
    TransactionSourceID NUMBER(38,0),
    BankStatementDate TIMESTAMP_NTZ,
    ClearCode BOOLEAN,
    ClearAmount NUMBER(19,4),
    ClearDate TIMESTAMP_NTZ,
    ClearReference VARCHAR(255),
    VoidDate TIMESTAMP_NTZ,
    VoidBatchID NUMBER(38,0),
    PostDateTime TIMESTAMP_NTZ,
    PositivePay BOOLEAN,
    CheckSource VARCHAR(255),
    ACHBatchNumber VARCHAR(255),
    WalletPaymentStatus VARCHAR(255),
    CreatedBy NUMBER(38,0),
    Created TIMESTAMP_NTZ,
    ModifiedBy NUMBER(38,0),
    Modified TIMESTAMP_NTZ,
    WalletReferenceNumber VARCHAR(255),
    ETL_INSERTED_BY VARCHAR DEFAULT CURRENT_USER(),
    ETL_INSERTED_DTM TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

/*ROLLBACK*/

DROP TABLE IF EXISTS RAW_HYPHEN_ETL.CHECKS;