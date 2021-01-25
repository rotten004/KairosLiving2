#!python
'''
Purpose is to generate the specified snowflake objects as files
''' 
###############################################################################
# This script generates the approprate Snowflake objects to support a direct
# copy of tables from SQL Server 2012.  It assumes that the blobs have been
# created in Azure Blob Store and the connection strings are parameterized in 
# the template files.
###############################################################################

from string import Template
import pandas
import numpy as np
import yaml
import sys
import logging
from sf import config

log = logging.getLogger()

### COMMON ####################################################################
###############################################################################
def datatype_map(type_in):
    # converts SQL Server 2012 data types to Snowflake datatypes
    t_in = type_in.upper()

    if t_in in ('VARCHAR','CHAR','TEXT','NVARCHAR','NCHAR','NTEXT','CHARACTER','CHARACTER VARYING'):
        t_out = 'STRING'
    elif t_in in ('BIGINT','NUMERIC','SMALLINT','DECIMAL','SMALLMONEY','INT','TINYINT','MONEY'):
        t_out = 'NUMBER'
    elif t_in in ('FLOAT','REAL'):
        t_out = 'FLOAT'
    elif t_in in ('BIT'):
        t_out = 'BOOLEAN'
    elif t_in in ('DATE'):
        t_out = 'DATE'
    elif t_in in ('TIME'):
        t_out = 'TIME'
    elif t_in in ('DATETIME2','DATETIME','SMALLDATETIME','TIMESTAMP'):
        t_out = 'TIMESTAMP_TZ'
    elif t_in in ('BINARY','VARBINARY'):
        t_out = 'BINARY'
    else:
        t_out = '**ERROR**'
        log.error(f'No datatype map for {type_in}')

    return t_out    

###############################################################################
def read_file(file):
    with open(file,'r') as file:
      data = file.read()
    return data

###############################################################################
def write_file(output_file, contents):
    import os, errno
    path = os.path.dirname(output_file)

    if not os.path.exists(path):
        try:
            os.makedirs(path)
        except OSError as exc:
            log.error(f'Cannot create directory {path}')
            if exc.errno != errno.EEXIST:
                raise

    try:
        with open(output_file,'w') as file:
            file.write(contents)
    except:
        log.error(f'Cannot write to file {output_file}')

###############################################################################
def get_tables():
    try:
        table_list = [line.rstrip('\n') for line in open(config['FILE']['TABLES'])]
    except:
        log.error('Error with file {}'.format(config['FILE']['TABLES']))
        sys.exit(1)

    return table_list

###############################################################################
def get_columns(table):
    myfile = config['FILE']['COLUMNS']
    all_columns = pandas.read_csv(myfile)
    columns = all_columns[all_columns['TABLE_NAME'].str.upper() == table]
    if columns.empty:
        log.warn(f'No columns for table {table} in {myfile}.')
    return columns

##############################################################################
def build_datatype(row):
    datatype = datatype_map(row['DATA_TYPE'].upper())
    to_int = lambda a: 0 if (np.isnan(a)) else int(a)
    
    if datatype in ('STRING'):
        length = to_int(row['CHARACTER_MAXIMUM_LENGTH'])
        out = f'{datatype}({length})'

    elif datatype in ('NUMBER','FLOAT','NUMERIC','DECIMAL'):    
        precision = to_int(row['NUMERIC_PRECISION'])
        scale = to_int(row['NUMERIC_SCALE'])
        out = f'{datatype} ({precision},{scale})'
    
    else:
        out = f'{datatype}'

    return out

###############################################################################
def get_pk_columns(table):
    myfile = config['FILE']['CONSTRAINTS']
    all_columns = pandas.read_csv(myfile)
    columns = all_columns[all_columns['TABLE_NAME'].str.upper() == table]
    pk_columns = columns[columns['CONSTRAINT_TYPE'].str.upper() == 'PRIMARY KEY']

    if pk_columns.empty:
        log.warn(f'No PK columns for table {table} in {myfile}.')

    return pk_columns

### TEMPLATE SPECIFIC #########################################################
###############################################################################
def build_stage(schema, table, src_schema):
    template_file = 'templates/stage_template.sql' 
    output_file = f'OBJECTS/{schema}_ETL/STAGES/STAGE_{table}.sql'
    contents = read_file(template_file).format(schema=schema, 
                                               table=table, 
                                               src_schema=src_schema)
    write_file(output_file, contents)

