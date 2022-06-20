/*CHANGE*/
CREATE OR REPLACE TABLE ETL_MGMT.BATCH_PIPELINE_CONFIGURATION (
  BATCH_CONFIGURATION_KEY VARCHAR NOT NULL --The name of the Batch, which is invoked by the scheduled pipeline
, RUN_ORDER INTEGER NOT NULL --This is the sequence of PIPELINE_KEY(s) which will be executed as part of this BatchConfigurationKey
, PIPELINE_KEY VARCHAR NULL --This will be used to retrieve metadata for this step in the batch
, IS_ENABLED BOOLEAN NULL DEFAULT TRUE --If this process entry should be used when iterating through the list, good for isolating problematic steps
, CONFIGURATION_COMMENT VARCHAR NULL --[Informational] A helpful comment, should be populated when a step is disabled to explain why
, CONSTRAINT PK_BATCH_PIPELINE_CONFIGURATION PRIMARY KEY (BATCH_CONFIGURATION_KEY, RUN_ORDER)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS ETL_MGMT.PIPELINE_CONFIGURATION;