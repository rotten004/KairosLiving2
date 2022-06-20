/*CHANGE*/
CREATE OR REPLACE TABLE ETL_MGMT.PIPELINE_DEPENDENCY (
  PIPELINE_KEY VARCHAR NOT NULL --Uniquely defined key that will be used to refer to this process, must tie back to Metadata.Process.ProcessKey (A process)(Landing)
, DEPENDS_ON_PIPELINE_KEY VARCHAR NOT NULL --Uniquely defined key that will be used to refer to this process, must tie back to Metadata.Process.ProcessKey (B Process)(Staging), so a corresponding A process depends on this B process i.e. Landing CDC the change from working value to completed value depends on Staging completing successfully)
, DEPENDENCY_TYPE VARCHAR NULL --ChangeTracking, DateTimeCDC, IdentityCDC
, DEPENDENCY_COMMENT VARCHAR NULL --Can be populated to describe the nature of the dependency
, CONSTRAINT PK_PIPELINE_DEPENDENCY PRIMARY KEY (PIPELINE_KEY, DEPENDS_ON_PIPELINE_KEY)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS ETL_MGMT.PIPELINE_DEPENDENCY;