###############################################################################
def build_stream_json(schema, table, src_schema):
    template_file = 'templates/stream_json_template.sql' 
    output_file = f'OBJECTS/{schema}_ETL/STREAMS/{table}_JSON_STREAM.sql'
    contents = read_file(template_file).format(schema=schema, 
                                               table=table, 
                                               src_schema=src_schema)
    write_file(output_file, contents)

###############################################################################
def build_stream_raw(schema, table, src_schema):
    template_file = 'templates/stream_raw_template.sql' 
    output_file = f'OBJECTS/{schema}_ETL/STREAMS/{table}_STREAM.sql'
    contents = read_file(template_file).format(schema=schema, 
                                               table=table, 
                                               src_schema=src_schema)
    write_file(output_file, contents)

###############################################################################
def build_json_table(schema, table, source_name):
    template_file = 'templates/json_table_template.sql'
    output_file = f'OBJECTS/{schema}_ETL/TABLES/{table}_JSON/001_CREATE_TABLE.sql'
    contents = read_file(template_file).format(schema = schema, 
                                               table = table, 
                                               source_name = source_name)
    write_file(output_file, contents)

###############################################################################
def build_pipe(schema, table, src_schema):
    template_file='templates/pipe_template.sql' 
    output_file = f'OBJECTS/{schema}/PIPES/PIPE_{src_schema}_{table}.sql'
    contents = read_file(template_file).format(schema = schema, 
                                               table = table, 
                                               src_schema=src_schema)
    write_file(output_file, contents)

###############################################################################
def get_raw_tbl_pk_cols(table):
    col_list = ''
    cnt = 1
    pk_columns = get_pk_columns(table)
    for _,row in pk_columns.iterrows():
        if cnt > 1:
            col_list += ', '
        col_list += '"' + row['COLUMN_NAME'].upper() + '"'
        cnt += 1
    return col_list

###############################################################################
def get_full_view_pk_cols(table):
    col_list = ''
    cnt = 1
    pk_columns = get_pk_columns(table)
    for _,row in pk_columns.iterrows():
        if cnt > 1:
            col_list += ', '
        col_list += 'JSON:' + '"'+row['COLUMN_NAME'].upper() +'"'
        cnt += 1
    return col_list

 ###############################################################################
def get_raw_vip_tbl_column_data(table):
    columns = get_columns(table)
    coldata = 'BI_KEY                             NUMBER AUTOINCREMENT START 1 INCREMENT 1,\n'

    for _, row in columns.iterrows():
        colname = row['COLUMN_NAME'].upper()
        data_type = datatype_map(row['DATA_TYPE'].upper())
        data_type = build_datatype(row)
        col_dt  =  f'  \"{colname}\"'
        coldata += f'  {col_dt:45}{data_type},\n'

    coldata += '  SOURCE_ID                         STRING,\n'
    coldata += '  BI_CREATED_DATETIME               TIMESTAMP_TZ(9) DEFAULT CONVERT_TIMEZONE(\'UTC\', CAST(CURRENT_TIMESTAMP() AS TIMESTAMP_TZ(9))),\n'
    coldata += '  BI_CREATED_BY                     STRING DEFAULT \'ADF_PIPELINE\',\n'
    coldata += f'  CONSTRAINT                        PK_BI_KEY_{table} PRIMARY KEY (BI_KEY)\n'

    return(coldata)   
###############################################################################
def get_raw_tbl_column_data(table):
    columns = get_columns(table)
    coldata = 'BI_KEY                             NUMBER AUTOINCREMENT START 1 INCREMENT 1,\n'

    for _, row in columns.iterrows():
        colname = row['COLUMN_NAME'].upper()
        data_type = datatype_map(row['DATA_TYPE'].upper())
        data_type = build_datatype(row)
        col_dt  =  f'  \"{colname}\"'
        coldata += f'  {col_dt:45}{data_type},\n'

    coldata += '  BI_CREATED_DATETIME               TIMESTAMP_TZ(9) DEFAULT CONVERT_TIMEZONE(\'UTC\', CAST(CURRENT_TIMESTAMP() AS TIMESTAMP_TZ(9))),\n'
    coldata += '  BI_CREATED_BY                     STRING DEFAULT \'ADF_PIPELINE\',\n'
    coldata += f'  CONSTRAINT                        PK_BI_KEY_{table} PRIMARY KEY (BI_KEY)\n'

    return(coldata)

