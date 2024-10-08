/*CHANGE*/
INSERT OVERWRITE INTO RAW_SLACK_ETL.MARKETING_TO_CERTIFY
SELECT pbc.sjobcode as  WORK_ORDER_NUMBER
    ,CONCAT(KL_PROPERTY.ADDRESS,' ', KL_PROPERTY.CITY,' ', KL_PROPERTY.STATE,' ', KL_PROPERTY.ZIPCODE) AS PROPERTY_ADDRESS
    ,pbc.consttimestamp as CONSTRUCTION_CERT_DATE
    ,KL_PROPERTY.YARDI_ID AS HCODE
    ,null as MARKET
    ,null as PROJECT_TYPE
    ,null as TOG_AGENT
    ,null as CURRENTLY_ON_WAITLIST
    ,null as RENT_UPDATED_ON
    ,null as RENT_AMOUNT
    ,null as LAWN_MAINTENANCE_INCLUDED
    ,null as MAJOR_PEST_ISSUES    
    ,null as APPLICATION_FEE    
    ,null as MARKETING_PHOTO_SOURCE                             
    ,null as PHOTO_ORDER_DATE                               
    ,null as COVER_PHOTO_UPLOADED                           
    ,null as UPLOAD_LISTING_PHOTOS                          
    ,null as UPDATE_LISTING_DESCRIPTION                     
    ,null as ILS_SYNDICATION                                
    ,null as RENTLY_ACTIVATION_SELF_SHOWING_DATE            
    ,null as ORIGINAL_RENT_READY_DATE                       
    ,null as UNCHECK_AUTOCORRECT_ADDRESS_VERIFY_COORDINATES 
    ,null as PRICE_VERIFIED_UPDATED                         
    ,null as VIRTUAL_TOUR                                   
    ,null as LISTING_PREVIEW                                
    ,null as KAIROS_LIVING_APPROVAL                         
    ,null as MARKETING_CERTIFICATION_DATE                   
    ,null as LISTING_ADDITIONS                              
    ,null as CONCESSIONS_REALTOR                                    
    ,null as SLACK_LIST_ITEM_ID                             
    
    ,CURRENT_TIMESTAMP AS ETL_INSERTED_DTM
    ,'backfill' AS ETL_INSERTED_BY
    ,'1900-01-01 00:00:00' AS DATA_EXPORT_DTM
    ,TRUE AS IS_CURRENT

FROM RAW_YARDI.PROPBUT_CONSTCERT PBC
JOIN RAW_YARDI.KL_PROPERTY on pbc.hcode = KL_PROPERTY.hproperty
WHERE PBC.sjobcode is not null and pbc.consttimestamp is not null;

/*ROLLBACK*/
TRUNCATE RAW_SLACK_ETL.MARKETING_TO_CERTIFY;