/*CHANGE*/

CREATE OR REPLACE PROCEDURE UTILITY.PROC_START_AUDIT_TASK(PIPELINERUNID STRING, FULLLOADIND STRING, SOURCE_DATABASE_NAME STRING, DESTINATION_DATABASE_NAME STRING, PARENTTASKKEY STRING, TASKNAME STRING, TASKGROUP STRING, CDCTYPE STRING, PRIMARY_SOURCE_SCHEMA_NAME STRING, PRIMARY_SOURCE_TABLE_NAME STRING, DESTINATION_SCHEMA_NAME STRING, DESTINATION_TABLE_NAME STRING, DESTINATION_VIEW_NAME STRING, SOURCETYPE STRING, SQLCONTAINER STRING, SQLDIRECTORY STRING, SQLINSERTFILENAME STRING, PRIMARY_SOURCE_JOIN_KEYS STRING, BLOBCONTAINER STRING)
RETURNS STRING
LANGUAGE JAVASCRIPT
EXECUTE AS CALLER
AS
$$
  
  // Extract necessary fields from the JSON
  var pipelineRunID = PIPELINERUNID;
  var parentTaskKey = PARENTTASKKEY;
  var sourceDB = SOURCE_DATABASE_NAME;
  var destDB = DESTINATION_DATABASE_NAME;
  var taskName = TASKNAME;
  var taskGroup = TASKGROUP;
  var cdcType = CDCTYPE;
  var primarySourceSchema = PRIMARY_SOURCE_SCHEMA_NAME;
  var primarySourceTable = PRIMARY_SOURCE_TABLE_NAME;
  var destinationSchema = DESTINATION_SCHEMA_NAME;
  var destinationTable = DESTINATION_TABLE_NAME;
  var destinationView = DESTINATION_VIEW_NAME || '';
  var sourceType = SOURCETYPE;
  var SQLContainer = SQLCONTAINER;
  var SQLDirectory = SQLDIRECTORY;
  var SQLInsertFileName = SQLINSERTFILENAME;
  var BlobContainer = BLOBCONTAINER;

  // Create initial count SQL statement based on the SourceType
  var targetInitialRowCount;
  if (sourceType === 'Master' || !destDB || destDB === 'Not Applicable' || !destinationSchema || destinationSchema === 'Not Applicable' || !destinationTable || destinationTable === 'Not Applicable') {
    targetInitialRowCount = 0;
  } else {
    var countSQL = `SELECT COUNT(0) as TARGET_INITIAL_ROW_COUNT FROM ${destDB}.${destinationSchema}.${destinationTable}`;
    var countStatement = snowflake.createStatement({sqlText: countSQL});
    var countResultSet = countStatement.execute();
    if (countResultSet.next()) {
      targetInitialRowCount = countResultSet.getColumnValue(1);
    } else {
      targetInitialRowCount = 0;
    }
  }

  // Construct the ETL SQL statement without CTE
  var etl_sql_statement = `
    INSERT INTO AUDIT.ETL_TASK (
      TASK_KEY, PARENT_TASK_KEY, TASK_NAME, TASK_GROUP, EXECUTION_START_DATE, 
      CDC_TYPE, CDC_MIN_DATE, CDC_MAX_DATE, SYS_CHANGE_VERSION_START, 
      PRIMARY_SOURCE_DATABASE_NAME, PRIMARY_SOURCE_SCHEMA_NAME, PRIMARY_SOURCE_TABLE_NAME, 
      TARGET_INITIAL_ROW_COUNT, SOURCE_TYPE, DESTINATION_DATABASE_NAME, 
      DESTINATION_SCHEMA_NAME, DESTINATION_TABLE_NAME, DESTINATION_OBJECT_VIEW_NAME, 
      PIPELINE_RUN_ID
    )
    SELECT 
      AUDIT.SEQ_ETL_TASK.nextval,
      '${parentTaskKey}',
      '${taskName}',
      '${taskGroup}',
      CURRENT_TIMESTAMP(),
      '${cdcType}',
      COALESCE(NEW_CDC_MIN_DATE, '1900-01-01'),
      CURRENT_TIMESTAMP(),
      COALESCE(NEW_SYS_CHANGE_VERSION_START, -1),
      '${sourceDB}',
      '${primarySourceSchema}',
      '${primarySourceTable}',
      ${targetInitialRowCount}, -- Use pre-calculated target initial row count
      '${sourceType}',
      '${destDB}',
      '${destinationSchema}',
      '${destinationTable}',
      '${destinationView}',
      '${pipelineRunID}'
    FROM (
      SELECT 
        NEW_CDC_MIN_DATE,
        NEW_SYS_CHANGE_VERSION_START
      FROM (
        SELECT 1 as i
      ) init 
      LEFT JOIN (
        SELECT 
          tsk.SYS_CHANGE_VERSION_END AS NEW_SYS_CHANGE_VERSION_START,
          tsk.CDC_MAX_DATE AS NEW_CDC_MIN_DATE
        FROM AUDIT.ETL_TASK tsk
        INNER JOIN (
          SELECT 
            PRIMARY_SOURCE_DATABASE_NAME, 
            PRIMARY_SOURCE_SCHEMA_NAME, 
            PRIMARY_SOURCE_TABLE_NAME, 
            MAX(EXECUTION_STOP_DATE) AS EXECUTION_STOP_DATE
          FROM AUDIT.ETL_TASK 
          WHERE 
            PRIMARY_SOURCE_DATABASE_NAME = '${sourceDB}' 
            AND PRIMARY_SOURCE_SCHEMA_NAME = '${primarySourceSchema}' 
            AND PRIMARY_SOURCE_TABLE_NAME = '${primarySourceTable}' 
            AND SUCCESSFUL_PROCESSING_IND = TRUE 
          GROUP BY 
            PRIMARY_SOURCE_DATABASE_NAME, 
            PRIMARY_SOURCE_SCHEMA_NAME, 
            PRIMARY_SOURCE_TABLE_NAME
        ) dt 
        ON tsk.PRIMARY_SOURCE_DATABASE_NAME = dt.PRIMARY_SOURCE_DATABASE_NAME 
        AND tsk.PRIMARY_SOURCE_SCHEMA_NAME = dt.PRIMARY_SOURCE_SCHEMA_NAME 
        AND tsk.PRIMARY_SOURCE_TABLE_NAME = dt.PRIMARY_SOURCE_TABLE_NAME 
        AND dt.EXECUTION_STOP_DATE = tsk.EXECUTION_STOP_DATE
      ) audt 
      ON 1=1
    );
  `;

  // Log the SQL statement for debugging
  try {
    var logSQLStatement = snowflake.createStatement({sqlText: etl_sql_statement});
    logSQLStatement.execute();

    // Get TaskKey, SYS_CHANGE_VERSION_START, CDC_MIN_DATE
    var maxVersionSQL = `
      SELECT TASK_KEY, SYS_CHANGE_VERSION_START, CDC_MIN_DATE 
      FROM AUDIT.ETL_TASK 
      WHERE TASK_KEY = (
        SELECT MAX(TASK_KEY) 
        FROM AUDIT.ETL_TASK 
        WHERE PRIMARY_SOURCE_DATABASE_NAME = '${sourceDB}' 
          AND PRIMARY_SOURCE_SCHEMA_NAME = '${primarySourceSchema}' 
          AND PRIMARY_SOURCE_TABLE_NAME = '${primarySourceTable}'
      );
    `;
    
    var maxVersionStatement = snowflake.createStatement({sqlText: maxVersionSQL});
    var resultSet = maxVersionStatement.execute();
    var taskKey, sysChangeVersionStart, cdcMinDate;

    if (resultSet.next()) {
      taskKey = resultSet.getColumnValue(1);
      sysChangeVersionStart = resultSet.getColumnValue(2);
      cdcMinDate = resultSet.getColumnValue(3);
    }

    // Construct result object
    var result = {
      'TaskName': taskName,
      'TaskGroup': taskGroup,
      'TaskKey': taskKey || '-1',
      'CDCType': cdcType,
      'CDC_MIN_DATE': cdcMinDate || '1900-01-01',
      'CDC_MAX_DATE': '9999-12-31',
      'SYS_CHANGE_VERSION_START': sysChangeVersionStart || '-1',
      'SYS_CHANGE_VERSION_END': '-1',
      'SQLContainer': SQLContainer || '',
      'SQLDirectory': SQLDirectory || '',
      'SQLInsertFileName': SQLInsertFileName || '',
      'PRIMARY_SOURCE_DATABASE_NAME': sourceDB,
      'PRIMARY_SOURCE_SCHEMA_NAME': primarySourceSchema,
      'PRIMARY_SOURCE_TABLE_NAME': primarySourceTable,
      'PRIMARY_SOURCE_JOIN_KEYS': PRIMARY_SOURCE_JOIN_KEYS || '',
      'DESTINATION_DATABASE_NAME': destDB,
      'DESTINATION_SCHEMA_NAME': destinationSchema,
      'DESTINATION_TABLE_NAME': destinationTable,
      'DESTINATION_VIEW_NAME': destinationView,
      'SourceType': sourceType,
      'BlobContainer': BlobContainer || '',
      'Status': 'Success',
      'ErrorMessage': 'None'
    };

    return JSON.stringify(result);
    
  } catch (err) {
    return JSON.stringify({
      Status: 'Failed',
      ErrorMessage: 'Failed to insert audit task. Error: ' + err.message + ' SQL: ' + etl_sql_statement
    });
  }
$$;

/*ROLLBACK*/
DROP PROCEDURE IF EXISTS UTILITY.PROC_START_AUDIT_TASK (VARCHAR);