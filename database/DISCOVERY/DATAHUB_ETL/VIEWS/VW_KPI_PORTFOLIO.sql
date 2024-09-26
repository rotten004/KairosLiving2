/*CHANGE*/

CREATE OR REPLACE VIEW DATAHUB_ETL.VW_KPI_PORTFOLIO AS
SELECT 'Units Owned' as kpi_name
	,u1.data_point
	,u1.period
	,u1.data_point_description
	,u1.report_url as link
	,u1.target_data_point
FROM DATAHUB_ETL.VW_KPI_COMPANY AS u1
WHERE u1.kpi = 'HOMES_UNDER_MANAGEMENT'

UNION

SELECT 'Physical Occupancy' as kpi_name
	,u1.data_point
	,u1.period
	,u1.data_point_description
	,u1.report_url as link
	,u1.target_data_point
FROM DATAHUB_ETL.VW_KPI_COMPANY AS u1
WHERE u1.kpi = 'OCCUPANCY_PERCENT'

UNION

SELECT 'Acquisitions Per Month' as kpi_name
	,u1.data_point
	,u1.period
	,u1.data_point_description
	,u1.report_url as link
	,u1.target_data_point
FROM DATAHUB_ETL.VW_KPI_COMPANY AS u1
WHERE u1.kpi = 'NUMBER_OF_UNITS_ACQUIRED_PER_MONTH'

UNION

SELECT 'Average Purchase Price' as kpi_name
	,PURCHASE_PRICE as data_point
	,TO_DATE(CONCAT(LEFT(ACQUISITION_DATE, 7), '-01')) AS period
	,d.DESCRIPTION as data_point_description
	,d.REPORT_URL as link
	,d.KPI_TARGET as target_data_point
FROM DATAHUB.PROPERTY
CROSS JOIN (
	SELECT DESCRIPTION
		,KPI_TARGET
		,REPORT_URL
	FROM DATAHUB.DATA_DICTIONARY
	WHERE TABLE_NAME = 'PROPERTY'
		AND FIELD_NAME = 'PURCHASE_PRICE'
	) d

UNION

SELECT 'Average Valuation (BPO)' as kpi_name
	,latest_valuation as data_point
	,TO_DATE(CONCAT(LEFT(ACQUISITION_DATE, 7), '-01')) AS period
	,d.DESCRIPTION as data_point_description
	,d.REPORT_URL as link
	,d.KPI_TARGET as target_data_point
FROM DATAHUB.PROPERTY
CROSS JOIN (
	SELECT DESCRIPTION
		,KPI_TARGET
		,REPORT_URL
	FROM DATAHUB.DATA_DICTIONARY
	WHERE TABLE_NAME = 'PROPERTY'
		AND FIELD_NAME = 'LATEST_VALUATION'
	) d

UNION

SELECT 'Average Investment Basis' as kpi_name
	,investment_basis as data_point
	,TO_DATE(CONCAT(LEFT(ACQUISITION_DATE, 7), '-01')) AS period
	,d.DESCRIPTION as data_point_description
	,d.REPORT_URL as link
	,d.KPI_TARGET as target_data_point
FROM DATAHUB.PROPERTY
CROSS JOIN (
	SELECT DESCRIPTION
		,KPI_TARGET
		,REPORT_URL
	FROM DATAHUB.DATA_DICTIONARY
	WHERE TABLE_NAME = 'PROPERTY'
		AND FIELD_NAME = 'INVESTMENT_BASIS'
	) d;


/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_KPI_PORTFOLIO;