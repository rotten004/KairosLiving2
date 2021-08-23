/*CHANGE*/
CREATE OR REPLACE PROCEDURE utility.proc_merge (
    P_SOURCE_TABLE              VARCHAR, 
    P_TARGET_TABLE              VARCHAR, 
    P_TYPE                      VARCHAR,
    P_OPTIONS                   VARCHAR
)
RETURNS STRING
LANGUAGE JAVASCRIPT
EXECUTE AS CALLER
AS $$ 
/*
 This procedure handles Type-1 and Type-2 dimensional synchronization between a source and target table.  It will process only fields present on both source and target and can 
 either handle full reloads (ignoring records with no changes) or just incrementals.  The target table must have a (single) unique key defined for the join (although 
 it can have multiple columns) and a primary surrogate key.  If data exists in the control table (utility.merge_control) the procedure will use it, otherwise it will 
 generate it.  Note that when doing a Type-2, this procedure does not *actually* perform a MERGE statement since Snowflake does not support INSERT ON MATCH.  Instead it 
 does an Insert followed by an update within a single transaction.

 Required parameters:
	P_SOURCE_TABLE 	        Source of the merge in the format of 'SCHEMA.TABLE'
    P_TARGET_TABLE          Target of the merge in the format of 'SCHEMA.TABLE'
    P_TYPE                  Must be TYPE1 (insert/update) or TYPE2 (updates track history)
    P_OPTIONS               String representation of a JSON blob that can be used to set specific options (see below)

Format of possible keys in P_OPTIONS (all are optional and default values are shown):
{
 "USE_HASH_FROM_SOURCE": false,             // Leverages an existing hash_diff_key on the source rather than calculating
 "FORCE_BUILD": false,                      // Forces the SQL to be regenerated than using what is in the MERGE_CONTROL table
 "VERBOSE": false,                          // Shows additional details in the output for debugging
 "DRY_RUN": false,                          // Skips execution of merge SQL if true
 "USE_INSERTED_DATE_FROM_SRC": false,       // Uses the ETL_INSERTED_DATE on the source table rather than recalculating with current_date
 "INSERTED_BY_NAME": "ETL_PROCESS",         // Sets the default username for the INSERTED_BY_NAME
 "ADF_EXEC_ID": "N/A",                      // For writing the ADF_EXEC_ID to the target
 "TASK_KEY": -1                             // For writing the TASK_KEY to the target
 "FULL_RELOAD":false                        // Does a full reload of type 2 tables (including where current_ind = false).  Causes FORCE_BUILD = true
 "SKIP_EFFECTIVE_DATES": false              // Used for TYPE2 that is just driven by etl_inserted_date (e.g. for disovery layer items)
 }

 TODO: Update TYPE2 BI FIELDS

*/
/*------------------------------------------------------------------*/
function assert(condition, message) {
    /* This tests if the assertion is true and throws the given error if not */
    if (!condition) { throw(message); }
}

/*------------------------------------------------------------------*/
function exec_statement(sql, binds = null) {
    /* This executes a given prepared statement in Snowflake */
    if (binds == null) {
        stmt = snowflake.createStatement({sqlText: sql});
    } else {
        stmt = snowflake.createStatement({sqlText: sql, binds: binds});
    }

    try {
        csr = stmt.execute();
    } catch(err) {
        result =  "Code: " + err.code + "\\\\n  State: " + err.state;
        result += "\\\\n  Message: " + err.message;
        result += "\\\\nStack Trace:\\\\n" + err.stackTraceTxt;
        throw result;
    }

    return csr;
}