###############################################################################
def get_raw_vip_view_column_data(table):
    columns = get_columns(table)
    pk_col_list = get_raw_tbl_pk_cols(table)
    coldata = f'  BI_KEY,\n'

    for _, row in columns.iterrows():
        colname = row['COLUMN_NAME'].upper()
        col_dt = f'\"{colname}\"'
        coldata += f'{col_dt},\n'

    coldata += '  SOURCE_ID,\n'
    coldata += f'  ROW_NUMBER() OVER (PARTITION BY {pk_col_list}\n'
    coldata += '       ORDER BY BI_CREATED_DATETIME DESC)            AS BI_ROW_NUMBER,\n'
    coldata += '  BI_CREATED_DATETIME,\n'
    coldata += '  BI_CREATED_BY\n'

    return(coldata)
###############################################################################
def get_raw_view_column_data(table):
    columns = get_columns(table)
    pk_col_list = get_raw_tbl_pk_cols(table)
    coldata = f'  BI_KEY,\n'

    for _, row in columns.iterrows():
        colname = row['COLUMN_NAME'].upper()
        col_dt = f'\"{colname}\"'
        coldata += f'{col_dt},\n'

    coldata += f'  ROW_NUMBER() OVER (PARTITION BY {pk_col_list}\n'
    coldata += '       ORDER BY BI_CREATED_DATETIME DESC)            AS BI_ROW_NUMBER,\n'
    coldata += '  BI_CREATED_DATETIME,\n'
    coldata += '  BI_CREATED_BY\n'

    return(coldata)
###############################################################################
def get_full_view_column_data(table):
    columns = get_columns(table)
    pk_col_list = get_full_view_pk_cols(table)
    coldata = f'  BI_KEY,\n'

    for _, row in columns.iterrows():
        colname = row['COLUMN_NAME']
        data_type = datatype_map(row['DATA_TYPE'].upper())
        data_type = build_datatype(row)
        col_dt = f'\"{colname}\"::{data_type}'
        coldata += f'  JSON:{col_dt:45} AS \"{colname}\",\n'

    coldata += f'  ROW_NUMBER() OVER (PARTITION BY {pk_col_list}\n'
    coldata += '       ORDER BY BI_CREATED_DATETIME DESC)            AS BI_ROW_NUMBER,\n'
    coldata += '  BLOB_FILE_NAME,\n'
    coldata += '  CONVERT_TIMEZONE(\'UTC\',BI_CREATED_DATETIME)        AS BI_CREATED_DATETIME,\n'
    coldata += '  BI_CREATED_BY\n'

    return(coldata)

###############################################################################
def build_raw_vip_tbl(schema, table):
    template_file='templates/raw_table_template.sql'
    output_file = f'OBJECTS/{schema}_ETL/TABLES/{table}/001_CREATE_TABLE.sql'
    coldata = get_raw_vip_tbl_column_data(table) 
    contents = read_file(template_file).format(schema = schema, 
                                               table = table, 
                                               column_data = coldata)
    write_file(output_file, contents)
###############################################################################
def build_raw_tbl(schema, table):
    template_file='templates/raw_table_template.sql'
    output_file = f'OBJECTS/{schema}_ETL/TABLES/{table}/001_CREATE_TABLE.sql'
    coldata = get_raw_tbl_column_data(table) 
    contents = read_file(template_file).format(schema = schema, 
                                               table = table, 
                                               column_data = coldata)
    write_file(output_file, contents)

###############################################################################
def build_raw_vip_view(schema, table):
    template_file='templates/raw_view_template.sql'
    output_file = f'OBJECTS/{schema}/VIEWS/{table}.sql'
    coldata = get_raw_vip_view_column_data(table) 
    contents = read_file(template_file).format(schema = schema, 
                                               table = table, 
                                               column_data = coldata)
    write_file(output_file, contents)  
###############################################################################
def build_raw_view(schema, table):
    template_file='templates/raw_view_template.sql'
    output_file = f'OBJECTS/{schema}/VIEWS/{table}.sql'
    coldata = get_raw_view_column_data(table) 
    contents = read_file(template_file).format(schema = schema, 
                                               table = table, 
                                               column_data = coldata)
    write_file(output_file, contents)    
