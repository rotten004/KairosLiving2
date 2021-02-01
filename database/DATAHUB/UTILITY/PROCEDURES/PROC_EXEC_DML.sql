/*CHANGE*/
CREATE OR REPLACE PROCEDURE UTILITY.PROC_EXEC_DML (
    P_INPUT         VARCHAR
)
RETURNS STRING
LANGUAGE JAVASCRIPT
AS
$$ 
//-------------------------------------------------------------------
function run_stmt(sql_text, response) {
    sql_stmt = snowflake.createStatement({sqlText: sql_text});

    try {
        sql_results = sql_stmt.execute();
    } catch(err) {
        response.Status = "Failed";
        response.Error_Message = {
            "Code": err.code,
            "State": err.state,
            "Message": err.message,
            "Stack_Trace": err.stackTraceTxt
        }
        throw JSON.stringify(response);
    }
    
    sql_results.next();
    response.Output = sql_results.getColumnValue(1);
    
    return response;
    
}

//-------------------------------------------------------------------
// MAIN PROCESSING

var input = JSON.parse(P_INPUT);

// set initial response
var response = {
    "TaskName":input.TaskName,
    "Status":"Complete",
    "TaskKey": input.TaskKey,
    "Error_Message":"None"
};

// determine correct connection
//var sql = 'USE DATABASE '+input.Database;
//response = run_stmt(sql, response);

// create SQL statement

if (typeof input.DESTINATION_DB === 'string') {
  var dest_db = input.DESTINATION_DB + '.'
} else {
  var dest_db = ''
}

if (typeof input.SOURCE_DB === 'string') {
  var src_db = input.SOURCE_DB + '.'
} else { 
  var src_db = ''  
}

var sql = input.InsertSQL.replace(/@TaskKey/g, input.TaskKey||'-1')
                         .replace(/@CDCMinDate/g, input.CDCMinDate||'1900-01-01')
                         .replace(/@CDCMaxDate/g, input.CDCMaxDate||'2999-12-31')
                         .replace(/@SOURCE_DB./g, src_db)
                         .replace(/@DESTINATION_DB./g, dest_db);

// execute SQL
//return sql;
response = run_stmt(sql, response);

return JSON.stringify(response);

$$;


/*ROLLBACK*/
DROP PROCEDURE IF EXISTS UTILITY.PROC_EXEC_DML (VARCHAR);