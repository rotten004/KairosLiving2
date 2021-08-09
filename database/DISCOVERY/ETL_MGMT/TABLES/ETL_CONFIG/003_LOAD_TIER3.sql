/*CHANGE*/
DELETE FROM etl_mgmt.etl_config WHERE area = 'TIER3';

INSERT INTO etl_mgmt.etl_config (area,config_order,configuration) 
SELECT Column1 AS area, Column2 AS config_order, PARSE_JSON(Column3) AS configuration
FROM VALUES ('TIER3',1,
'{
"SourceType":"JSON"
,"TaskName":"Load ZILLOW.ZESTIMATES"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"STAGE"
,"PRIMARY_SOURCE_TABLE_NAME":"ZILLOW_ZESTIMATES"
,"PRIMARY_SOURCE_JOIN_KEYS":"ON a.id = ct.id AND a.zpid = ct.zpid"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"ZILLOW"
,"DESTINATION_TABLE_NAME":"ZESTIMATES"
,"DESTINATION_VIEW_NAME":"VW_ZILLOW_ZESTIMATES"
,"RelativeURL":"zestimates?access_token=151327b1d69c0cc83e37ced9030224db&address="
,"BaseURL":"https://api.bridgedataoutput.com/api/v2/"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ZILLOW_ZESTIMATES_query.json"
,"BlobContainer":"source"
,"MergeType":"TYPE2"
,"Note":"This is the only Zillow entry because the pipeline automatically invokes the other two tables when this one is done -- see T3 Master"
}')
,
('TIER3',2,
'{
"SourceType":"JSON"
,"TaskName":"Load HOUSECANARY.CENSUS"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"STAGE"
,"PRIMARY_SOURCE_TABLE_NAME":"HOUSECANARY_CENSUS"
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"HOUSECANARY"
,"DESTINATION_TABLE_NAME":"CENSUS"
,"DESTINATION_VIEW_NAME":"VW_HOUSECANARY_CENSUS"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_HOUSECANARY_CENSUS_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"nan"
,"RelativeURL":"property/census?"
,"BaseURL" : "https://api.housecanary.com/v2/"
,"MergeType":"TYPE2"
}')
,
('TIER3',3,
'{
"SourceType":"JSON"
,"TaskName":"Load HOUSECANARY.FLOOD"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"STAGE"
,"PRIMARY_SOURCE_TABLE_NAME":"HOUSECANARY_FLOOD"
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"HOUSECANARY"
,"DESTINATION_TABLE_NAME":"FLOOD"
,"DESTINATION_VIEW_NAME":"VW_HOUSECANARY_FLOOD"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_HOUSECANARY_FLOOD_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"nan"
,"RelativeURL":"property/flood?"
,"BaseURL" : "https://api.housecanary.com/v2/"
,"MergeType":"TYPE2"
}')
,
('TIER3',4,
'{
"SourceType":"JSON"
,"TaskName":"Load HOUSECANARY.LTV_DETAILS"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"STAGE"
,"PRIMARY_SOURCE_TABLE_NAME":"HOUSECANARY_LTV_DETAILS"
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"HOUSECANARY"
,"DESTINATION_TABLE_NAME":"LTV_DETAILS"
,"DESTINATION_VIEW_NAME":"VW_HOUSECANARY_LTV_DETAILS"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_HOUSECANARY_LTV_DETAILS_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"nan"
,"RelativeURL":"property/ltv_details?"
,"BaseURL" : "https://api.housecanary.com/v2/"
,"MergeType":"TYPE2"
}')
,
('TIER3',5,
'{
"SourceType":"JSON"
,"TaskName":"Load HOUSECANARY.PROPERTY_DETAILS"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"STAGE"
,"PRIMARY_SOURCE_TABLE_NAME":"HOUSECANARY_PROPERTY_DETAILS"
,"PRIMARY_SOURCE_JOIN_KEYS":"ON a.ASSESMENT_APN = ct.ASSESMENT_APN AND a.ASSESMENT_TOTAL_ASSESSED_VALUE = ct.ASSESMENT_TOTAL_ASSESSED_VALUE AND a.ASSESMENT_TAX_AMOUNT = ct.ASSESMENT_TAX_AMOUNT"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"HOUSECANARY"
,"DESTINATION_TABLE_NAME":"PROPERTY_DETAILS"
,"DESTINATION_VIEW_NAME":"VW_HOUSECANARY_PROPERTY_DETAILS"
,"RelativeURL" : "property/details?"
,"BaseURL" : "https://api.housecanary.com/v2/"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_HOUSECANARY_PROPERTY_DETAILS_query.json"
,"BlobContainer":"source"
,"MergeType":"TYPE2"
}')
,
('TIER3',6,
'{
"SourceType":"JSON"
,"TaskName":"Load MELISSA.LOOKUP_PROPERTY"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"STAGE"
,"PRIMARY_SOURCE_TABLE_NAME":"MELISSA_LOOKUP_PROPERTY"
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"MELISSA"
,"DESTINATION_TABLE_NAME":"LOOKUP_PROPERTY"
,"DESTINATION_VIEW_NAME":"VW_MELISSA_LOOKUP_PROPERTY"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_MELISSA_LOOKUP_PROPERTY_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"nan"
,"RelativeURL":"LookupProperty?id=JAirBP4_2CXsfg8i6ANgNg**&cols=GrpAll&format=JSON&ff="
,"BaseURL":"https://property.melissadata.net/v4/WEB/"
,"MergeType":"TYPE2"
}')
,
('TIER3',7,
'{
"SourceType":"JSON"
,"TaskName":"Load HOUSECANARY.RENTAL_VALUE"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"STAGE"
,"PRIMARY_SOURCE_TABLE_NAME":"HOUSECANARY_RENTAL_VALUE"
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"HOUSECANARY"
,"DESTINATION_TABLE_NAME":"RENTAL_VALUE"
,"DESTINATION_VIEW_NAME":"VW_HOUSECANARY_RENTAL_VALUE"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_HOUSECANARY_RENTAL_VALUE_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"nan"
,"RelativeURL":"property/rental_value?"
,"BaseURL" : "https://api.housecanary.com/v2/"
,"MergeType":"TYPE2"
}')
,
('TIER3',8,
'{
"SourceType":"JSON"
,"TaskName":"Load HOUSECANARY.SALES_HISTORY"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"STAGE"
,"PRIMARY_SOURCE_TABLE_NAME":"HOUSECANARY_SALES_HISTORY"
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"HOUSECANARY"
,"DESTINATION_TABLE_NAME":"SALES_HISTORY"
,"DESTINATION_VIEW_NAME":"VW_HOUSECANARY_SALES_HISTORY"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_HOUSECANARY_SALES_HISTORY_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"nan"
,"RelativeURL":"property/sales_history?"
,"BaseURL":"https://api.housecanary.com/v2/"
,"MergeType":"TYPE2"
}')
,
('TIER3',9,
'{
"SourceType":"JSON"
,"TaskName":"Load HOUSECANARY.SCHOOL"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"STAGE"
,"PRIMARY_SOURCE_TABLE_NAME":"HOUSECANARY_SCHOOL"
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"HOUSECANARY"
,"DESTINATION_TABLE_NAME":"SCHOOL"
,"DESTINATION_VIEW_NAME":"VW_HOUSECANARY_SCHOOL"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_HOUSECANARY_SCHOOL_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"nan"
,"RelativeURL":"property/school?"
,"BaseURL":"https://api.housecanary.com/v2/"
,"MergeType":"TYPE2"
}')
,
('TIER3',10,
'{
"SourceType":"JSON"
,"TaskName":"Load HOUSECANARY.VALUE"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"STAGE"
,"PRIMARY_SOURCE_TABLE_NAME":"HOUSECANARY_VALUE"
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"HOUSECANARY"
,"DESTINATION_TABLE_NAME":"VALUE"
,"DESTINATION_VIEW_NAME":"VW_HOUSECANARY_VALUE"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_HOUSECANARY_VALUE_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"nan"
,"RelativeURL":"property/value?"
,"BaseURL":"https://api.housecanary.com/v2/"
,"MergeType":"TYPE2"
}')
;

/*ROLLBACK*/
DELETE FROM etl_mgmt.etl_config WHERE area = 'TIER3';