###############################################################################
def build_jparse_view(schema, table, src_schema):
    template_file='templates/full_view_template.sql'
    output_file = f'OBJECTS/{schema}/VIEWS/{table}_JPARSE.sql'
    coldata = get_full_view_column_data(table) 
    contents = read_file(template_file).format(schema = schema, 
                                               table = table, 
                                               src_schema = src_schema,
                                               column_data = coldata)
    write_file(output_file, contents)

###############################################################################
def get_final_view_column_data(table):
    columns = get_columns(table)
    pk_col_list = get_full_view_pk_cols(table)
    coldata = ''

    for _, row in columns.iterrows():
        colname = row['COLUMN_NAME'].upper()
        coldata += f'  {colname:45},\n'

    coldata += '  BI_CREATED_DATETIME,\n'
    coldata += '  BI_CREATED_BY\n'

    return(coldata)

###############################################################################
def build_final_view(schema, table, src_schema):
    template_file='templates/final_view_template.sql'
    output_file = f'OBJECTS/{schema}/VIEWS/VW_{src_schema}_{table}.sql'
    coldata = get_final_view_column_data(table) 
    contents = read_file(template_file).format(schema = schema, 
                                               table = table, 
                                               src_schema = src_schema,
                                               column_data = coldata)
    write_file(output_file, contents)

##############################################################################
def get_dm_column_data(table, target_type):
    coldata = ''
    columns = get_columns(table)
    #pk_col_list = get_pk_col_list(table)
 
    for _, row in columns.iterrows():
        colname = row['COLUMN_NAME'].upper()
        
        if target_type == 'TABLE':
            data_type = datatype_map(row['DATA_TYPE'].upper())
            data_type = build_datatype(row)
            coldata += f'  {colname:45} {data_type},\n'
        elif target_type == 'VIEW':
            coldata += f'  {colname:45},\n'
        else:
            log.error('invalid target_type')

    coldata = coldata[:-2] #remove final comma

    return(coldata)

###############################################################################
def build_dm_table (schema, table):
    template='templates/dm_table_template.sql'
    outfile = f'OBJECTS/{schema}/TABLE/{schema}_{table}.sql'
    column_data = get_dm_column_data(table, 'TABLE')
    contents = read_file(template).format(schema=schema,
                                          table=table,
                                          column_data=column_data)
    write_file(outfile, contents)

###############################################################################
def build_dm_view (view_schema, table_schema, table,raw_schema):
    template='templates/dm_view_template.sql'
    outfile = f'OBJECTS/{view_schema}/VIEW/{table}.sql'
    column_data = get_dm_column_data(table, 'VIEW')
    contents = read_file(template).format(view_schema=view_schema,
                                          table_schema=table_schema,
                                          table=table,
                                          column_data=column_data,
                                          raw_schema = raw_schema)
    write_file(outfile, contents)

###############################################################################
def main():
    table_list = get_tables()
 
    for table in table_list:
        log.debug(f'processing {table}')

        if config['SWITCH']['PROCESS_RAW']: 
            source_name = config['SOURCE']['SYS_NAME']
            src_schema = config['SOURCE']['SCHEMA']
            tgt_schema = config['TARGET']['RAW_SCHEMA_PREFIX']
            raw_tgt_schema = tgt_schema
            #build_stage(raw_tgt_schema, table, src_schema)
            build_json_table(raw_tgt_schema, table, source_name)
            #build_stream_json(raw_tgt_schema, table, src_schema)
            #build_stream_raw(raw_tgt_schema, table, src_schema)
            #build_raw_tbl(raw_tgt_schema, table)
            #build_raw_view(raw_tgt_schema, table)
            #build_raw_vip_tbl(raw_tgt_schema, table)
            #build_raw_vip_view(raw_tgt_schema, table)
            #build_pipe(raw_tgt_schema, table, src_schema)
            build_jparse_view(raw_tgt_schema, table, src_schema)
            #build_final_view(tgt_schema, table, src_schema)

        if config['SWITCH']['PROCESS_DM']:
            tbl_schema = config['TARGET']['DATAMART_TABLE_SCHEMA']
            #view_schema = config['TARGET']['DATAMART_VIEW_SCHEMA']
            #raw_schema = config['TARGET']['RAW_SCHEMA_PREFIX']
            #build_dm_table(tbl_schema, table)
            #build_dm_view(view_schema, tbl_schema, table,raw_schema)

#------------------------------------------------------------------------------
if __name__ == "__main__":
    main()
