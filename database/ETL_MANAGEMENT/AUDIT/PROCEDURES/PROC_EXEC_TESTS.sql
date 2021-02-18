/*CHANGE*/
CREATE OR REPLACE PROCEDURE audit.proc_exec_tests (
    DISCOVERY_DB    VARCHAR,
    DATAHUB_DB      VARCHAR,
    FILTERS         VARCHAR
)
RETURNS STRING
LANGUAGE JAVASCRIPT
AS
$$ 
//-------------------------------------------------------------------
function get_resultset(sql_text) {
    sql_stmt = snowflake.createStatement({sqlText: sql_text});

    try {
        sql_results = sql_stmt.execute();
    } catch(err) {
        var response = {};
        response.Status = "Failed";
        response.Error_Message = {
            "Code": err.code,
            "State": err.state,
            "Message": err.message,
            "Stack_Trace": err.stackTraceTxt,
            "SQL_Text": sql_text
        }
        throw JSON.stringify(response);
    }
    
    return sql_results;
}

//-------------------------------------------------------------------
function update_db_names(results) {

    var new_db = results.DB_NAME
    var new_sql = results.TEST_SQL    

    new_db = new_db.replace('DISCOVERY',DISCOVERY_DB);
    new_db = new_db.replace('DATAHUB',DATAHUB_DB);
    new_sql = new_sql.replace('DISCOVERY',DISCOVERY_DB);
    new_sql = new_sql.replace('DATAHUB',DATAHUB_DB);

    return [new_db, new_sql];
}

//-------------------------------------------------------------------
function get_tests() {
    //-- INITIAL SQL
    var sql = 'SELECT test_case_key, db_name, schema_name, object_name, \
        test_name, test_sql, TO_CHAR(current_timestamp(0),\'YYYY-MM-DD HH:MI:SS\') as cdate \
        FROM audit.test_cases';

    //-- APPLY FILTERS
    const filters = JSON.parse(FILTERS);
    var db_filter = false;
    var schema_filter = false;
    var table_filter = false;
    var where_clause = '';

    if (filters.hasOwnProperty('DATABASE')) { db_filter = true };
    if (filters.hasOwnProperty('SCHEMA')) { schema_filter = true };
    if (filters.hasOwnProperty('TABLE')) { table_filter = true };

    if (db_filter || schema_filter || table_filter) {
        where_clause = ' WHERE 1=1';

        if (db_filter) { where_clause += ' AND db_name = \'' + filters.DATABASE + '\''} 
        if (schema_filter) { where_clause += ' AND schema_name = \'' + filters.SCHEMA + '\'' } 
        if (table_filter) { where_clause += ' AND object_name = \'' + filters.TABLE + '\'' } 
    };

    sql += where_clause

    return get_resultset(sql);
}

//-------------------------------------------------------------------
function exec_test(test_key, db, sql) {
    var new_sql = sql;
    new_sql = new_sql.replace('DISCOVERY',DISCOVERY_DB);
    new_sql = new_sql.replace('DATAHUB',DATAHUB_DB);

    test_results = get_resultset(new_sql);
    return test_results;
}

//-------------------------------------------------------------------
function tally_errors(test_results) {
    var num_errors = 0;

    while(test_results.next()) { num_errors += 1 };

    return num_errors;
}

//-------------------------------------------------------------------
function log_summary(row) {
    var sql = 'INSERT INTO audit.test_summary (test_case_key, execution_date, db_name, \
                            schema_name, object_name, test_name, error_count, sql_text ) VALUES ('
                + row.test_case_key + ','
                +  '\'' + row.execution_date + '\','
                + '\'' + row.db_name + '\','
                + '\'' + row.schema_name  + '\','
                + '\'' + row.object_name  + '\','
                + '\'' + row.test_name  + '\','
                + row.error_count + ', ' 
                + '\'' + row.sql + '\'' + ')';

    results = get_resultset(sql);
}

//-------------------------------------------------------------------
function main() {
    var results = [];

    tests = get_tests();
    var num_tests = 0;
    var num_tests_passed = 0;
    
    while (tests.next()) {
        var test_errors = 0;
        var output_row = {};
        [tests.DB_NAME, tests.TEST_SQL] = update_db_names(tests);

        //test_results = exec_test(tests.TEST_CASE_KEY, tests.DB_NAME, tests.TEST_SQL);
        test_results = get_resultset(tests.TEST_SQL);
        test_errors += tally_errors(test_results);
        
        output_row['db_name'] = tests.DB_NAME;
        output_row['schema_name'] = tests.SCHEMA_NAME;
        output_row['object_name'] = tests.OBJECT_NAME;
        output_row['test_name'] = tests.TEST_NAME;
        output_row['error_count'] = test_errors;
        output_row['execution_date'] = tests.CDATE;
        output_row['test_case_key'] = tests.TEST_CASE_KEY;
        output_row['sql'] = tests.TEST_SQL;
        
        log_summary(output_row);
        if (test_errors == 0 ) {
            num_tests_passed++;
        } else {
            results.push(output_row);
        }
        num_tests++;
    }

    var summary = {'total_tests' : num_tests, 'tests_passed' : num_tests_passed, 'tests_failed' : (num_tests - num_tests_passed)};

    var results_as_json = {};
    results_as_json = { "summary" : summary, "errored_tests" : results };
    return  JSON.stringify(results_as_json);

}
//-------------------------------------------------------------------
var NUM_ERRORS = 5;

results = main()
return results;
$$;

/*ROLLBACK*/
DROP PROCEDURE IF EXISTS audit.proc_exec_tests(VARCHAR, VARCHAR);