/*------------------------------------------------------------------*/
function lookup_join_fields(control) {
    /* This gets the list of join keys (natural keys) and the primary (surrogate) key */
    //--find join fields based on unique key on target table
    snowflake.execute({sqlText:"DESC TABLE " + control.tgt_table});

    var sql = `SELECT LOWER("name") as name, "type" as type, "unique key" AS unique_key, "primary key" AS primary_key 
    FROM TABLE(RESULT_SCAN(LAST_QUERY_ID())) WHERE "unique key" = 'Y' OR "primary key" = 'Y'`;
    csr = exec_statement(sql);

    var join_fields_arr = [];
    var primary_key = '';
    while (csr.next()) {
        if (csr.getColumnValue('UNIQUE_KEY') == 'Y') {
            join_fields_arr.push(csr.getColumnValue('NAME'))
        } else {
            primary_key = csr.getColumnValue('NAME');
        }
    }

    assert ((join_fields_arr.length != 0), 'No Unique key on target.  This is necessary for defining joins'); 
    assert ((primary_key != ''), 'No Primary Key on target.  This is necessary.');
 
    //--update control object
    control.join_fields_arr = join_fields_arr;
    control.primary_key = primary_key;
    
    return control;
}

/*------------------------------------------------------------------*/
function insert_control_record(control) {
    /* This inserts a record into UTILITY.MERGE_CONTROL */
    const sql = "INSERT INTO utility.merge_control (source_table, target_table, join_fields, primary_key, merge_type) VALUES (:1, :2, :3, :4, :5)";
    const binds = [control.src_table, control.tgt_table, control.join_fields_arr.join(','), control.primary_key, P_TYPE];
    csr = exec_statement(sql, binds);
    csr.next();
}

/*------------------------------------------------------------------*/
function update_join_fields(control) {
    /* This updates UTILITY.MERGE_CONTROL by populating the join_fields and primary_key fields */
    var sql = `UPDATE utility.merge_control 
    SET join_fields = :1, primary_key = :2 bi_updated_datetime = CURRENT_TIMESTAMP() WHERE source_table = :3 AND target_table = :4`;
    var binds = [control.src_table, control.primary_key, control.tgt_table, control.join_fields];
    csr = exec_statement(sql, binds);
    csr.next();
}

/*------------------------------------------------------------------*/
function get_control_data() {
    /* This loads the data from UTILITY.MERGE_CONTROL and also gets rowcounts for the source and target tables.  If
       This data doesn't exist it inserts a record into UTILITY.MERGE_CONTROL.  */
    var control = {};
    control.src_table = P_SOURCE_TABLE;
    control.tgt_table = P_TARGET_TABLE;

    const sql = `
    SELECT mc.join_fields, 
        mc.primary_key,
        mc.merge_statement, 
        src.row_count as src_row_count, 
        tgt.row_count as tgt_row_count, 
        mc.bi_updated_datetime merge_last_altered, 
        mc.merge_type,
        GREATEST(src.last_altered,tgt.last_altered) as ddl_last_altered,
        TO_CHAR(CURRENT_TIMESTAMP(),'YYYY-MM-DD HH:MI:SS.FF3 TZHTZM') AS current_timestamp
    FROM utility.merge_control mc
    JOIN information_schema.tables src ON CONCAT_WS('.',src.table_schema,src.table_name) = mc.source_table
    JOIN information_schema.tables tgt ON CONCAT_WS('.',tgt.table_schema,tgt.table_name) = mc.target_table
    WHERE mc.source_table = :1 AND mc.target_table = :2 `;
    const binds = [control.src_table, control.tgt_table];

    csr = exec_statement(sql, binds);
    rows_returned = csr.next();

    if (! rows_returned) {
        //-- If nothing in control table then create it and insert it
        control = lookup_join_fields(control);
        insert_control_record(control);
        csr = exec_statement(sql, binds);
        csr.next();
    }
    
    assert((csr.getColumnValue('MERGE_TYPE') == 'TYPE1') || (csr.getColumnValue('MERGE_TYPE') == 'TYPE2'), 'Invalid Merge type in Table')
    assert((csr.getColumnValue('MERGE_TYPE') == P_TYPE), 'This table is already setup as a '+csr.getColumnValue('MERGE_TYPE')+' Merge');

    if ((csr.getColumnValue('JOIN_FIELDS') == null) ||  (csr.getColumnValue('PRIMARY_KEY') == null)) {
        //-- if record exists but there are no joins setup, then create them and update the record
        control = lookup_join_fields(control);
        update_join_fields(control);
    }

    control.join_fields_arr = csr.getColumnValue('JOIN_FIELDS').split(',');
    control.primary_key = csr.getColumnValue('PRIMARY_KEY');
    control.src_row_count = csr.getColumnValue('SRC_ROW_COUNT');
    control.tgt_row_count = csr.getColumnValue('TGT_ROW_COUNT');
    control.merge_last_altered = csr.getColumnValue('MERGE_LAST_ALTERED');
    control.ddl_last_altered = csr.getColumnValue('DDL_LAST_ALTERED');
    control.current_timestamp = csr.getColumnValue('CURRENT_TIMESTAMP');
    if (csr.getColumnValue('MERGE_STATEMENT') != null) {
        control.merge_sql = JSON.parse(csr.getColumnValue('MERGE_STATEMENT'));
    }

    return control;
}

