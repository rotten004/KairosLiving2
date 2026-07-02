/*CHANGE*/

CREATE OR REPLACE TABLE RAW_HYPHEN_ETL.COSTCODES
(
    CostCodeID NUMBER(38,0),
    CostCodeCategoryID NUMBER(38,0),
    CostCodeGroupID NUMBER(38,0),
    SegmentID NUMBER(38,0),
    ClientID NUMBER(38,0),
    CostCode VARCHAR(255),
    Description VARCHAR(255),
    Abbreviation VARCHAR(255),
    GOCostCodeType VARCHAR(255),
    Active BOOLEAN,
    PrintVarianceReport BOOLEAN,
    AcceptableVarianceAmount NUMBER(19,4),
    GOAccrualBase VARCHAR(255),
    AccrualPercent FLOAT,
    GODirectOverheadCode VARCHAR(255),
    WorkInProcessAccountID NUMBER(38,0),
    CostOfSalesAccountID NUMBER(38,0),
    CostAfterClosingAccountID NUMBER(38,0),
    WarrantyAccountID NUMBER(38,0),
    EarnestMoneyAccountID NUMBER(38,0),
    PORequired BOOLEAN,
    GOEarnestMoneyType VARCHAR(255),
    GOLandConstructionCostCode VARCHAR(255),
    IncludeRisk BOOLEAN,
    HeadingLine1 CHAR(1),
    HeadingLine2 CHAR(1),
    JobAnalysisCodeID NUMBER(38,0),
    IncludeSalesCommission BOOLEAN,
    RequireTradeCode BOOLEAN,
    RequireVarianceCode BOOLEAN,
    TakeoffMaintenanceLevel VARCHAR(255),
    TakeoffUsageLevel VARCHAR(255),
    BuildProEnabled BOOLEAN,
    SageExportCode VARCHAR(255),
    CreatedBy NUMBER(38,0),
    Created TIMESTAMP_NTZ,
    ModifiedBy NUMBER(38,0),
    Modified TIMESTAMP_NTZ,
    ETL_INSERTED_BY VARCHAR NULL DEFAULT CURRENT_USER(), 
    ETL_INSERTED_DTM TIMESTAMP_NTZ NULL DEFAULT CURRENT_TIMESTAMP()
);

/*ROLLBACK*/

DROP TABLE IF EXISTS RAW_HYPHEN_ETL.COSTCODES;