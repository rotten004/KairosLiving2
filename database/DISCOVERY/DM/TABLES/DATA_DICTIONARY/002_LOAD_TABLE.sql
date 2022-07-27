/*CHANGE*/
TRUNCATE TABLE DM.DATA_DICTIONARY;

INSERT OVERWRITE INTO DM.DATA_DICTIONARY(MEASURE_FILTER_TYPE, MEASURE_FILTER_NAME,MEASURE_FILTER_TABLE,MEASURE_FILTER_DEFINITION) 
SELECT Column1 AS MEASURE_FILTER_TYPE, Column2 AS MEASURE_FILTER_NAME, Column3 AS MEASURE_FILTER_TABLE, Column4 AS MEASURE_FILTER_DEFINITION 
FROM VALUES 
 ('Measure','% of Closed WO\'s Over $500',            'Work Orders','Percent of closed work orders that have a total spend >= $500. Closed work orders that do not have an invoice spend are excluded.')
,('Measure','Days to Approved Bid (Average)',         'Work Orders','Total days spent in the following statuses:\n- bid submitted\n- pending acceptance\n- pending bid\n- pending revised\n- revisions needed\nA work order needs a non-null value in the WOHistory for at least one of these statuses for it to be counted in the average')
,('Measure','Days to Assign (Average)',               'Work Orders','Total days spent in the following statuses:\n- call\n- web')
,('Measure','Days to Schedule (Average)',             'Work Orders','Total time spent in the "assigned" status.')
,('Measure','Days to Complete (Average)',             'Work Orders','Total days to complete a work order, measured by the days between work order created date and work order work completed date.')
,('Measure','Days With Vendor  (Average)',            'Work Orders','The days to complete less any days to approved bid, days to assign and days to schedule.')
,('Measure','Closed WO Spend (Average)',              'Work Orders','The average spend on closed work orders, as measured by the total invoice amount on the work order.')
,('Measure','Closed WO Spend (Total)',                'Work Orders','The total spend on closed work orders, as measured by the total invoice amount on the work order.')
,('Measure','WO Count (Monthly Completed)',           'Work Orders','Count of completed work orders that are completed at the end of every month')
,('Measure','WO Count (Canceled)',                    'Work Orders','Count of all work orders canceled during the evaluation date range.')
,('Measure','WO Count (Created)',                     'Work Orders','Count of all work orders created during the evaluation date range.')
,('Measure','WO Count (Completed)',                   'Work Orders','Count of all work orders completed during the evaluation date range.')
,('Measure','WO Count (Closed)',                      'Work Orders','Count of all work orders closed during the evaluation date range.')
,('Measure','WO Count (Open)',                        'Work Orders','Count of all work orders open at any given evaluation date. Measured by taking any created work orders to date less any canceled work orders to date less any completed work orders to date.')
,('Measure','WO Spend (Total)',                       'Work Orders','The average spend on all work orders, as measured by the total invoice amount on the work order. Note: most work orders will not have a confirmed invoice amount until they are moved to "closed" status.')
,('Measure','Vendor Construction Capacity Utility %', 'Work Orders','Vendor\'s construction work orders percent of their construction capacity. Note: there are a number of vendors who are working on more work orders than their specified capacity, or have no open work orders at all. The utility percent will be greater than 100% or "infinity", respectively.')
,('Measure','Vendor Maintenance Capacity Utility %',  'Work Orders','Vendor\'s construction work orders percent of their maintenance capacity. Note: there are a number of vendors who are working on more work orders than their specified capacity, or have no open work orders at all. The utility percent will be greater than 100% or "infinity", respectively.')
,('Measure','Share of Total Spend',                   'Work Orders','A vendors work order invoice amount percent of the total work order invoice amount')
,('Measure','Vendor WO Between $450 - $499 Count',    'Work Orders','Count of work orders with invoice header amount between $450-$499')
,('Measure','Work Order Completed %',                 'Work Orders','Count of all work orders completed during the evaluation date range over the count of all work orders open at the starting evaluation date.')
,('Measure','Work Order Completed % - Adjusted',      'Work Orders','Count of all work orders completed during the evaluation date range over the count of A) all work orders open at the starting evaluation date and B) additional work orders created during the evaluation date range.')
,('Measure','Average Construction Capacity',          'Vendor','')
,('Measure','Average Maintenance Capacity',           'Vendor','')
,('Filter', 'Work Order Priority Class',              'Work Orders','Used to distingish between Make Ready, Recall, Standard and Warranty work orders.')
,('Filter', 'Work Order Team Groups',                 'Work Orders','Used to distingish between Construction and Maintenance work orders.')
,('Filter', 'Work Order Team',                        'Work Orders','Used to distingish between Construction, Credit Request, GM, Home Services and Inspection work orders.')
;

/*ROLLBACK*/
TRUNCATE TABLE DM.DATA_DICTIONARY;