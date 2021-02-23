/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ADMIN_CENSUS__INSERT
AS
SELECT UPPER(NULLIF((t.$3):full_tract, ''))                         AS FULL_TRACT
        ,NULLIF((t.$3):state_code, '')                              AS STATE_CODE
        ,NULLIF((t.$3):country_code, '')                            AS COUNTRY_CODE
        ,NULLIF((t.$3):tract_code_1, '')                            AS TRACT_CODE_1
        ,NULLIF((t.$3):tract_code_2, '')                            AS TRACT_CODE_2
        ,NULLIF((t.$3):full_tract_2, '')                            AS FULL_TRACT_2
        ,NULLIF((t.$3):tract_income_level, '')                      AS TRACT_INCOME_LEVEL
        ,NULLIF((t.$3):distressed_or_underserved, '')               AS DISTRESSED_OR_UNDERSERVED
        ,NULLIF((t.$3):tract_median_family_income_pct, '')                              AS TRACT_MEDIAN_FAMILY_INCOME_PCT
        ,NULLIF((t.$3):_2019_ffiec_est_msa_md_non_msa_md_median_family_income, '')      AS _2019_FFIEC_EST_MSA_MD_NON_MSA_MD_MEDIAN_FAMILY_INCOME
        ,NULLIF((t.$3):_2019_est_tract_median_family_income, '')                        AS _2019_EST_TRACT_MEDIAN_FAMILY_INCOME
        ,NULLIF((t.$3):_2015_tract_median_family_income, '')        AS _2015_TRACT_MEDIAN_FAMILY_INCOME
        ,NULLIF((t.$3):tract_population, '')                        AS TRACT_POPULATION
        ,NULLIF((t.$3):tract_minority_pct, '')                      AS TRACT_MINORITY_PCT
        ,NULLIF((t.$3):minority_population, '')                     AS MINORITY_POPULATION
        ,NULLIF((t.$3):owner_occupied_units, '')                    AS OWNER_OCCUPIED_UNITS
        ,NULLIF((t.$3):_1_to_4_family_units, '')                    AS _1_TO_4_FAMILY_UNITS
        ,NULLIF((t.$3):country_code_2, '')                          AS COUNTRY_CODE_2
        ,NULLIF((t.$3):tract_code_double, '')                       AS TRACT_CODE_DOUBLE
        ,NULLIF((t.$3):tract_income_level_2, '')                                        AS TRACT_INCOME_LEVEL_2
        ,NULLIF((t.$3):_2015_msa_md_statewide_non_msa_md_median_family_income_2, '')    AS _2015_MSA_MD_STATEWIDE_NON_MSA_MD_MEDIAN_FAMILY_INCOME_2
        ,NULLIF((t.$3):_2019_ffiec_est_msa_md_non_msa_md_median_family_income_2, '')    AS _2019_FFIEC_EST_MSA_MD_NON_MSA_MD_MEDIAN_FAMILY_INCOME_2
        ,NULLIF((t.$3):pct_below_poverty_line, '')                                      AS PCT_BELOW_POVERTY_LINE
        ,NULLIF((t.$3):tract_median_family_income_pct_3, '')        AS TRACT_MEDIAN_FAMILY_INCOME_PCT_3
        ,NULLIF((t.$3):_2015_tract_median_family_income_2, '')      AS _2015_TRACT_MEDIAN_FAMILY_INCOME_2
        ,NULLIF((t.$3):_2019_est_tract_median_family_income_2, '')  AS _2019_EST_TRACT_MEDIAN_FAMILY_INCOME_2
        ,NULLIF((t.$3):_2015_tract_median_household_income_2, '')   AS _2015_TRACT_MEDIAN_HOUSEHOLD_INCOME_2
        ,NULLIF((t.$3):country_code_3, '')                          AS COUNTRY_CODE_3
        ,NULLIF((t.$3):tract_code_3, '')                            AS TRACT_CODE_3
        ,NULLIF((t.$3):tract_population_2, '')                      AS TRACT_POPULATION_2
        ,NULLIF((t.$3):tract_minoirty_pct_2, '')                    AS TRACT_MINOIRTY_PCT_2
        ,NULLIF((t.$3):number_families, '')                         AS NUMBER_FAMILIES
        ,NULLIF((t.$3):number_house_holds, '')                      AS NUMBER_HOUSE_HOLDS
        ,NULLIF((t.$3):non_hisp_white_population, '')               AS NON_HISP_WHITE_POPULATION
        ,NULLIF((t.$3):tract_minoirty_population_3, '')             AS TRACT_MINOIRTY_POPULATION_3
        ,NULLIF((t.$3):american_indian_population, '')                      AS AMERICAN_INDIAN_POPULATION
        ,NULLIF((t.$3):asian_hawaiian_pacific_islander_population, '')      AS ASIAN_HAWAIIAN_PACIFIC_ISLANDER_POPULATION
        ,NULLIF((t.$3):black_population, '')                                AS BLACK_POPULATION
        ,NULLIF((t.$3):hispanic_population, '')                     AS HISPANIC_POPULATION
        ,NULLIF((t.$3):other_population_two_or_more_races, '')      AS OTHER_POPULATION_TWO_OR_MORE_RACES
        ,NULLIF((t.$3):country_code_4, '')                          AS COUNTRY_CODE_4
        ,NULLIF((t.$3):tract_code_4, '')                            AS TRACT_CODE_4
        ,NULLIF((t.$3):total_housing_units_2, '')                   AS TOTAL_HOUSING_UNITS_2
        ,NULLIF((t.$3):_1_to_4_family_units_2, '')                  AS _1_TO_4_FAMILY_UNITS_2
        ,NULLIF((t.$3):median_house_age_years, '')                  AS MEDIAN_HOUSE_AGE_YEARS
        ,NULLIF((t.$3):inside_principal_city, '')                   AS INSIDE_PRINCIPAL_CITY
        ,NULLIF((t.$3):owner_occupied_units_3, '')                  AS OWNER_OCCUPIED_UNITS_3
        ,NULLIF((t.$3):vacant_units, '')                            AS VACANT_UNITS
        ,NULLIF((t.$3):owner_occupied_1_to_4_family_units, '')      AS OWNER_OCCUPIED_1_TO_4_FAMILY_UNITS
        ,NULLIF((t.$3):renter_occupied_units_2, '')                 AS RENTER_OCCUPIED_UNITS_2
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                        AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                             AS ETL_INSERTED_BY
        ,TRUE                                                       AS IS_CURRENT 
