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
var sql = input.InsertSQL.replace(/@TaskKey/g,input.TaskKey).replace(/@CDCMinDate/g,input.CDCMinDate).replace(/@CDCMaxDate/g,input.CDCMaxDate);

// execute SQL
response = run_stmt(sql, response);

//return sql;
return JSON.stringify(response);

$$;

/*ROLLBACK*/
DROP PROCEDURE IF EXISTS UTILITY.PROC_EXEC_DML (VARCHAR);