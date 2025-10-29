#!python
###############################################################################
import logging, os, sys
import snowflake.connector
from build import config
from build import artifacts

log = logging.getLogger()

from cryptography.hazmat.backends import default_backend
from cryptography.hazmat.primitives import serialization
 
###############################################################################
def get_conn(database, account = None, user = None, private_key = None, role = None, warehouse = None):

    print("PRIVATE_KEY first:", private_key)
    # Fix escaped newlines if the key came from Azure Key Vault
    if "\\n" in private_key:
        private_key = private_key.replace("\\n", "\n")

    private_key_obj = serialization.load_pem_private_key(
        private_key.encode(),
        password=None,
        backend=default_backend()
    )
    
    # Convert to DER (binary) PKCS8 format
    private_key_bytes = private_key_obj.private_bytes(
        encoding=serialization.Encoding.DER,
        format=serialization.PrivateFormat.PKCS8,
        encryption_algorithm=serialization.NoEncryption()
    )

    kwargs = {'database': database}

    if account:
        kwargs['account'] = account
    elif config['SNOWFLAKE']['ACCOUNT']:
        kwargs['account'] = config['SNOWFLAKE']['ACCOUNT']
    else:
        log.error('snowflake account must be provided')
        sys.exit(1)
    
    if user and private_key: 
        kwargs['user'] = user
        kwargs['private_key'] = private_key_bytes
        kwargs['authenticator']= 'SNOWFLAKE_JWT'
        print("PRIVATE_KEY IF:", private_key)
    elif config['SNOWFLAKE']['USER'] and config['SNOWFLAKE']['PRIVATE_KEY']:
        kwargs['user'] = config['SNOWFLAKE']['USER']
        kwargs['private_key'] = config['SNOWFLAKE']['PRIVATE_KEY']
        print("PRIVATE_KEY ELSEIF:", config['SNOWFLAKE']['PRIVATE_KEY'])
    else:
        log.error('snowflake username and password must be provided')
        sys.exit(1)
    
    if role:
        kwargs['role'] = role
    #elif config['SNOWFLAKE']['ROLE']:
    #    kwargs['role'] = config['SNOWFLAKE']['ROLE']
    
    if warehouse:
        kwargs['warehouse'] = warehouse
    elif config['SNOWFLAKE']['WAREHOUSE']:
        kwargs['warehouse'] = config['SNOWFLAKE']['WAREHOUSE']

    conn = snowflake.connector.connect(**kwargs)
    return conn

###############################################################################
def _execute_string(conn, script):
    try:
        conn.execute_string(script)
    except:
        log.error(f'failed running script')
        raise 

###############################################################################
def clone_db(conn, src_db, new_db=None):
    if not new_db:
        new_db = artifacts.get_temp_db_name()
    #ensure there is no sql injection
    _execute_string(conn, f'CREATE OR REPLACE DATABASE {new_db} CLONE {src_db};')

###############################################################################
def drop_db(conn, db):
    #ensure there is no sql injection
    _execute_string(conn,f'DROP DATABASE IF EXISTS {db};')

###############################################################################
def run_db_script(conn, db, script):
    #ensure there is no sql injection
    _execute_string(conn, f'USE DATABASE {db};')
    _execute_string(conn, script)

###############################################################################
def run_db_file(conn, db, file):
    script = read_file(file)
    #ensure there is no sql injection
    _execute_string(conn, f'USE DATABASE {db};')
    _execute_string(conn, script)

###############################################################################
def read_file(input_file):
    try:
        with open(input_file) as file:
            script = file.read()
    except FileNotFoundError:
        log.error(f'Could not find file {input_file}')
        sys.exit(1)
    
    return script

###############################################################################
def get_artifacts():
    output_dir = config['OS_PATH']['BUILD_OUTPUT_DIR']
    change_file = os.path.join(output_dir,config['OS_PATH']['CHANGE_FILE'])
    rollback_file = os.path.join(output_dir,config['OS_PATH']['ROLLBACK_FILE'])

    try:
        with open(change_file) as file:
            change_script = file.read()
    except FileNotFoundError:
        log.error(f'Could not find file {change_file}')
        sys.exit(1)

    try:
        with open(rollback_file) as file:
            rollback_script = file.read()
    except FileNotFoundError:
        log.error(f'Could not find file {rollback_file}')
        sys.exit(1)

    return change_script, rollback_script

###############################################################################
def test_deployment(db_to_clone):
    temp_db = artifacts.get_temp_db_name()
    change_script, rollback_script = get_artifacts()

    log.info(f'Testing deployment by cloning {db_to_clone} into {temp_db} and running scripts')    
    with get_conn(db_to_clone) as conn:
        log.info(f'Creating DB {temp_db}')
        clone_db(conn, src_db=db_to_clone, new_db=temp_db)         # clone database
        log.info('Deploying Changes')
        run_db_script(conn, db=temp_db, script=change_script)       # deploy changes
        log.info('Deploying Rollback')
        run_db_script(conn, db=temp_db, script=rollback_script)     # run rollback
        log.info('Deploying Changes again (make sure rollback worked)')
        run_db_script(conn, db=temp_db, script=change_script)       # deploy changes again
        log.info(f'Dropping database {temp_db}')
        drop_db(conn, temp_db)                                      # drop database

###############################################################################
def deploy_script(script, target_db):
  
    with get_conn(target_db) as conn:
        run_db_script(conn, db=target_db, script=script)
