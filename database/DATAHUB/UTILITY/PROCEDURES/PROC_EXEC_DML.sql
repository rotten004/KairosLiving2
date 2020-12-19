/*CHANGE*/
CREATE OR REPLACE PROCEDURE UTILITY.PROC_EXEC_DML (
    P_SQLTEXT         VARCHAR
)
RETURNS STRING
LANGUAGE JAVASCRIPT
AS
$$ 
//-------------------------------------------------------------------
function run_stmt(sql_text) {
    sql_stmt = snowflake.createStatement({sqlText: sql_text});

    try {
        sql_results = sql_stmt.execute();
    } catch(err) {
        result =  "Log Start Failed: Code: " + err.code + "\n  State: " + err.state;
        result += "\n  Message: " + err.message;
        result += "\nStack Trace:\n" + err.stackTraceTxt;
        throw result;
    }
    
    sql_results.next();
    return sql_results.getColumnValue(1);
}

//-------------------------------------------------------------------
// MAIN PROCESSING

results = run_stmt(P_SQLTEXT);

return results
$$;

/*ROLLBACK*/
DROP PROCEDURE IF EXISTS UTILITY.PROC_EXEC_DML (VARCHAR);