/*------------------------------------------------------------------*/
function needs_to_gen_merge(control) {
    /* This checks if we need to rebuild the merge statement or use the one we have.  If the user set FORCE_BUILD to true then 
       it gets reubuilt as well as if isn't already stored.  
       
       TODO: still want this to work if the DDL has changed since the last merge statement was created but this is not yet working.
        */

    if ( //(control.merge_last_altered > control.ddl_last_altered) &&
         (control.merge_sql != null)
        && FORCE_BUILD == false) {
        return false;   //merge is already good
    } else {
        return true;    //rebuild merge
    }
}

/*------------------------------------------------------------------*/
function get_attributes(control) {
    /*  This populates a few key variables used in building the merge statements.  This includes an attribute list, an attribute
        set of joins, and the hash_key formula. */

    const sql = `
    WITH base as (
        SELECT 
               LOWER(tgt.column_name) AS column_name, 
               tgt.ordinal_position, 
               tgt.data_type,
               CASE WHEN tgt.is_nullable = 'YES' THEN true ELSE false END AS is_nullable
          FROM utility.merge_control mc
          JOIN information_schema.columns src
               ON CONCAT_WS('.',src.table_schema,src.table_name) = mc.source_table
          JOIN information_schema.columns tgt
               ON CONCAT_WS('.',tgt.table_schema,tgt.table_name) = mc.target_table
               AND tgt.column_name = src.column_name
         WHERE mc.source_table = :1
           AND mc.target_table = :2
           AND ARRAY_CONTAINS(tgt.column_name::VARIANT,SPLIT(UPPER(mc.join_fields),',')) = false --exclude natural key
           AND tgt.is_identity <> 'YES' --exclude identity column
           AND tgt.column_name <> UPPER(mc.primary_key) --exclude primary key
           AND UPPER(tgt.column_name) NOT LIKE 'ETL_%'
           AND UPPER(tgt.column_name) NOT IN ('HASH_DIFF_KEY','EFFECTIVE_FROM_DATE','EFFECTIVE_TO_DATE')
           AND UPPER(tgt.column_name) <> 'IS_CURRENT' 
    ),
    dtls AS (
         SELECT column_name,
                ordinal_position,
                'tgt.' || column_name || ' = src.' || column_name AS set_value_part, 
                CASE WHEN is_nullable THEN 'TRIM(NVL(' ELSE 'TRIM(' END
                    || column_name
                    || CASE WHEN data_type NOT IN ('STRING','TEXT') THEN '::STRING' ELSE '' END
                    || CASE WHEN is_nullable THEN ',''UNKNOWN''))' ELSE ')' END AS hash_key_part
           FROM base
    ) 
    SELECT LISTAGG(column_name, ', ') WITHIN GROUP (ORDER BY ordinal_position) as attribute_cols,
           LISTAGG(set_value_part, ', ') WITHIN GROUP (ORDER BY ordinal_position) as attribute_set_cols,
           'SHA1(UPPER(CONCAT_WS(''|'','||LISTAGG(hash_key_part, ', ') WITHIN GROUP (ORDER BY ordinal_position)||')))' as hash_key,
           COUNT(*) AS rowcount
      FROM dtls`;

    csr = exec_statement(sql, [control.src_table, control.tgt_table]);

    csr.next();
    control.attribute_fields = csr.getColumnValue('ATTRIBUTE_COLS'); // colA, colB, ...
    control.attribute_set_cols = csr.getColumnValue('ATTRIBUTE_SET_COLS'); // tgt.colA = src.colA, tgt.colB = src.colB, ...

    control.has_attributes = true;
    if (USE_HASH_FROM_SOURCE) {
        control.hash_key = 'src.hash_diff_key';
    } else if (csr.getColumnValue('ROWCOUNT') == 0) {
        control.has_attributes = false;
        control.hash_key = "SHA1(UPPER('UNKNOWN'))";
    } else {
        control.hash_key = csr.getColumnValue('HASH_KEY');  //SHA1(UPPER(CONCAT_WS('|',colA,colB,...)))
    }
   
    return control;
}

