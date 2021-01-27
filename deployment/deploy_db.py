#!/Users/jharmann/miniconda3/envs/kairos/bin/python

import logging, sys
from build import snowflake, artifacts, config

log = logging.getLogger()

###############################################################################
def accept_process():
    sys.stdout.write('Deploy [C]hanges or [R]ollback (default is C)? ')
    choice = input().upper()
    if choice in ('','C'):
        process = 'Change'
    elif choice == 'R':
        process = 'Rollback'
    else:
        log.error('Invalid Input: must choose C or R')
        sys.exit(1)

    return process

###############################################################################
def accept_proceed(process):
    sys.stdout.write(f'Continue with deploying {process} (Y/n)? ')
    choice = input().upper()
    if choice in ('','Y'):
        proceed = True
    elif choice == 'N':
        proceed = False
    else:       
        log.error('Invalid Input: must choose Y or N')
        sys.exit(1)

    return proceed

###############################################################################
def accept_environment():
    sys.stdout.write(f'Deploy to [D]ev, [U]AT, or [P]rod (default is D)?')
    choice = input().upper()
    if choice in ('', 'D'):
        envt = config['SNOWFLAKE']['DEV_DB']
    elif choice == 'U':
        envt = config['SNOWFLAKE']['UAT_DB']
    elif choice == 'P':
        envt = config['SNOWFLAKE']['PRD_DB']
    else:
        log.error('Invalid Input: must choose D, U, or P')
        sys.exit(1)
    
    return envt

###############################################################################
def main():

    process = accept_process()  # Change or Rollback
    envt = accept_environment() # Dev, UAT, or Prod

    # build artifacts
    artifacts.generate_artifacts('objects')

    # test deployment
    snowflake.test_deployment(db_to_clone=envt)

    proceed = accept_proceed(process)   #Continue: True or False

    if proceed and process == 'Change':
        # run deployment
        log.info(f'Deploying {process} to {envt}')
        snowflake.deploy_script(script=change_script, target_db=envt)
    elif proceed and process == 'Rollback':
        # run rollback
        log.info(f'Deploying {process} to {envt}')
        snowflake.deploy_script(script=rollback_script, target_db=envt)
    else:
        log.info('no changes made to database')

###############################################################################
if __name__ == "__main__":
    main()