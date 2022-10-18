/*CHANGE*/
CREATE OR REPLACE TABLE RAW_ADMIN_ETL.CENSUS (
    FULL_TRACT                                                      NUMBER(38,0) NOT NULL
    ,STATE_CODE                                                     NUMBER(38,0)
	,COUNTRY_CODE                                                   NUMBER(38,0)
	,TRACT_CODE_1                                                   NUMBER(38,0) NOT NULL
	,TRACT_CODE_2                                                   NUMBER(38,0)
	,FULL_TRACT_2                                                   NUMBER(38,0)
	,TRACT_INCOME_LEVEL                                             VARCHAR(255)
	,DISTRESSED_OR_UNDERSERVED                                      VARCHAR(255)
	,TRACT_MEDIAN_FAMILY_INCOME_PCT                                 NUMBER(18,4)
	,_2019_FFIEC_EST_MSA_MD_NON_MSA_MD_MEDIAN_FAMILY_INCOME         NUMBER(38,0)
	,_2019_EST_TRACT_MEDIAN_FAMILY_INCOME                           NUMBER(38,0)
	,_2015_TRACT_MEDIAN_FAMILY_INCOME                               NUMBER(38,0)
	,TRACT_POPULATION                                               NUMBER(38,0)
	,TRACT_MINORITY_PCT                                             NUMBER(18,4)
	,MINORITY_POPULATION                                            NUMBER(38,0)
	,OWNER_OCCUPIED_UNITS                                           NUMBER(38,0)
	,_1_TO_4_FAMILY_UNITS                                           NUMBER(38,0)
	,COUNTRY_CODE_2                                                 NUMBER(38,0)
	,TRACT_CODE_DOUBLE                                              NUMBER(18,4)
	,TRACT_INCOME_LEVEL_2                                           VARCHAR(255)
	,_2015_MSA_MD_STATEWIDE_NON_MSA_MD_MEDIAN_FAMILY_INCOME_2       NUMBER(38,0)
	,_2019_FFIEC_EST_MSA_MD_NON_MSA_MD_MEDIAN_FAMILY_INCOME_2       NUMBER(38,0)
	,PCT_BELOW_POVERTY_LINE                                         NUMBER(18,4)
	,TRACT_MEDIAN_FAMILY_INCOME_PCT_3                               NUMBER(18,4)
	,_2015_TRACT_MEDIAN_FAMILY_INCOME_2                             NUMBER(38,0)
	,_2019_EST_TRACT_MEDIAN_FAMILY_INCOME_2                         NUMBER(38,0)
	,_2015_TRACT_MEDIAN_HOUSEHOLD_INCOME_2                          NUMBER(38,0)
	,COUNTRY_CODE_3                                                 NUMBER(38,0)
	,TRACT_CODE_3                                                   NUMBER(18,4)
	,TRACT_POPULATION_2                                             NUMBER(38,0)
	,TRACT_MINOIRTY_PCT_2                                           NUMBER(18,4)
	,NUMBER_FAMILIES                                                NUMBER(38,0)
	,NUMBER_HOUSE_HOLDS                                             NUMBER(38,0)
	,NON_HISP_WHITE_POPULATION                                      NUMBER(38,0)
	,TRACT_MINOIRTY_POPULATION_3                                    NUMBER(38,0)
	,AMERICAN_INDIAN_POPULATION                                     NUMBER(38,0)
	,ASIAN_HAWAIIAN_PACIFIC_ISLANDER_POPULATION                     NUMBER(38,0)
	,BLACK_POPULATION                                               NUMBER(38,0)
	,HISPANIC_POPULATION                                            NUMBER(38,0)
	,OTHER_POPULATION_TWO_OR_MORE_RACES                             NUMBER(38,0)
	,COUNTRY_CODE_4                                                 NUMBER(38,0)
	,TRACT_CODE_4                                                   NUMBER(18,4)
	,TOTAL_HOUSING_UNITS_2                                          NUMBER(38,0)
	,_1_TO_4_FAMILY_UNITS_2                                         NUMBER(38,0)
	,MEDIAN_HOUSE_AGE_YEARS                                         NUMBER(38,0)
	,INSIDE_PRINCIPAL_CITY                                          VARCHAR(255)
	,OWNER_OCCUPIED_UNITS_3                                         NUMBER(38,0)
	,VACANT_UNITS                                                   NUMBER(38,0)
	,OWNER_OCCUPIED_1_TO_4_FAMILY_UNITS                             NUMBER(38,0)
	,RENTER_OCCUPIED_UNITS_2                                        NUMBER(38,0)
	,ETL_INSERTED_DATE                                              TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY                                                VARCHAR(100) NOT NULL
	,IS_CURRENT                                                     BOOLEAN NOT NULL
	,ETL_TASK_KEY                                                   NUMBER(38,0) NOT NULL
);

/*ROLLBACK*/
DROP TABLE IF EXISTS RAW_ADMIN_ETL.CENSUS;