/*------------------------------------------------------------------*/
function _get_join_fields_equal_list(control) {
    /* This builds the join part of the merge statements.   */
    var lst = [];

    for (field of control.join_fields_arr) {
        if (field != 'effective_from_date' && field != 'etl_inserted_date') {
            lst.push('src.' + field + ' = tgt.' + field);
        }
    }

    return lst.join(' AND ');
}

/*------------------------------------------------------------------*/
function _get_primary_key_value(control) {
    /* This builds the primary key function */
    var primary_key = '';

    if (control.join_fields_arr.length == 1) { 
        //-- if a single natural key column we just wrap in SHA1()
        primary_key = " SHA1(" + control.join_fields_arr.join(' ') + ")";
    } else {
        //-- if multiple then we need to concat them into a single string first
        primary_key = " SHA1(CONCAT_WS('|'," + control.join_fields_arr.join(',') + "))";
    }

    return primary_key;
}

/*------------------------------------------------------------------*/
function get_key_variables(control) {
    control.join_fields_equal_list = _get_join_fields_equal_list(control);
    control.join_fields_str = control.join_fields_arr.join(',');
    control.join_fields_nodate = control.join_fields_arr.filter(field => (field != 'effective_from_date' && field != 'etl_inserted_date'));
    control.primary_key_value = _get_primary_key_value(control);

    if (USE_INSERTED_DATE_FROM_SRC) {
        control.etl_inserted_date = "etl_inserted_date";
    } else {
        control.etl_inserted_date = "CURRENT_TIMESTAMP()::TIMESTAMP_NTZ";
    }
    
    if (P_TYPE == 'TYPE2' && SKIP_EFFECTIVE_DATES == false) {
        control.bi_fields = "effective_to_date, is_current, etl_inserted_date, etl_inserted_by, etl_task_key, hash_diff_key"; 
        control.bi_field_values = "effective_to_date, is_current, " + control.etl_inserted_date + ", '--REPL_INSERTED_BY--', --REPL_TASK_KEY--, new_hash_diff_key";

    } else if ((P_TYPE == 'TYPE2' && SKIP_EFFECTIVE_DATES == true)) {
        if (control.join_fields_arr.includes('etl_inserted_date')) {

            control.bi_fields = "is_current, etl_inserted_by, etl_task_key, hash_diff_key"; 
            control.bi_field_values = "is_current, '--REPL_INSERTED_BY--', --REPL_TASK_KEY--, new_hash_diff_key";

        } else {

            control.bi_fields = "is_current, etl_inserted_date, etl_inserted_by, etl_task_key, hash_diff_key"; 
            control.bi_field_values = "is_current, " + control.etl_inserted_date + ", '--REPL_INSERTED_BY--', --REPL_TASK_KEY--, new_hash_diff_key";
        }

    } else {
        control.bi_fields = "etl_inserted_date, etl_inserted_by, etl_task_key, hash_diff_key";
        control.bi_field_values = control.etl_inserted_date + ", '--REPL_INSERTED_BY--', --REPL_TASK_KEY--, new_hash_diff_key";
        control.attribute_set_cols = control.attribute_set_cols + ",tgt.etl_inserted_date = CURRENT_TIMESTAMP()::TIMESTAMP_NTZ, etl_inserted_by = '--REPL_INSERTED_BY--', etl_task_key = --REPL_TASK_KEY--";
    };

    return control;
}

