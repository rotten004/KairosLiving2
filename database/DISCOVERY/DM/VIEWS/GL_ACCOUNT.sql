/*CHANGE*/
CREATE OR REPLACE VIEW DM."GL Account" AS 
SELECT ACCOUNT_ID AS "Account ID"
      ,ACCOUNT_CODE AS "Account Code"
      ,ACCOUNT_DESCRIPTION AS "Account Description"
      ,ACCOUNT_BALANCE_FLAG AS "Account Balance Flag"
      ,ACCOUNT_EXCLUDE_FLAG AS "Account Exclude Flag"
      ,ACCOUNT_BUDGET_FLAG AS "Account Budget Flag"
      ,BUDGET_SUBCATEGORY AS "Budget Subcategory"
      ,BUDGET_CATEGORY AS "Budget Category"
      ,FINANCIALS_SUBCATEGORY AS "Financials Subcategory"
      ,FINANCIALS_CATEGORY AS "Financials Category" 
FROM DM.DIM_GL_ACCOUNT;

/*ROLLBACK*/
CREATE OR REPLACE VIEW DM."GL Account" AS
SELECT ACCOUNT_ID               AS "Account ID"
      ,ACCOUNT_CODE             AS "Account Code"
      ,ACCOUNT_DESCRIPTION      AS "Account Description"
      ,ACCOUNT_BALANCE_FLAG     AS "Account Balance Flag"
      ,ACCOUNT_EXCLUDE_FLAG     AS "Account Exclude Flag"
      ,ACCOUNT_BUDGET_FLAG      AS "Account Budget Flag"
      ,BUDGET_SUBCATEGORY       AS "Budget Subcategory"
      ,BUDGET_CATEGORY          AS "Budget Category"
      ,FINANCIALS_SUBCATEGORY   AS "Financials Subcategory"
      ,FINANCIALS_CATEGORY      AS "Financials Category" 
FROM DM.DIM_GL_ACCOUNT
;