/*CHANGE*/
CREATE OR REPLACE PROCEDURE utility.proc_merge_type1 (
    P_SOURCE_TABLE          STRING, 
    P_TARGET_TABLE          STRING, 
    P_IS_MD5_ON_SOURCE      BOOLEAN,
    P_FORCE_BUILD           BOOLEAN,
    P_VERBOSE_OUTPUT        BOOLEAN,
    P_ADF_PARENT_EXEC_ID    STRING,
    P_ADF_PARENT_NAME       STRING 
)
RETURNS STRING
LANGUAGE JAVASCRIPT
AS
$$ 
/*
 This procedure handles Type-1 dimensional synchronization between a source and target table by building and executing a MERGE statement.  It will process only 
 fields present on both source and target and can either handle full reloads (ignoring records with no changes) or just incrementals.  The target table must 
 have a (single) unique key defined for the join (although it can have multiple columns) and a primary surrogate key.  If data exists in the control table 
 (utility.merge_control) the procedure will use it, otherwise it will generate it.  You can force the reload of the saved SQL with the P_FORCE_BUILD flag.

 TODO: P_IS_MD5_ON_SOURCE is not yet used.
 TODO: Update task Key

 NOTES / ASSUMPTIONS:
  > This ignores the primary key, effective_date, and hash_diff_key on the source and will rebuild them.
  > primary key will be SHA1(<unique_key_cols>)
  > hash_diff_key will be SHA1(UPPER(CONCAT_WS('|',<attributes>))) where attributes exclude PK, unique key cols, and bi fields
  > expected BI fields are ETL_%, IS_CURRENT, and HASH_DIFF_KEY
  > If we use streams, set them up to be insert only

 Required parameters:
	P_SOURCE_TABLE 	        Source of the merge in the format of 'SCHEMA.TABLE'
    P_TARGET_TABLE          Target of the merge in the format of 'SCHEMA.TABLE'
    P_IS_MD5_ON_SOURCE      Not currently used
    P_FORCE_BUILD           Forced regeneration of the SQL statements.  Otherwise it uses what is saved in the MERGE_CONTROL table
    P_VERBOSE_OUTPUT        Show addional details in output
    P_ADF_PARENT_EXEC_ID    The GUID of the calling Pipeline
    P_ADF_PARENT_NAME       The Name of the calling Pipeline
*/
//-------------------------------------------------------------------
function assert(condition, message) {
    if (!condition) { throw(message); }
}