/*------------------------------------------------------------------*/
function generate_type1_sql(control) {
    /*This generates a MERGE statement that is used for Type 1 (Insert/Update)  changes */

    if (control.has_attributes) {
        src_fields = control.join_fields_str + ", " + control.attribute_fields;
    } else {
        src_fields = control.join_fields_str;
    }
    const insert_fields = control.primary_key + ", " + src_fields + ", " + control.bi_fields;
    const values_fields = control.primary_key_value + ", src." + src_fields.replace(/, /g,", src.") + ", " + control.bi_field_values;

    const src_select = "SELECT *, " + control.hash_key + " AS new_hash_diff_key"
            + " FROM " + control.src_table;

    if (UPDATE_NO_MATTER_WHAT) {
        hash_equals = ""
    } else {
        hash_equals = " AND src.new_hash_diff_key <> tgt.HASH_DIFF_KEY "
    }

    if (control.has_attributes) {
        when_matched = " WHEN MATCHED " + hash_equals 
                + " THEN UPDATE SET " + control.attribute_set_cols + ', hash_diff_key = src.new_hash_diff_key';
    } else when_matched = '';      

    //-- build main statement
    var sql_text = "MERGE INTO " + control.tgt_table + " AS tgt"
            + " USING (" + src_select + ") AS src "  
            + " ON " + control.join_fields_equal_list
            + when_matched
            + " WHEN NOT MATCHED "
            + " THEN INSERT (" + insert_fields + ") "
            + " VALUES (" + values_fields + ")";

    control.merge_sql = [sql_text];

    //-- write the SQL to the control table so we dont need to generate again
    const sql = 'UPDATE utility.merge_control SET merge_statement = :1, bi_updated_datetime = CURRENT_TIMESTAMP() WHERE source_table = :2 AND target_table = :3';
    const binds = [JSON.stringify(control.merge_sql), control.src_table, control.tgt_table];
    csr = exec_statement(sql, binds);

   return control;
}

