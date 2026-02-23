/*CHANGE*/
CREATE OR REPLACE TABLE RAW_YARDI_ETL.KL_MOVE_IN_BALANCE (
  hProspect numeric(18, 0),
  hTenant numeric(18, 0),
  Resident_ID char(8),
  App_Fees numeric(38, 2),
  Rent decimal(18, 2),
  Tech_Fee decimal(18, 2),
  Pet_Rent numeric(18, 2),
  Fence_Fee numeric(18, 2),
  Move_In_Fees decimal(19, 2),
  Holdover_Fee numeric(5, 2),
  Specials decimal(38, 2),
  Deposit numeric(18, 2),
  Pet_Deposit numeric(16, 2),
  Total_Charges numeric(38, 2),
  Amount_Paid numeric(38, 2),
  Balance numeric(38, 2),
  Last_Receipt_Date datetime,
  Proration_Rate numeric(24, 13),
  Property_Hold_Fee numeric(38, 10),
  Prorated_Rent numeric(38, 10),
  Prorated_Tech_Fee numeric(38, 10),
  Prorated_Pet_Rent numeric(38, 10),
  Prorated_Fence_Fee numeric(38, 10),
  ETL_INSERTED_BY VARCHAR DEFAULT CURRENT_USER(),
  ETL_INSERTED_DTM TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP()
);
/*ROLLBACK*/
DROP TABLE IF EXISTS RAW_YARDI_ETL.KL_MOVE_IN_BALANCE;