//-------------------------------------------------------------------
function exec_statement(sql, binds = null) {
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

//-------------------------------------------------------------------
function get_join_fields(control) {
    //find join fields based on unique key on target table
    snowflake.execute({sqlText:"DESC TABLE " + control.tgt_table});

    var sql = `SELECT LOWER("name") as name, "type" as type, "unique key" AS unique_key, "primary key" AS primary_key 
    FROM TABLE(RESULT_SCAN(LAST_QUERY_ID())) WHERE "unique key" = 'Y' OR "primary key" = 'Y'`;
    csr = exec_statement(sql);

    var join_fields = [];
    var primary_key = '';
    while (csr.next()) {
        if (csr.getColumnValue('UNIQUE_KEY') == 'Y') {
            join_fields.push(csr.getColumnValue('NAME'))
        } else {
            primary_key = csr.getColumnValue('NAME');
        }
    }

    assert ((join_fields.length != 0), 'No Unique key on target.  This is necessary for defining joins'); 
    assert ((primary_key != ''), 'No Primary Key on target.  This is necessary.');
 
    //update control object
    control.join_fields = join_fields;
    control.primary_key = primary_key;
    
    return control;
}

//-------------------------------------------------------------------
function update_join_fields(control) {
    var sql = `UPDATE utility.merge_control 
    SET join_fields = :1, primary_key = :2 bi_updated_datetime = CURRENT_TIMESTAMP() WHERE source_table = :3 AND target_table = :4`;
    var binds = [control.src_table, control.primary_key, control.tgt_table, control.join_fields];
    csr = exec_statement(sql, binds);
    csr.next();
}

//-------------------------------------------------------------------
function insert_control_record(control) {
    const sql = "INSERT INTO utility.merge_control (source_table, target_table, join_fields, primary_key, merge_type) VALUES (:1, :2, :3, :4, :5)";
    const binds = [control.src_table, control.tgt_table, control.join_fields.join(','), control.primary_key, MERGE_TYPE];
    csr = exec_statement(sql, binds);
    csr.next();
}

//-------------------------------------------------------------------
function get_control_data() {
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
  JOIN information_schema.tables src    ON CONCAT_WS('.',src.table_schema,src.table_name) = mc.source_table
  JOIN information_schema.tables tgt    ON CONCAT_WS('.',tgt.table_schema,tgt.table_name) = mc.target_table
 WHERE mc.source_table = :1 AND mc.target_table = :2 `;
    const binds = [control.src_table, control.tgt_table];

    csr = exec_statement(sql, binds);
    rows_returned = csr.next();

    if (! rows_returned) {
        control = get_join_fields(control);
        insert_control_record(control);
        csr = exec_statement(sql, binds);
        csr.next();
    }
    
    assert((csr.getColumnValue('MERGE_TYPE') == MERGE_TYPE), 'This procedure should only be used for '+MERGE_TYPE+' Merges');

    if ((csr.getColumnValue('JOIN_FIELDS') == null) ||  (csr.getColumnValue('PRIMARY_KEY') == null)) {
        control = get_join_fields(control);
        update_join_fields(control);
    }

    control.join_fields = csr.getColumnValue('JOIN_FIELDS').split(',');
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

//-------------------------------------------------------------------
function needs_to_gen_merge(control) {
    if ( //(control.merge_last_altered > control.ddl_last_altered) &&
         (control.merge_sql != null)
        && P_FORCE_BUILD == false) {
        return false;   //merge is already good
    } else {
        return true;    //rebuild merge
    }
}

//-------------------------------------------------------------------
function populate_sync_fields(control) {
    //TODO: (low) do we really need to load this and re-query or can we just work from result set
    const sql = `
CREATE OR REPLACE TEMPORARY TABLE utility.merge_sync_fields AS
SELECT CONCAT_WS('*',mc.source_table,target_table) AS sync_key, 
       LOWER(tgt.column_name) AS column_name, 
       tgt.ordinal_position, 
       tgt.data_type,
       CASE WHEN tgt.is_nullable = 'YES' THEN true ELSE false END AS is_nullable, 
       ARRAY_CONTAINS(tgt.column_name::VARIANT,SPLIT(UPPER(mc.join_fields),',')) AS is_join,
       CASE WHEN tgt.is_identity = 'YES' THEN true ELSE false END AS is_identity,
       CASE WHEN tgt.column_name = UPPER(mc.primary_key) THEN true ELSE false END AS is_primary_key
    FROM utility.merge_control mc
    JOIN information_schema.columns src
        ON CONCAT_WS('.',src.table_schema,src.table_name) = mc.source_table
    JOIN information_schema.columns tgt
        ON CONCAT_WS('.',tgt.table_schema,tgt.table_name) = mc.target_table
        AND tgt.column_name = src.column_name
    WHERE mc.source_table = :1
    AND mc.target_table = :2
ORDER BY ordinal_position    
    `
    csr = exec_statement(sql, [control.src_table,control.tgt_table]);
}

//-------------------------------------------------------------------
function get_attributes(control) {
    const sql = `
WITH dtls AS (
    SELECT column_name,
            ordinal_position,
            'tgt.' || column_name || ' = src.' || column_name AS set_value_part, 
            CASE WHEN is_nullable THEN 'TRIM(NVL(' ELSE 'TRIM(' END
            || sf.column_name
            || CASE WHEN data_type NOT IN ('STRING','TEXT') THEN '::STRING' ELSE '' END
            || CASE WHEN is_nullable THEN ',''UNKNOWN''))' ELSE ')' END AS hash_key_part
        FROM utility.merge_sync_fields sf
        WHERE is_join = false
        AND is_identity = false
        AND is_primary_key = false
        AND UPPER(column_name) NOT LIKE 'ETL_%'
        AND UPPER(column_name) NOT LIKE 'HASH_DIFF_KEY'
        AND UPPER(column_name) <> 'IS_CURRENT' 
        ORDER BY ordinal_position
) 
SELECT LISTAGG(column_name, ', ') WITHIN GROUP (ORDER BY ordinal_position) as attribute_cols,
        LISTAGG(set_value_part, ', ') WITHIN GROUP (ORDER BY ordinal_position) as attribute_joins,
        'SHA1(UPPER(CONCAT_WS(''|'','||LISTAGG(hash_key_part, ', ') WITHIN GROUP (ORDER BY ordinal_position)||')))' as hash_key
    FROM dtls`;

    csr = exec_statement(sql, [control.src_table, control.tgt_table]);

    csr.next();
    control.attribute_fields = csr.getColumnValue('ATTRIBUTE_COLS');
    control.attribute_joins = csr.getColumnValue('ATTRIBUTE_JOINS');
    control.hash_key = csr.getColumnValue('HASH_KEY');
   
    return control;
}

//-------------------------------------------------------------------
function get_join_field_equal_list(control) {
    var lst = [];

    for (field of control.join_fields) {
        lst.push('src.' + field + ' = tgt.' + field);
    }

    return lst.join(' AND ');
}

//-------------------------------------------------------------------
function generate_sql(control) {
    populate_sync_fields(control);
    control = get_attributes(control);

    const hash_key = control.hash_key;
    const etl_inserted_date = "'" + control.current_timestamp + "'::TIMESTAMP_NTZ";
    const primary_key = " SHA1(" + control.join_fields + ")";
    const bi_fields = 'etl_inserted_date, etl_inserted_by, hash_diff_key';
    const src_fields = control.join_fields + ", " + control.attribute_fields;
    const insert_fields = control.primary_key + ", " + src_fields + ", " + bi_fields;
    const values_fields = primary_key + ", src." + src_fields.replace(/, /g,", src.") + ", " + etl_inserted_date + ", '" + INSERTED_BY + "', src.generated_hash_key";

    const src_select = "SELECT *, " + hash_key + " AS generated_hash_key"
            + " FROM " + control.src_table;

    const sql_text = "MERGE INTO " + control.tgt_table + " AS tgt"
            + " USING (" + src_select + ") AS src "  
            + " ON " + get_join_field_equal_list(control) 
            + " WHEN MATCHED AND src.generated_hash_key <> tgt.HASH_DIFF_KEY "  
            + " THEN UPDATE SET " + control.attribute_joins + ', hash_diff_key = src.generated_hash_key'
            + " WHEN NOT MATCHED "
            + " THEN INSERT (" + insert_fields + ") "
            + " VALUES (" + values_fields + ")";

    control.merge_sql = [sql_text];

    // write the SQL to the control table so we dont need to generate again
    const sql = 'UPDATE utility.merge_control SET merge_statement = :1, bi_updated_datetime = CURRENT_TIMESTAMP() WHERE source_table = :2 AND target_table = :3';
    const binds = [JSON.stringify(control.merge_sql), control.src_table, control.tgt_table];
    // const binds = [control.merge_sql.join(';'), control.src_table, control.tgt_table];
    csr = exec_statement(sql, binds);

    return control;
}

//-------------------------------------------------------------------
function exec_merge_sql(control) {
    csr = exec_statement(control.merge_sql[0]);
    csr.next();

    control.output = {};
    control.output.target = P_TARGET_TABLE;
    control.output.inserted = csr.getColumnValue(1);
    control.output.updated = csr.getColumnValue(2);

    return control;
}

//-------------------------------------------------------------------
// MAIN PROCESSING
const MERGE_TYPE='TYPE1';
const INSERTED_BY='ETL PROCESS';

// Get Control Data
control = get_control_data();

if (control.src_row_count == 0) return "no records to process";

// Build Merge if necessary
if (needs_to_gen_merge(control)) {
    control.generated_sql = true;
    control = generate_sql(control); 
}

// Execute Merge
control = exec_merge_sql(control);

// Format Output
var output = '';
if (P_VERBOSE_OUTPUT == true) {
    output = JSON.stringify(control);
} else {
    output = JSON.stringify({"output":control.output});
}
return output;
$$
;

/*ROLLBACK*/
DROP PROCEDURE utility.proc_merge_type1(VARCHAR, VARCHAR, BOOLEAN, BOOLEAN, BOOLEAN, VARCHAR, VARCHAR);