/*------------------------------------------------------------------*/
function generate_type2_sql(control) {
    /* Snowflake cannot hand Type2 directly with merge because it doesn't support WHEN MATCHED THEN INSERT.  Instead we have to 
       do two operations.  First, an INSERT ALL that lets us insert into the target table.  For updates it also inserts into a temp
       table that stores the keys.  We then use that temp table to UPDATE the table and expire the old records.
    */

    //-- SET SQL SNIPPETS
    const into_target_clause = " INTO " + control.tgt_table 
            + " (" + control.primary_key + ", " + control.join_fields_str + ", " + control.attribute_fields + ", " + control.bi_fields + ") "
            + " VALUES ( table_key, " +  control.join_fields_str + "," + control.attribute_fields + "," + control.bi_field_values + ") ";

    if (FULL_RELOAD) {
        var into_tmp_clause = ""
    } else {
        var into_tmp_clause = " INTO utility.merge_tmp (table_key, effective_to_date) VALUES (old_table_key, effective_from_date)";
    }

    //-- BUILD UNDERLYING SELECT STATEMENT
    var src_subquery = 'SELECT *, '
            + "--REPL_EFFECT_FROM_DT-- AS effective_from_date, "
            + "LAG(effective_from_date,1,'9999-12-31') OVER (PARTITION BY "+ control.join_fields_nodate +" ORDER BY effective_from_date DESC) AS effective_to_date, " 
            + "effective_from_date AS new_etl_inserted_date, "
            + "'--REPL_INSERTED_BY--' AS new_etl_inserted_by, "
            + "--REPL_TASK_KEY-- AS new_etl_task_key, "
            + "SHA1(CONCAT_WS('|'," + control.join_fields_str + ")) AS table_key, "
            + control.hash_key + ' AS new_hash_diff_key FROM '+ control.src_table + ' src';
    
    if (!FULL_RELOAD) {
        src_subquery += " WHERE is_current = true";
    };

    if (SKIP_EFFECTIVE_DATES == false) {
        var where_clause = " WHERE merge_type <> 'NO CHANGE' AND src.effective_from_date > NVL(tgt.effective_from_date,'1900-01-01')"
    } else {
        var where_clause = " WHERE merge_type <> 'NO CHANGE' AND src.etl_inserted_date > NVL(tgt.etl_inserted_date,'1900-01-01')"
    };
     
    const select_clause = ' WITH src AS (' + src_subquery + ') '
            + 'SELECT src.*, '
            + "tgt."+ control.primary_key +" AS old_table_key,"
            + "CASE WHEN tgt."+control.primary_key+" IS NULL THEN 'INSERT NEW' " 
            +     "WHEN src.new_hash_diff_key <> tgt.hash_diff_key THEN 'INSERT TYPE2' "
            +     "ELSE 'NO CHANGE' END AS merge_type "
            + "FROM src LEFT JOIN " + control.tgt_table + " tgt ON tgt.is_current = true AND "
            +      control.join_fields_equal_list
            + where_clause; 

    //-- BUILD MAIN INSERT ALL STATEMENT
    var insert_sql = "INSERT ALL "
            + " WHEN merge_type = 'INSERT NEW' THEN" 
            + into_target_clause;        //-- write to target

    if (!FULL_RELOAD) {
        insert_sql += " WHEN merge_type = 'INSERT TYPE2' THEN " 
            + into_target_clause         //-- write to target and...
            + into_tmp_clause;           //-- save keys for update processing
    }            
    
    insert_sql += select_clause;

    //-- BUILD MAIN UPDATE STATEMENT
    if (SKIP_EFFECTIVE_DATES) {
        var update_set_clause = ' SET tgt.is_current = false ';
    } else {
        var update_set_clause = ' SET tgt.is_current = false, tgt.effective_to_date = src.effective_to_date ';
    }

    var update_sql = 'UPDATE '+ control.tgt_table + ' AS tgt'
            + update_set_clause
            + ' FROM utility.merge_tmp AS src'
            + ' WHERE tgt.'+control.primary_key+' = src.table_key';    //TODO: (LOW) make tgt.table_key dynamic based on PK column

    control.merge_sql = [insert_sql, update_sql];

    //-- write the SQL to the control table so we dont need to generate again
    const sql = 'UPDATE utility.merge_control SET merge_statement = :1, bi_updated_datetime = CURRENT_TIMESTAMP() WHERE source_table = :2 AND target_table = :3';
    const binds = [JSON.stringify(control.merge_sql), control.src_table, control.tgt_table];
    //-- const binds = [control.merge_sql.join(';'), control.src_table, control.tgt_table];
    csr = exec_statement(sql, binds);

    return control;
}

function assign_replacement_vars(merge_sql,current_tsmp) {

    merge_sql = merge_sql.replace(/--REPL_EFFECT_FROM_DT--/g, "'" + current_tsmp + "'::TIMESTAMP_NTZ");
    merge_sql = merge_sql.replace(/--REPL_TASK_KEY--/g, TASK_KEY);
    merge_sql = merge_sql.replace(/--REPL_INSERTED_BY--/g, INSERTED_BY); 

    return merge_sql;
}

