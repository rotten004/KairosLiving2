import yaml
import os
import sys
import logging



# Set the trans.config variable for use in other packages
try:
    configfile = os.path.join(os.path.dirname(__file__),'../config/config.yaml')
    with open(configfile) as f:
        config = yaml.safe_load(f.read())
except:
    print('Cannot load config file')
    sys.exit(1)
    
try:
    import logging.config
    logfile = os.path.join(os.path.dirname(__file__),'../config/logging.yaml')
    with open(logfile) as f:
        log_cfg = yaml.safe_load(f.read())
    logging.config.dictConfig(log_cfg)
except:
    print('Cannot initiate logger')
    sys.exit(1)

log = logging.getLogger()

