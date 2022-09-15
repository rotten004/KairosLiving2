/*CHANGE*/
DELETE FROM DM.DATA_DICTIONARY WHERE UPPER(MEASURE_FILTER_CATEGORY) = 'WORK ORDERS';

INSERT INTO DM.DATA_DICTIONARY(MEASURE_FILTER_CATEGORY, MEASURE_FILTER_TYPE, MEASURE_FILTER_NAME, MEASURE_FILTER_TABLE, MEASURE_FILTER_DEFINITION) 
SELECT Column1 AS MEASURE_FILTER_CATEGORY
     , Column2 AS MEASURE_FILTER_TYPE
     , Column3 AS MEASURE_FILTER_NAME
     , Column4 AS MEASURE_FILTER_TABLE
     , Column5 AS MEASURE_FILTER_DEFINITION 
FROM VALUES 
 ('Work Orders','Measure','% of Closed WO\'s Over $500',            'Work Orders','Percent of closed work orders that have a total spend > $500. Closed work orders that do not have an invoice spend are excluded.')
,('Work Orders','Measure','Average Construction Capacity',          'Vendor',     'The assumed capacity for Construction work orders as entered on the Vendor\'s page')
,('Work Orders','Measure','Average Maintenance Capacity',           'Vendor',     'The assumed capacity for Maintenance work orders as entered on the Vendor\'s page')
,('Work Orders','Measure','Closed WO Spend (Average)',              'Work Orders','The average spend on closed work orders, as measured by the total invoice amount on the work order.')
,('Work Orders','Measure','Closed WO Spend (Total)',                'Work Orders','The total spend on closed work orders, as measured by the total invoice amount on the work order.')
,('Work Orders','Measure','Days Open',                              'Work Orders','The average number of days work orders have been open')
,('Work Orders','Measure','Days to Approved Bid (Average)',         'Work Orders','Total days spent in the following statuses:\n- bid submitted\n- pending acceptance\n- pending bid\n- pending revised\n- revisions needed')
,('Work Orders','Measure','Days to Assign (Average)',               'Work Orders','Total days spent in the following statuses:\n- call\n- web')
,('Work Orders','Measure','Days to Complete (Average)',             'Work Orders','Total days to complete a work order, measured by the days between work order created date and work order work completed date.')
,('Work Orders','Measure','Days to Schedule (Average)',             'Work Orders','Total time spent in the "assigned" status.')
,('Work Orders','Measure','Days With Vendor  (Average)',            'Work Orders','The days to complete less any days to approved bid, days to assign and days to schedule.')
,('Work Orders','Measure','Properties Owned',                       'Work Orders','The number of Kairos-owned properties.')
,('Work Orders','Measure','Share of Total Closed WO Spend',         'Work Orders','A vendor\'s work order invoice amount percent of the total work order invoice amount')
,('Work Orders','Measure','Time Spent on Work Order',               'Work Orders','The time spent on a work order. When the work order is completed the value will be the completed_date - created_date. Otherwise it will be difference between the max evaluation date and the work order created date')
,('Work Orders','Measure','Vendor Construction Capacity Utility %', 'Work Orders','Vendor\'s construction work orders percent of their construction capacity. Note: there are a number of vendors who are working on more work orders than their specified capacity, or have no open work orders at all. Their utility percent will be greater than 100% or "infinity", respectively.')
,('Work Orders','Measure','Vendor Maintenance Capacity Utility %',  'Work Orders','A vendor\'s construction work orders percent of their maintenance capacity. Note: there are a number of vendors who are working on more work orders than their specified capacity, or have no open work orders at all. Their utility percent will be greater than 100% or "infinity", respectively.')
,('Work Orders','Measure','Vendor WO Between $450 - $499 Count',    'Work Orders','Count of work orders with invoice header amount between $450-$499')
,('Work Orders','Measure','WO Completed %',                         'Work Orders','Count of all work orders completed during the evaluation date range over the count of all work orders open at the starting evaluation date.')
,('Work Orders','Measure','WO Completed % - Adjusted',              'Work Orders','Count of all work orders completed during the evaluation date range over the count of A) all work orders open at the starting evaluation date and B) additional work orders created during the evaluation date range.')
,('Work Orders','Measure','WO Count (Canceled)',                    'Work Orders','Count of all work orders canceled during the evaluation date range.')
,('Work Orders','Measure','WO Count (Closed)',                      'Work Orders','Count of all work orders closed during the evaluation date range.')
,('Work Orders','Measure','WO Count (Completed)',                   'Work Orders','Count of all work orders completed during the evaluation date range.')
,('Work Orders','Measure','WO Count (Created)',                     'Work Orders','Count of all work orders created during the evaluation date range.')
,('Work Orders','Measure','WO Count (Open)',                        'Work Orders','Count of all work orders open at any given evaluation date. Measured by taking any created work orders to date less any canceled work orders to date less any completed work orders to date.')
,('Work Orders','Filter','Work Order Status Class',                 'Work Orders','A work order status grouping taken from KL_WO_STATUS_MAP.KL_STATUS_CLASS')
,('Work Orders','Filter','Work Order Status Simple',                'Work Orders','The status of a work order bucketed as either "open", "closed", or "canceled"')
,('Work Orders','Filter','Work Order Status Yardi',                 'Work Orders','The granular status of a work order (from Yardi)')
,('Work Orders','Filter','Work Order Priority Class',               'Work Orders','Used to distingish between Make Ready, Recall, Standard and Warranty work orders.')
,('Work Orders','Filter','Work Order Priority Simple',              'Work Orders','The categorization of those priorities from taken from KL_WO_PRIORITY_MAP.KL_PRIORITY')
,('Work Orders','Filter','Work Order Priority Yardi',               'Work Orders','The priority of a work order (from Yardi)')
,('Work Orders','Filter','Work Order Team',                         'Work Orders','Used to distingish between Construction, Credit Request, GM, Home Services and Inspection work orders.')
,('Work Orders','Filter','Work Order Team Groups',                  'Work Orders','Used to distingish between Construction and Maintenance work orders.')
;

/*ROLLBACK*/
SELECT 1;