FROM STAGE.ADMIN_CENSUS_JSON AS t
WHERE FULL_TRACT IS NOT NULL 
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW STAGE.VW_ADMIN_CENSUS__INSERT
AS
SELECT NULLIF((t.$3):state_code, '')                                AS STATE_CODE
        ,NULLIF((t.$3):country_code, '')                            AS COUNTRY_CODE
        ,NULLIF((t.$3):tract_code_1, '')                            AS TRACT_CODE_1
        ,NULLIF((t.$3):tract_code_2, '')                            AS TRACT_CODE_2
        ,NULLIF((t.$3):full_tract, '')                              AS FULL_TRACT
        ,NULLIF((t.$3):full_tract_2, '')                            AS FULL_TRACT_2
        ,NULLIF((t.$3):tract_income_level, '')                      AS TRACT_INCOME_LEVEL
        ,NULLIF((t.$3):distressed_or_underserved, '')               AS DISTRESSED_OR_UNDERSERVED
        ,NULLIF((t.$3):tract_median_family_income_pct, '')                              AS TRACT_MEDIAN_FAMILY_INCOME_PCT
        ,NULLIF((t.$3):_2019_ffiec_est_msa_md_non_msa_md_median_family_income, '')      AS _2019_FFIEC_EST_MSA_MD_NON_MSA_MD_MEDIAN_FAMILY_INCOME
        ,NULLIF((t.$3):_2019_est_tract_median_family_income, '')                        AS _2019_EST_TRACT_MEDIAN_FAMILY_INCOME
        ,NULLIF((t.$3):_2015_tract_median_family_income, '')        AS _2015_TRACT_MEDIAN_FAMILY_INCOME
        ,NULLIF((t.$3):tract_population, '')                        AS TRACT_POPULATION
        ,NULLIF((t.$3):tract_minority_pct, '')                      AS TRACT_MINORITY_PCT
        ,NULLIF((t.$3):minority_population, '')                     AS MINORITY_POPULATION
        ,NULLIF((t.$3):owner_occupied_units, '')                    AS OWNER_OCCUPIED_UNITS
        ,NULLIF((t.$3):_1_to_4_family_units, '')                    AS _1_TO_4_FAMILY_UNITS
        ,NULLIF((t.$3):country_code_2, '')                          AS COUNTRY_CODE_2
        ,NULLIF((t.$3):tract_code_double, '')                       AS TRACT_CODE_DOUBLE
        ,NULLIF((t.$3):tract_income_level_2, '')                                        AS TRACT_INCOME_LEVEL_2
        ,NULLIF((t.$3):_2015_msa_md_statewide_non_msa_md_median_family_income_2, '')    AS _2015_MSA_MD_STATEWIDE_NON_MSA_MD_MEDIAN_FAMILY_INCOME_2
        ,NULLIF((t.$3):_2019_ffiec_est_msa_md_non_msa_md_median_family_income_2, '')    AS _2019_FFIEC_EST_MSA_MD_NON_MSA_MD_MEDIAN_FAMILY_INCOME_2
        ,NULLIF((t.$3):pct_below_poverty_line, '')                                      AS PCT_BELOW_POVERTY_LINE
        ,NULLIF((t.$3):tract_median_family_income_pct_3, '')        AS TRACT_MEDIAN_FAMILY_INCOME_PCT_3
        ,NULLIF((t.$3):_2015_tract_median_family_income_2, '')      AS _2015_TRACT_MEDIAN_FAMILY_INCOME_2
        ,NULLIF((t.$3):_2019_est_tract_median_family_income_2, '')  AS _2019_EST_TRACT_MEDIAN_FAMILY_INCOME_2
        ,NULLIF((t.$3):_2015_tract_median_household_income_2, '')   AS _2015_TRACT_MEDIAN_HOUSEHOLD_INCOME_2
        ,NULLIF((t.$3):country_code_3, '')                          AS COUNTRY_CODE_3
        ,NULLIF((t.$3):tract_code_3, '')                            AS TRACT_CODE_3
        ,NULLIF((t.$3):tract_population_2, '')                      AS TRACT_POPULATION_2
        ,NULLIF((t.$3):tract_minoirty_pct_2, '')                    AS TRACT_MINOIRTY_PCT_2
        ,NULLIF((t.$3):number_families, '')                         AS NUMBER_FAMILIES
        ,NULLIF((t.$3):number_house_holds, '')                      AS NUMBER_HOUSE_HOLDS
        ,NULLIF((t.$3):non_hisp_white_population, '')               AS NON_HISP_WHITE_POPULATION
        ,NULLIF((t.$3):tract_minoirty_population_3, '')             AS TRACT_MINOIRTY_POPULATION_3
        ,NULLIF((t.$3):american_indian_population, '')                      AS AMERICAN_INDIAN_POPULATION
        ,NULLIF((t.$3):asian_hawaiian_pacific_islander_population, '')      AS ASIAN_HAWAIIAN_PACIFIC_ISLANDER_POPULATION
        ,NULLIF((t.$3):black_population, '')                                AS BLACK_POPULATION
        ,NULLIF((t.$3):hispanic_population, '')                     AS HISPANIC_POPULATION
        ,NULLIF((t.$3):other_population_two_or_more_races, '')      AS OTHER_POPULATION_TWO_OR_MORE_RACES
        ,NULLIF((t.$3):country_code_4, '')                          AS COUNTRY_CODE_4
        ,NULLIF((t.$3):tract_code_4, '')                            AS TRACT_CODE_4
        ,NULLIF((t.$3):total_housing_units_2, '')                   AS TOTAL_HOUSING_UNITS_2
        ,NULLIF((t.$3):_1_to_4_family_units_2, '')                  AS _1_TO_4_FAMILY_UNITS_2
        ,NULLIF((t.$3):median_house_age_years, '')                  AS MEDIAN_HOUSE_AGE_YEARS
        ,NULLIF((t.$3):inside_principal_city, '')                   AS INSIDE_PRINCIPAL_CITY
        ,NULLIF((t.$3):owner_occupied_units_3, '')                  AS OWNER_OCCUPIED_UNITS_3
        ,NULLIF((t.$3):vacant_units, '')                            AS VACANT_UNITS
        ,NULLIF((t.$3):owner_occupied_1_to_4_family_units, '')      AS OWNER_OCCUPIED_1_TO_4_FAMILY_UNITS
        ,NULLIF((t.$3):renter_occupied_units_2, '')                 AS RENTER_OCCUPIED_UNITS_2
        ,-1                                                         AS ETL_TASK_KEY
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                        AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                             AS ETL_INSERTED_BY
        ,TRUE                                                       AS IS_CURRENT 
FROM STAGE.ADMIN_CENSUS_JSON AS t
;