/*------------------------------------------------------------------*/
function exec_merge_sql(control) {
    /* This executes the statement(s) necessary to update the table */

    control.output = {};
    control.output.target = control.tgt_table;

    if (P_TYPE == 'TYPE1') {
        csr = exec_statement(assign_replacement_vars(control.merge_sql[0],control.current_timestamp));
        csr.next();
    
        control.output.inserted = csr.getColumnValue(1);

        if (control.has_attributes) control.output.updated = csr.getColumnValue(2)
        else control.output.updated = 0;
    
    } else { //TYPE2
        snowflake.execute({sqlText:"BEGIN TRANSACTION"});

        snowflake.execute({sqlText:"CREATE OR REPLACE TEMPORARY TABLE utility.merge_tmp (table_key VARCHAR, effective_to_date TIMESTAMP_NTZ)"}); 
        if (FULL_RELOAD) {
            snowflake.execute({sqlText:"TRUNCATE TABLE " + control.tgt_table}); 
            control.full_reload = true;
        }
        
        results = [];
        for (let sql of control.merge_sql) {
            csr = exec_statement(assign_replacement_vars(sql,control.current_timestamp));
            csr.next();
            results.push(csr.getColumnValue(1));
        }
        
        snowflake.execute({sqlText:"COMMIT"});
    
        //format output
        control.output.inserted = results[0] - results[1]; //exclude type2 inserts
        control.output.updated = results[1];
    
    }

    return control;
}

/*------------------------------------------------------------------*/
/* MAIN PROCESSING */

assert((P_TYPE == 'TYPE1') || (P_TYPE == 'TYPE2'), "Invalid Type.  Must be TYPE1 or TYPE2");

//-- Load options or set to defaults
if (P_OPTIONS == null) OPTIONS = JSON.parse('{}')
else OPTIONS = JSON.parse(P_OPTIONS);

const INSERTED_BY = OPTIONS.INSERTED_BY_NAME || 'ETL_PROCESS';
const ADF_EXEC_ID = OPTIONS.ADF_EXEC_ID || 'N/A';
const TASK_KEY = OPTIONS.TASK_KEY || -1;
const USE_HASH_FROM_SOURCE = OPTIONS.USE_HASH_FROM_SOURCE || false;
const USE_INSERTED_DATE_FROM_SRC = OPTIONS.USE_INSERTED_DATE_FROM_SRC || false;
const FULL_RELOAD = OPTIONS.FULL_RELOAD || false;
const SKIP_EFFECTIVE_DATES = OPTIONS.SKIP_EFFECTIVE_DATES || false;
const UPDATE_NO_MATTER_WHAT = OPTIONS.UPDATE_NO_MATTER_WHAT || false; 

if (FULL_RELOAD) var FORCE_BUILD = true;
else var FORCE_BUILD = OPTIONS.FORCE_BUILD || false;

const VERBOSE = OPTIONS.VERBOSE || false;
const DRY_RUN = OPTIONS.DRY_RUN || false;

//-- Get Control Data from utility.merge_control table (or generate if it doesnt exist)
control = get_control_data();

//-- Stop if there is no data to process
if (control.src_row_count == 0) return "no records to process";

//-- (Re)build Merge SQL if necessary
if (needs_to_gen_merge(control)) {
    control = get_attributes(control);
    control = get_key_variables(control);
    if (P_TYPE == 'TYPE1') {
        control = generate_type1_sql(control);
    } else {
        control = generate_type2_sql(control);
    }
    control.generated_sql = true;
}

//-- Execute Merge
if (! DRY_RUN) control = exec_merge_sql(control);

//-- Format Output
var output = '';
control.merge_sql = 'See UTILITY.MERGE_CONTROL';
if (VERBOSE) output = JSON.stringify(control)
else output = JSON.stringify({"output":control.output});

return output;
$$;

/*ROLLBACK*/
SELECT 1;
