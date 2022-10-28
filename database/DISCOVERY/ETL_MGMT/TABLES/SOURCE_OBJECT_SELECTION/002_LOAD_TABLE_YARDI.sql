/*CHANGE*/
DELETE FROM etl_mgmt.source_object_selection WHERE system_key = 'Yardi';

INSERT INTO ETL_MGMT.SOURCE_OBJECT_SELECTION (SYSTEM_KEY, DATABASE_NAME, SCHEMA_NAME, OBJECT_NAME, SELECTED, SELECTED_COMMENT)
SELECT DISTINCT 
  SYSTEM_KEY
, DATABASE_NAME
, SCHEMA_NAME
, OBJECT_NAME 
, 1 AS SELECTED
, IFF(OBJECT_NAME IN ('ADDR', 'Person_Pet', 'PMUSER', 'SFHUnitDet', 'tenstatus', 'TOTAL')
      ,'Referenced by Key Yardi Views and/or functions'
	    ,'Listed in Key Yardi Tables and Views') AS SELECTED_COMMENT
FROM ETL_MGMT.SOURCE_FIELD_INFO
WHERE SYSTEM_KEY = 'Yardi' 
AND OBJECT_NAME IN
(
  'ACCT'
, 'ADDR'
, 'AttributeName'
, 'ATTRIBUTES'
, 'CAMRULE'
, 'CamRule_Proposals'
, 'CHARGTYP'
, 'DETAIL'
, 'email_template'
, 'GLDETAIL'
, 'GLInvRegDetail'
, 'GLInvRegTrans'
, 'GLTOTAL'
, 'GUESTCARD_APPROVAL'
, 'itypes'
, 'KL_ACCOUNT_MAP'
, 'KL_CHARGE_MAP'
, 'KL_COST_CENTERS'
, 'KL_CURRENT_STATUS'
, 'KL_DEV_DEALS'
, 'KL_LEASE_HISTORY'
, 'KL_MASTER_STATUS_HISTORY'
, 'KL_PROPERTY'
, 'KL_PROSPECT'
, 'KL_TENANT'
, 'KL_TRANSACTIONS_CHARGES'
, 'KL_TRANSACTIONS_RECEIPTS'
, 'KL_VACANCY_CYCLE'
, 'KL_WO_CATEGORY_MAP'
, 'KL_WO_PRIORITY_MAP'
, 'KL_WO_STATUS_MAP'
, 'LABEL'
, 'Lease_History'
, 'LEASEBUT_MOVEIN'
, 'LEASEBUT_MOVEOUT'
, 'LISTPROP'
, 'LOOKUP'
, 'MEMO'
, 'MM2WO'
, 'MM2WODET'
, 'NotificationSent'
, 'PERSON'
, 'Person_Pet'
, 'PMDOCS'
, 'PMUSER'
, 'PREMPLOYEE'
, 'PROPBUT_CONSTCERT'
, 'PROPBUT_FINANCING'
, 'PROPBUT_HOA'
, 'PROPBUT_HOLDREASONS'
, 'PROPBUT_MASTERSTATUS'
, 'PROPBUT_RATINGS'
, 'PROPBUT_SPECS'
, 'PROPBUT_UNDERWRITING'
, 'PROPBUT_VALUATIONS'
, 'PROPERTY'
, 'prospect'
, 'prospect_history'
, 'ROOM'
, 'SFHHome'
, 'SFHMarket'
, 'SFHRegion'
, 'SFHUnitDet'
, 'TENANT'
, 'tenant_history'
, 'tenantaging_charge'
, 'tenantaging_prepay'
, 'tenstatus'
, 'TOTAL'
, 'TRANS'
, 'UNIT'
, 'unit_status'
, 'VENDBUT_CATEGORIES'
, 'VENDOR'
, 'wf_tran_header'
, 'wf_tran_step'
, 'WOBUT_MARKETING'
, 'WOHistory'
, 'WOVendorProposal'
, 'ySignature'
)
ORDER BY object_name 
;

/*ROLLBACK*/
SELECT 1;