/*CHANGE*/
CREATE TABLE STAGE.SALESFORCE_CONTACT (
	ID                              VARCHAR(50) NOT NULL
	,ISDELETED                      BOOLEAN
	,MASTERRECORDID                 VARCHAR(50)
	,ACCOUNTID                      VARCHAR(50)
	,NAME                           VARCHAR(121)
	,MAILINGSTREET                  VARCHAR(100)
	,MAILINGCITY                    VARCHAR(75)
	,MAILINGSTATE                   VARCHAR(50)
	,MAILINGPOSTALCODE              VARCHAR(25)
	,MAILINGCOUNTRY                 VARCHAR(75)
	,MAILINGLATITUDE                NUMBER(12,9)
	,MAILINGLONGITUDE               NUMBER(12,9)
	,PHONE                          VARCHAR(40)
	,FAX                            VARCHAR(40)
	,MOBILEPHONE                    VARCHAR(40)
	,REPORTSTOID                    VARCHAR(50)
	,EMAIL                          VARCHAR(80)
	,TITLE                          VARCHAR(128)
	,DEPARTMENT                     VARCHAR(80)
	,OWNERID                        VARCHAR(50)
	,CREATEDDATE                    TIMESTAMP_NTZ(9)
	,CREATEDBYID                    VARCHAR(50)
	,LASTMODIFIEDDATE               TIMESTAMP_NTZ(9)
	,LASTMODIFIEDBYID               VARCHAR(50)
	,SYSTEMMODSTAMP                 TIMESTAMP_NTZ(9)
	,LASTACTIVITYDATE               DATE
	,LASTCUREQUESTDATE              TIMESTAMP_NTZ(9)
	,LASTCUUPDATEDATE               TIMESTAMP_NTZ(9)
	,LASTVIEWEDDATE                 TIMESTAMP_NTZ(9)
	,LASTREFERENCEDDATE             TIMESTAMP_NTZ(9)
	,EMAILBOUNCEDREASON             VARCHAR(255)
	,EMAILBOUNCEDDATE               TIMESTAMP_NTZ(9)
	,ISEMAILBOUNCED                 BOOLEAN
	,PHOTOURL                       VARCHAR(255)
	,JIGSAW                         VARCHAR(20)
	,JIGSAWCONTACTID                VARCHAR(50)
	,INDIVIDUALID                   VARCHAR(50)
	,DEAL__C                        VARCHAR(50)
	,ADDITIONAL_SELLER__C           BOOLEAN
	,ADDITIONAL_SELLER_2__C         BOOLEAN
	,ADDITIONAL_BROKER__C           BOOLEAN
	,REGION__C                      VARCHAR(255)
	,CONTACT_TYPE__C                VARCHAR(255)
	,CONTACT_SUBTYPE__C             VARCHAR(255),
	,ETL_TASK_KEY                   NUMBER(38,0) NOT NULL
	,ETL_INSERTED_DATE              TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY                VARCHAR(100) NOT NULL
	,IS_CURRENT                     BOOLEAN NOT NULL
);

/*ROLLBACK*/
DROP TABLE IF EXISTS STAGE.SALESFORCE_CONTACT
;