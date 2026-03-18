/*CHANGE*/ 
TRUNCATE RAW_FIVE9_ETL.PIPELINE_FILE_CONFIG;

INSERT INTO RAW_FIVE9_ETL.PIPELINE_FILE_CONFIG (
    FILE_PATTERN, 
    TARGET_SCHEMA,
    TARGET_TABLE, 
    IS_ACTIVE
    )
VALUES
('Agent_Daily_State_Summary_Yesterday', 'RAW_FIVE9_ETL', 'AGENT_DAILY_STATE_SUMMARY_YESTERDAY', 1),
('Agents_Information',                  'RAW_FIVE9_ETL', 'AGENTS_INFORMATION',                  1),
('Agent_Occupancy_-_New',               'RAW_FIVE9_ETL', 'AGENTS_INFORMATION',                  1),
('Call_Log-Yesterday-mostfields',       'RAW_FIVE9_ETL', 'CALL_LOG_YESTERDAY_MOST_FIELDS',      1),
('Digital_Channel_Log_Yesterday',       'RAW_FIVE9_ETL', 'DIGITAL_CHANNEL_LOG_YESTERDAY',       1),
('ACD_Queue_-_New',                     'RAW_FIVE9_ETL', 'ACD_QUEUE',                           1),
('Call_Segment_-_New',                  'RAW_FIVE9_ETL', 'CALL_SEGMENT',                        1),
('Agent_Productivity_New',              'RAW_FIVE9_ETL', 'AGENT_PRODUCTIVITY',                  1),
('Call_Log_Export_New',                 'RAW_FIVE9_ETL', 'CALL_LOG_EXPORT',                     1);

/*ROLLBACK*/
