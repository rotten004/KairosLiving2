#!python

import logging
import os, sys
from datetime import datetime
from build import config

log = logging.getLogger()

OBJECTS = 'objects'
ACCOUNT = 'account'

acct_deploy_file = config['OS_PATH']['ACCT_DEPLOY_FILE']
db_deploy_file = config['OS_PATH']['DB_DEPLOY_FILE']
db_areas = config['ARTIFACT']['DB_AREAS']

###############################################################################
def get_scripts(sql_file, script_type, contents):
    '''parses out the change and rollback components from an individual file'''

    SYSADMIN_DIRS = config['ARTIFACT']['SYSADMIN_DIRS']

    #validations
    change_comment = '/*CHANGE*/'
    change_comment_length = len(change_comment) + 1
    if contents.find(change_comment) < 0 :
        log.error(f'The script did not contain the comment: {change_comment}')
        raise('error')

    rollback_comment = '/*ROLLBACK*/'
    rollback_comment_length = len(rollback_comment) + 1
    if contents.find(rollback_comment) < 0 :
        log.error(f'The script did not contain the comment: {rollback_comment}')
        raise('error')

    change_content = '\n--' + sql_file
    rollback_content = '\n--' + sql_file

    if script_type == ACCOUNT:
        if any([i in sql_file for i in SYSADMIN_DIRS]):
            change_content += '\nUSE ROLE SYSADMIN;'
            rollback_content  += '\nUSE ROLE SYSADMIN;'
        else:
            change_content += '\nUSE ROLE ACCOUNTADMIN;'
            rollback_content += '\nUSE ROLE ACCOUNTADMIN;'

    # append contents to change
    change_content += '\n' + contents[contents.find(change_comment)+change_comment_length:contents.find(rollback_comment)-1]

    # append contents to rollback
    rollback_content += '\n' + contents[contents.find(rollback_comment) + rollback_comment_length:]
    ###TODO: Legacy code used a stored procedure for rollback instead.  Look into it.

    log.debug('--------CHANGE--------')
    log.debug(change_content)
    log.debug('--------ROLLBACK--------')
    log.debug(rollback_content)
    return change_content, rollback_content

###############################################################################
def generate_artifacts(script_type, envt=None):
    '''Build overall change and rollback scripts by looping through the entries
    in the build manifest and accessing the files.'''

    root = config['OS_PATH']['ROOT_DIR']
    output_dir = config['OS_PATH']['BUILD_OUTPUT_DIR']
    change_file = os.path.join(output_dir,config['OS_PATH']['CHANGE_FILE'])
    rollback_file = os.path.join(output_dir,config['OS_PATH']['ROLLBACK_FILE'])
    ACCT_DIRS = config['ARTIFACT']['ACCT_DIRS']
    #DB_DIRS = config['ARTIFACT']['DB_DIRS']
    DB_DIRS = [ area['REPO_DIR'] for area in db_areas ]

    change_script = ''
    rollback_script = ''

    os.chdir(root)

    if script_type == OBJECTS:
        deploy_file = db_deploy_file
    elif script_type == ACCOUNT:
        deploy_file = acct_deploy_file
        log.info(f'deploy_file={deploy_file}')
    else:
        log.err('Incorrect type passed to generate artifacts')
        sys.exit(1)

    changes_cnt = 0
    current_database = ''

    try:
        with open(deploy_file) as lines:
            for raw_line in lines:
                line = raw_line.strip()
                if line[:1] in ('#','--'):  #drop lines that are commented out
                    continue
                if line in os.linesep:      #drop blank lines
                    continue
                if line == 'null-build' :
                    change_script = "SELECT 'THIS IS A NULL BUILD' FROM DUAL"
                    rollback_script = "SELECT 'THIS IS A NULL BUILD' FROM DUAL"
                    changes_cnt += 1

                else:   # actual entry in the deployment_file
                    sql_file = line
                    log.info(f'sql_file={sql_file}')

                    #confirm that we only have the right kind of files in each deployment file
                    if script_type == ACCOUNT:
                        if any([i in sql_file for i in DB_DIRS]):
                            log.error(f'This entry belongs in {db_deploy_file}: {sql_file}')
                            sys.exit(1)
                    elif script_type == OBJECTS:
                        if any([i in sql_file for i in ACCT_DIRS]):
                            log.error(f'This entry belongs in {acct_deploy_file}: {sql_file}')
                            sys.exit(1)

                    rollback_db = ''
                    #switch to the correct database
                    for area in db_areas:
                        if area['REPO_DIR'] in sql_file: #check if something like 'database/DISCOVERY' is part of the filename
                            database = area['DB'][envt]
                            use_database = f'\n--Switch Database \nUSE DATABASE {database};\n'
                            rollback_db = use_database
                            if database != current_database:
                                change_script += use_database
                                current_database = database

                    # process the file
                    try:    
                        with open(sql_file) as file:

                            # valid entry in the deployment file
                            contents = file.read()
                            changes, rollbacks = get_scripts(sql_file, script_type, contents)
                            change_script += changes
                            rollback_script = rollback_db + rollbacks + rollback_script
                            changes_cnt += 1

                    except FileNotFoundError:
                        log.error(f'Could not find file {sql_file}')
                        sys.exit(1)

    except FileNotFoundError:
        log.error(f'Could not find file {deploy_file}')
        sys.exit(1)

    if changes_cnt == 0:
        log.warn('No changes to process')
        sys.exit(0)

    # write files
    if not os.path.exists(output_dir):
        os.makedirs(output_dir)

    with open(change_file,'w') as f: 
       f.write(change_script)
                
    with open(rollback_file,'w') as f:
       f.write(rollback_script)
    
###############################################################################
def get_temp_db_name():
    # ideally add the branch name
    timestamp = f'{datetime.now():%Y_%m_%d_%H_%M_%S}'
    name = 'cicd_build_'+timestamp
    return name
