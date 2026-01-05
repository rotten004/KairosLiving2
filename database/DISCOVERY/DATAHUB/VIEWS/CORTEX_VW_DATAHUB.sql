/*CHANGE*/

CREATE OR REPLACE SEMANTIC VIEW DISCOVERY_PROD.DATAHUB.DATAHUB
FROM YAML $$
name: DATAHUB
tables:
  - name: BALANCE_SHEET
    description: This table stores financial data for properties, including acquisition costs, holding costs, renovation expenses, deposits, and outstanding debt, as well as calculated values such as investment basis and market value adjustments, with each record representing a snapshot of a propertys financial status at a specific point in time.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: BALANCE_SHEET
    dimensions:
      - name: BOOK
        description: Represents the type of accounting method used to record financial transactions, where revenues and expenses are recognized when earned or incurred, regardless of when cash is received or paid.
        expr: BOOK
        data_type: VARCHAR(16777216)
        sample_values:
          - Accrual
      - name: ETL_INSERTED_BY
        description: The user or process that inserted the record into the Balance Sheet table during the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: YARDI_PROPERTY_CODE
        description: Unique identifier for a property in the Yardi property management system.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0000809
          - h0001707
          - h0000777
    time_dimensions:
      - name: ETL_INSERTED_DTM
        description: The date and time when the balance sheet data was inserted into the system through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:41.736+0000
      - name: POST_MONTH
        description: The month and year for which the balance sheet values are posted.
        expr: POST_MONTH
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2022-06-01T00:00:00.000+0000
          - 2019-09-01T00:00:00.000+0000
          - 2022-10-01T00:00:00.000+0000
    facts:
      - name: ACQUISITION_COSTS
        description: The total amount of costs incurred to acquire assets, such as property, equipment, or investments, including purchase price, taxes, and other expenses.
        expr: ACQUISITION_COSTS
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '608.06'
          - '752.68'
      - name: ALLOWANCE_FOR_DOUBTFUL_ACCOUNTS
        description: The Allowance for Doubtful Accounts represents the estimated amount of accounts receivable that a company does not expect to collect from its customers, and is typically recorded as a contra-asset account that reduces the value of accounts receivable on the balance sheet.
        expr: ALLOWANCE_FOR_DOUBTFUL_ACCOUNTS
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '-853.33'
          - '-5146.97'
      - name: BALANCE_SHEET_KEY
        description: Unique identifier for a specific balance sheet record, used to link to other tables and ensure data integrity.
        expr: BALANCE_SHEET_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '4759005569743345123'
          - '-800466550663913910'
          - '-7719122926395297952'
      - name: CAPEX
        description: Capital Expenditures (CAPEX) represents the amount of money spent by a company to acquire, upgrade, and maintain its long-term assets, such as property, plant, and equipment, during a specific period.
        expr: CAPEX
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '1375.00'
          - '3348.00'
      - name: CONSTRUCTION_MANAGEMENT_FEE
        description: The Construction Management Fee represents the amount of money paid to a construction manager or project manager for overseeing and coordinating the construction process, ensuring that the project is completed on time, within budget, and to the required quality standards.
        expr: CONSTRUCTION_MANAGEMENT_FEE
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '110.25'
          - '247.76'
      - name: DEBT_OUTSTANDING
        description: The total amount of debt that is currently owed by the company, representing the outstanding balance of loans, borrowings, and other financial obligations that have not yet been paid.
        expr: DEBT_OUTSTANDING
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '190575.12'
          - '283099.33'
          - '170663.98'
      - name: HOLDING_COSTS
        description: Holding costs are expenses incurred to maintain ownership of an asset, such as property taxes, insurance, and maintenance costs, that are not directly related to the assets use or operation.
        expr: HOLDING_COSTS
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '1240.05'
          - '558.77'
      - name: INVESTMENT_BASIS
        description: The amount of money invested in assets, such as stocks, bonds, or real estate, at their original purchase price or value, without considering any subsequent changes in value due to market fluctuations or other factors.
        expr: INVESTMENT_BASIS
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '202528.22'
          - '260679.28'
          - '326361.03'
      - name: LAST_MONTHS_RENT
        description: The amount of rent paid or accrued for the previous month.
        expr: LAST_MONTHS_RENT
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
      - name: MARKET_VALUE_ADJUSTMENT
        description: The MARKET_VALUE_ADJUSTMENT column represents the change in the value of a companys assets or liabilities due to fluctuations in market prices, such as changes in the value of investments, derivatives, or other financial instruments, which are adjusted to reflect their current market value.
        expr: MARKET_VALUE_ADJUSTMENT
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '-11100.00'
          - '-1157.42'
      - name: NON_QUALIFIED_RENOVATION
        description: Represents the amount of expenditures related to renovations that do not meet the qualifications for tax benefits or other incentives, such as those that are not energy-efficient or do not meet specific building codes.
        expr: NON_QUALIFIED_RENOVATION
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '750.60'
          - '2215.03'
      - name: PET_DEPOSIT
        description: The amount of money paid by customers as a deposit for pets, which is refundable under certain conditions.
        expr: PET_DEPOSIT
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '250.00'
          - '500.00'
      - name: PROPERTY_ID
        description: Unique identifier for a property in the balance sheet.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '123'
          - '5990'
          - '7881'
      - name: PROPERTY_KEY
        description: A unique identifier for a specific property or asset, used to track and manage its financial information on the balance sheet.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '416890799565138957'
          - '-600726410597815388'
          - '-8641875490100986326'
      - name: PURCHASE_PRICE
        description: The purchase price of an asset, representing the amount paid to acquire it, which can be a negative value if the asset was sold or disposed of, and is used to calculate depreciation and other financial metrics.
        expr: PURCHASE_PRICE
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '-36151933.71'
          - '171200.00'
          - '230780.53'
      - name: QUALIFIED_RENOVATION
        description: Represents the amount of qualified renovation expenses, which are expenditures made to improve or upgrade existing assets, such as buildings or equipment, that meet specific criteria to be eligible for tax benefits or other incentives.
        expr: QUALIFIED_RENOVATION
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '18369.80'
          - '2085.00'
      - name: SECURITY_DEPOSIT
        description: The amount of money or other assets that a company has set aside as collateral or a guarantee for a specific obligation or debt, such as a rental agreement or a loan, and is expected to be returned or refunded when the obligation is fulfilled.
        expr: SECURITY_DEPOSIT
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '1100.00'
          - '839.00'
      - name: UTILITY_DEPOSIT
        description: The amount of money paid by the company as a deposit for utility services, such as electricity, gas, or water, which will be refunded when the service is terminated or the account is closed.
        expr: UTILITY_DEPOSIT
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '375.00'
          - '0.00'
          - '-213.20'
    primary_key:
      columns:
        - BALANCE_SHEET_KEY
    unique_keys:
      - columns:
          - PROPERTY_KEY
  - name: CHARGE_TYPE
    description: This table stores various types of charges associated with a rental property, including deposits, rents, fees, and other income or expenses, with each charge type uniquely identified by a charge type key.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: CHARGE_TYPE
    dimensions:
      - name: CHARGE_CODE
        description: Type of charge applied to a customers account, such as a known lease charge, a half parent charge, or an application fee.
        expr: CHARGE_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - knwlease
          - haprenth
          - appfee
      - name: CHARGE_DESCRIPTION
        description: This column captures the type of charge or fee associated with a transaction, such as rent contributions, interest earned on deposits, or fees for applications.
        expr: CHARGE_DESCRIPTION
        data_type: VARCHAR(16777216)
        sample_values:
          - HAP Rent - HAP Contribution
          - Deposit Interest
          - Application Fee
      - name: ETL_INSERTED_BY
        description: The user or system account that inserted the charge type record into the database through the ETL process.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
    time_dimensions:
      - name: ETL_INSERTED_DTM
        description: The date and time when the charge type record was inserted into the system through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:20.592+0000
    facts:
      - name: ADDITIONAL_RENT
        description: Indicates whether the charge is an additional rent charge, where 1 represents 'yes' and 0 represents 'no'.
        expr: ADDITIONAL_RENT
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
      - name: CHARGE_TYPE_ID
        description: A unique identifier for a specific type of charge, such as a fee or rate, that is applied to a customers account.
        expr: CHARGE_TYPE_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '98'
          - '29'
          - '1'
      - name: CHARGE_TYPE_KEY
        description: Unique identifier for a specific type of charge, such as a fee or rate, used to categorize and track various charges applied to accounts or transactions.
        expr: CHARGE_TYPE_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-2045878793095179452'
          - '6252414238866538260'
          - '-6321177334666544863'
      - name: DAMAGES
        description: Indicates whether the charge is related to damages or not.
        expr: DAMAGES
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
      - name: DEPOSIT
        description: Indicates whether a transaction is a deposit or not, where 1 represents a deposit and 0 represents a non-deposit transaction.
        expr: DEPOSIT
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
      - name: EARLY_TERMINATION
        description: Indicates whether a charge is related to early termination of a contract or agreement, where 1 represents a charge for early termination and 0 represents a charge for other reasons.
        expr: EARLY_TERMINATION
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
      - name: KAIROS_FEE
        description: Indicates whether a Kairos fee is applicable (1) or not (0).
        expr: KAIROS_FEE
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
      - name: MANAGER_ANCILLARY
        description: Indicates whether a manager is associated with an ancillary charge.
        expr: MANAGER_ANCILLARY
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
      - name: MANAGER_UTILITY_CHARGEBACK
        description: Indicates whether a chargeback is related to a managers utility expenses.
        expr: MANAGER_UTILITY_CHARGEBACK
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
      - name: MONTH_TO_MONTH
        description: Indicates whether the charge is recurring on a month-to-month basis.
        expr: MONTH_TO_MONTH
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
      - name: OTHER_INCOME
        description: Indicates whether the charge is related to other income, where 1 represents 'yes' and 0 represents 'no'.
        expr: OTHER_INCOME
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
      - name: OWNER_ANCILLARY
        description: Indicates whether the charge is related to an ancillary service provided by the owner.
        expr: OWNER_ANCILLARY
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
      - name: OWNER_UTILITY_CHARGEBACK
        description: Indicates whether the chargeback is related to the owners utility or not, where 1 represents a chargeback related to the owners utility and 0 represents a chargeback not related to the owners utility.
        expr: OWNER_UTILITY_CHARGEBACK
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
      - name: RENT
        description: Indicates whether the charge is related to rent (1) or not (0).
        expr: RENT
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
      - name: RENT_ADJUSTMENTS_CREDITS
        description: Indicates whether a charge is related to a rent adjustment credit, where 1 represents a credit and 0 represents a non-credit.
        expr: RENT_ADJUSTMENTS_CREDITS
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
      - name: SHORT_TERM_LEASE_FEE
        description: Indicates whether a short-term lease fee is applicable (1) or not (0).
        expr: SHORT_TERM_LEASE_FEE
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
      - name: WRITE_OFF
        description: Indicates whether a charge has been written off, with 1 representing a written-off charge and 0 representing a charge that has not been written off.
        expr: WRITE_OFF
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
    primary_key:
      columns:
        - CHARGE_TYPE_KEY
    unique_keys:
      - columns:
          - CHARGE_CODE
  - name: DATA_DICTIONARY
    description: This table serves as a centralized repository for metadata about various data fields across different systems, providing a comprehensive understanding of each fields characteristics, sources, and usage.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: DATA_DICTIONARY
    dimensions:
      - name: ALIAS
        description: A unique identifier or descriptive label assigned to a property, which can be used to reference the property in various contexts, such as in reports or analyses, and is associated with a specific date key and year.
        expr: ALIAS
        data_type: VARCHAR(2000)
        sample_values:
          - Date Key
          - Year
          - Property Address
      - name: CATEGORY
        description: The category of data being measured, which can be related to the life cycle of a property, a specific date, or a property itself.
        expr: CATEGORY
        data_type: VARCHAR(1000)
        sample_values:
          - Property Life Cycle
          - Date
          - Property
      - name: COMMENTS
        description: This column contains comments or notes about the data source objects, specifically highlighting instances where the source object has multiple nested objects.
        expr: COMMENTS
        data_type: VARCHAR(2000)
        sample_values:
          - 'sEST source object has multiple nested objects as well. Says removed but field is still there. '
          - sEST source object has multiple nested objects as well.
          - sWO2 source object has multiple nested objects as well.
      - name: DESCRIPTION
        description: Date when last estimate provided about the current market value of a property.
        expr: DESCRIPTION
        data_type: VARCHAR(2000)
        sample_values:
          - Date when last estimate provided about the current market value of a property.
          - Current status of a property in the data warehouse.
          - Date when a property was acquired by the company.
      - name: ETL_INSERTED_BY
        description: The user or system account that inserted the data into the table during the ETL process.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(200)
        sample_values:
          - DATASERVICES_USER_DEV
      - name: EXAMPLE
        description: This column, named EXAMPLE, appears to represent a unique identifier or code, likely used to track or categorize data.
        expr: EXAMPLE
        data_type: VARCHAR(2000)
        sample_values:
          - '20240601'
          - a0T3h00000HeS0sEAF | a0T3h000009BAQ8EAO
          - '1'
      - name: FIELD_NAME
        description: The date when the marketing master status was last stabilized, along with the year it occurred, and the mobile phone number associated with the record.
        expr: FIELD_NAME
        data_type: VARCHAR(200)
        sample_values:
          - STABILIZED_MARKETING_MASTER_STATUS_DATE
          - YEAR
          - MOBILE_PHONE_NUMBER
      - name: FIELD_TYPE
        description: The data type of a field in the data dictionary, indicating whether the field contains an integer value, a string value, or a date value.
        expr: FIELD_TYPE
        data_type: VARCHAR(200)
        sample_values:
          - Integer
          - String
          - Date
      - name: KPI_TARGET
        description: 'The KPI target represents the minimum acceptable performance threshold for a key performance indicator, with two defined targets: 95% and 90%, indicating the desired level of achievement for a specific metric or objective.'
        expr: KPI_TARGET
        data_type: VARCHAR(1000)
        sample_values:
          - '0.95'
          - '0.9'
      - name: PHASE
        description: The phase of a project or process, indicating its current status or stage, with possible values being 2 (initiation) and 3 (execution).
        expr: PHASE
        data_type: VARCHAR(500)
        sample_values:
          - '3'
          - '2'
      - name: REPORT_URL
        description: URL of the Power BI report that the data is sourced from.
        expr: REPORT_URL
        data_type: VARCHAR(1000)
        sample_values:
          - https://app.powerbi.com/groups/me/apps/f76fac2d-44ed-43cd-bf41-619b62993dd8/reports/1857aed8-9a7f-4a3b-b928-89c1c6d023c9/ReportSection1db7b01789ce2bc40e36?experience=power-bi
          - https://app.powerbi.com/groups/me/apps/f76fac2d-44ed-43cd-bf41-619b62993dd8/reports/b6bd5122-fda8-4aa8-9991-335e32cc84e1/ReportSection7861c1e267f349502bfa?ctid=eca3d788-d344-4317-a6f3-83bd58ca7d74&experience=power-bi
      - name: SOURCE_FIELD_NAME_CALC
        description: The source field name used for calculation, indicating the original field from which a calculated value is derived, such as master status, smart home, or other custom fields.
        expr: SOURCE_FIELD_NAME_CALC
        data_type: VARCHAR(2000)
        sample_values:
          - MASTER_STATUS
          - SFIELDS3
          - SMARTHOME
      - name: SOURCE_SYSTEM
        description: The system or application that provided the data for this record, such as YARDI or RENT CHECK.
        expr: SOURCE_SYSTEM
        data_type: VARCHAR(2000)
        sample_values:
          - YARDI
          - RENT CHECK
      - name: SOURCE_TABLE_NAME
        description: The source table from which the data was extracted, indicating the system of origin for the property information.
        expr: SOURCE_TABLE_NAME
        data_type: VARCHAR(1000)
        sample_values:
          - SFHHome
          - PROPERTY
          - KL_PROPERTY
      - name: TABLE_NAME
        description: The stage or status of a property within its life cycle, from initial creation to eventual deletion or archiving, tracked over time.
        expr: TABLE_NAME
        data_type: VARCHAR(100)
        sample_values:
          - DATE
          - PROPERTY
          - PROPERTY LIFE CYCLE
    time_dimensions:
      - name: ETL_INSERTED_DTM
        description: Date and time when the record was inserted into the database through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-02-11T06:30:41.524+0000
  - name: DATE
    description: This table serves as a date dimension in a data warehouse, providing a centralized repository of dates and their corresponding attributes, such as year, month, day, day of week, and week of the year, to support business intelligence and analytics applications.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: DATE
    dimensions:
      - name: DAY_NAME
        description: The day of the week.
        expr: DAY_NAME
        data_type: VARCHAR(25)
        sample_values:
          - Fri
          - Sun
          - Sat
      - name: ETL_INSERTED_BY
        description: The user who inserted the data into the table.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - NPATEL
      - name: MONTH_NAME
        description: The full name of the month in which a date falls.
        expr: MONTH_NAME
        data_type: VARCHAR(3)
        sample_values:
          - Jan
          - Mar
          - Feb
      - name: WEEK_OF
        description: The week of the year in which a specific event or activity occurred, with the week start date specified.
        expr: WEEK_OF
        data_type: VARCHAR(50)
        sample_values:
          - Week of Dec 28
          - Week of Jan 4
          - Week of Jun 7
      - name: WEEKDAY_IND
        description: Indicates whether the date falls on a weekday (Monday to Friday) or not.
        expr: WEEKDAY_IND
        data_type: BOOLEAN
        sample_values:
          - 'FALSE'
          - 'TRUE'
    time_dimensions:
      - name: DATE
        description: Date of occurrence or event.
        expr: DATE
        data_type: DATE
        sample_values:
          - '2010-05-24'
          - '2010-01-20'
          - '2010-02-12'
      - name: ETL_INSERTED_DTM
        description: The date and time when the record was inserted into the database through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2024-05-17T08:11:20.422+0000
      - name: FIRST_DAY_OF_MONTH
        description: The date of the first day of the month.
        expr: FIRST_DAY_OF_MONTH
        data_type: DATE
        sample_values:
          - '2023-03-01'
          - '2027-10-01'
          - '2051-01-01'
      - name: FIRST_DAY_OF_WEEK
        description: The first day of the week for a given date, typically used to determine the start of a weekly cycle for reporting or analysis purposes.
        expr: FIRST_DAY_OF_WEEK
        data_type: DATE
        sample_values:
          - '2010-05-24'
          - '2011-01-17'
          - '2015-05-18'
      - name: LAST_DAY_OF_MONTH
        description: The date of the last day of the month.
        expr: LAST_DAY_OF_MONTH
        data_type: DATE
        sample_values:
          - '2011-02-28'
          - '2018-09-30'
          - '2010-02-28'
      - name: PRE_MONTH_FIRST_DAY
        description: The first day of the month preceding the current date.
        expr: PRE_MONTH_FIRST_DAY
        data_type: DATE
        sample_values:
          - '2009-12-01'
          - '2023-03-01'
          - '2027-10-01'
      - name: PRE_MONTH_LAST_DAY
        description: The last day of the month preceding the current date.
        expr: PRE_MONTH_LAST_DAY
        data_type: DATE
        sample_values:
          - '2009-12-31'
          - '2011-02-28'
          - '2020-09-30'
    facts:
      - name: DATE_KEY
        description: Unique identifier for a specific date, typically used as a foreign key to link to a date dimension table, providing a standardized way to reference and analyze data by date.
        expr: DATE_KEY
        data_type: NUMBER(8,0)
        access_modifier: public_access
        sample_values:
          - '20100102'
          - '20100613'
          - '20100501'
      - name: DAY_OF_MONTH
        description: The day of the month (1-31) on which an event or transaction occurred.
        expr: DAY_OF_MONTH
        data_type: NUMBER(3,0)
        access_modifier: public_access
        sample_values:
          - '29'
          - '1'
          - '2'
      - name: DAY_OF_WEEK
        description: The day of the week on which a particular event or transaction occurred, where 0 represents Sunday and 6 represents Saturday.
        expr: DAY_OF_WEEK
        data_type: NUMBER(2,0)
        access_modifier: public_access
        sample_values:
          - '6'
          - '5'
          - '0'
      - name: DAYS_IN_MONTH
        description: The number of days in a month.
        expr: DAYS_IN_MONTH
        data_type: NUMBER(2,0)
        access_modifier: public_access
        sample_values:
          - '30'
          - '28'
          - '31'
      - name: DAYS_IN_YEAR
        description: The number of days in a year, accounting for both common years (365 days) and leap years (366 days).
        expr: DAYS_IN_YEAR
        data_type: NUMBER(3,0)
        access_modifier: public_access
        sample_values:
          - '365'
          - '366'
      - name: MONTH_NUMBER
        description: The month of the year, represented as a numerical value (1-12), where 1 corresponds to January and 12 corresponds to December.
        expr: MONTH_NUMBER
        data_type: NUMBER(3,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '2'
          - '3'
      - name: PRE_YEAR
        description: The year preceding the current year, used for comparative analysis and trending.
        expr: PRE_YEAR
        data_type: NUMBER(4,0)
        access_modifier: public_access
        sample_values:
          - '2010'
          - '2011'
          - '2009'
      - name: YEAR
        description: The year in which a specific event, transaction, or record occurred.
        expr: YEAR
        data_type: NUMBER(4,0)
        access_modifier: public_access
        sample_values:
          - '2010'
          - '2011'
          - '2012'
    primary_key:
      columns:
        - DATE_KEY
  - name: LEAD
    description: This table stores information about leads for rental properties, including lead identification, contact information, property details, and the status of the lead throughout the rental application process, from initial contact to lease signing or cancellation.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: LEAD
    dimensions:
      - name: DEPOSIT_TYPE
        description: 'The type of deposit made by a customer, which can be one of three options: Jetty Bond, Rhino, or Traditional, indicating the specific deposit product or method used.'
        expr: DEPOSIT_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - Jetty Bond
          - Rhino
          - Traditional
      - name: EMAIL_ADDRESS
        description: The email address of the lead.
        expr: EMAIL_ADDRESS
        data_type: VARCHAR(16777216)
        sample_values:
          - csgun18@gmail.com
          - madelynnweber@gmail.com
          - yweecare1@yahoo.com
      - name: ETL_INSERTED_BY
        description: The user or process that inserted the record into the table.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: FINDIGS_APPLICANT_STATUS
        description: The current status of the applicant in the findings process.
        expr: FINDIGS_APPLICANT_STATUS
        data_type: VARCHAR(16777216)
      - name: FINDIGS_GROUP_STATUS
        description: The current status of the findings group, indicating whether it is active, inactive, or pending review.
        expr: FINDIGS_GROUP_STATUS
        data_type: VARCHAR(16777216)
      - name: FIRST_NAME
        description: First name of the lead.
        expr: FIRST_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Tammanica
          - Quantavis
          - Kacey
      - name: LAST_NAME
        description: The last name of the lead.
        expr: LAST_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Ragland
          - Murray
          - Tucker
      - name: MARKET_SUBSIDY
        description: This column categorizes leads based on the type of market or subsidy they are associated with, allowing for analysis and filtering by these specific market or subsidy designations.
        expr: MARKET_SUBSIDY
        data_type: VARCHAR(16777216)
        sample_values:
          - Market
          - Subsidy
      - name: PHONE_NUMBER
        description: The phone number associated with a lead.
        expr: PHONE_NUMBER
        data_type: VARCHAR(16777216)
        sample_values:
          - '5018387050'
          - '6786502138'
          - 256-483-6740
      - name: PROPERTY_ADDRESS
        description: The physical location of a property, including the street address, city, state, and zip code, where the lead is located.
        expr: PROPERTY_ADDRESS
        data_type: VARCHAR(16777216)
        sample_values:
          - 11359 Crimson Ridge Rd, Brookwood, AL, 35444
          - 6933 Holly Ct, Johnston, IA, 50131
          - 3004 Evening Rd, Castle Hayne, NC, 28429
      - name: SALESFORCE_LEAD_ID
        description: Unique identifier for a lead in Salesforce.
        expr: SALESFORCE_LEAD_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - 00QQi0000077Q9qMAE
          - 00QQi00000K18b8MAB
      - name: SALESFORCE_LEAD_SOURCE
        description: The source of the lead, indicating where the lead originated from, such as Zillow or Rently, which are online platforms that connect potential renters with rental properties.
        expr: SALESFORCE_LEAD_SOURCE
        data_type: VARCHAR(16777216)
        sample_values:
          - zillow
          - rently
      - name: SALESFORCE_LEAD_SOURCE_GROUP
        description: The source group of the lead, indicating the category of the original source that generated the lead, such as Zillow, which represents leads originating from Zillow, a real estate marketplace.
        expr: SALESFORCE_LEAD_SOURCE_GROUP
        data_type: VARCHAR(16777216)
        sample_values:
          - Zillow
      - name: SALESFORCE_LEAD_STATUS
        description: The current status of a sales lead in Salesforce, indicating whether the lead has been successfully converted into a sales opportunity (Cross-Sell) or has been lost to the competition (Lost).
        expr: SALESFORCE_LEAD_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Cross-Sell
          - Lost
      - name: SCREENLEVEL
        description: Screening level of the lead, indicating the level of creditworthiness or risk associated with the lead, with values representing the leads credit screening status, such as Self-Guarantor (the lead is guaranteeing their own credit), A (high creditworthiness), or C (lower creditworthiness).
        expr: SCREENLEVEL
        data_type: VARCHAR(16777216)
        sample_values:
          - Self-Guarantor
          - A
          - C
      - name: YARDI_LEAD_CODE
        description: Unique identifier for a lead in the Yardi system.
        expr: YARDI_LEAD_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - p0012596
          - p0083917
          - p0018426
      - name: YARDI_LEAD_ID
        description: Unique identifier for a lead in the Yardi system.
        expr: YARDI_LEAD_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - '2039'
          - '86627'
          - '91589'
      - name: YARDI_LEAD_SOURCE
        description: The source of the lead, indicating where the lead originated from, such as the propertys website, an internet listing service like RENTCafe.com, or an unknown source.
        expr: YARDI_LEAD_SOURCE
        data_type: VARCHAR(16777216)
        sample_values:
          - Property Website
          - N/A
          - RENTCafe.com ILS
      - name: YARDI_LEAD_STATUS
        description: The current status of a lead in the leasing process, indicating whether the lead has been canceled or has resulted in a resident.
        expr: YARDI_LEAD_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Canceled
          - Resident
      - name: YARDI_PROPERTY_CODE
        description: Unique identifier for a property in the Yardi system.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0002373
          - h0001160
          - h0002244
    time_dimensions:
      - name: APPLICATION_DTM
        description: Date and time when the application was submitted or initiated.
        expr: APPLICATION_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2021-02-26T00:00:00.000+0000
          - 2024-10-24T22:07:27.533+0000
          - 2022-08-30T00:00:00.000+0000
      - name: APPROVAL_DTM
        description: Date and time when the lead was approved.
        expr: APPROVAL_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2022-03-31T00:00:00.000+0000
          - 2021-08-01T00:00:00.000+0000
          - 2020-10-31T00:00:00.000+0000
      - name: CANCELLED_DTM
        description: Date and time when the lead was cancelled.
        expr: CANCELLED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2024-09-08T22:09:06.798+0000
          - 2023-09-05T22:05:35.271+0000
          - 2024-12-22T21:09:30.866+0000
      - name: CREATED_DTM
        description: Date and time when the lead was created.
        expr: CREATED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2023-09-10T21:55:10.533+0000
          - 2023-02-04T13:02:43.183+0000
          - 2021-11-23T02:52:42.157+0000
      - name: DENY_DTM
        description: Date and time when the lead was denied.
        expr: DENY_DTM
        data_type: TIMESTAMP_NTZ(9)
      - name: ETL_INSERTED_DTM
        description: The date and time when the record was inserted into the database through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:21.396+0000
      - name: FIRST_CONTACT_DTM
        description: Date and time when the lead was first contacted.
        expr: FIRST_CONTACT_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2024-04-08T19:00:00.000+0000
          - 2022-09-29T00:00:00.000+0000
          - 2025-02-08T13:57:07.000+0000
      - name: FIRST_SHOWING_DTM
        description: Date and time when the lead was first shown to a sales representative.
        expr: FIRST_SHOWING_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-03-16T15:41:01.000+0000
          - 2024-07-30T18:20:53.000+0000
          - 2024-09-14T16:29:35.000+0000
      - name: LAST_SHOWING_DTM
        description: The date and time when the lead was last shown or displayed, typically indicating the most recent interaction or activity with the lead.
        expr: LAST_SHOWING_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-03-14T11:27:15.000+0000
          - 2023-08-29T19:00:00.000+0000
          - 2025-01-22T16:09:51.000+0000
      - name: LEASE_SIGN_DTM
        description: Date and time when the lease was signed.
        expr: LEASE_SIGN_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2023-03-31T00:00:00.000+0000
          - 2021-01-09T00:00:00.000+0000
          - 2022-02-18T00:00:00.000+0000
      - name: SHOWING_SCHEDULED_DTM
        description: The date and time when the lead is scheduled to be shown to a sales representative or customer.
        expr: SHOWING_SCHEDULED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2024-08-21T08:43:16.000+0000
          - 2024-04-02T19:00:00.000+0000
          - 2024-08-27T14:02:43.000+0000
    facts:
      - name: CREDIT
        description: The total amount of credit extended to a customer or the total amount of credit available to a customer.
        expr: CREDIT
        data_type: NUMBER(3,0)
        access_modifier: public_access
        sample_values:
          - '791'
          - '585'
          - '707'
      - name: INCOME
        description: The total amount of money earned by a lead from all sources, typically on a monthly or annual basis.
        expr: INCOME
        data_type: NUMBER(6,0)
        access_modifier: public_access
        sample_values:
          - '5697'
          - '5560'
          - '1000'
      - name: LEAD_KEY
        description: Unique identifier for a lead in the system.
        expr: LEAD_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '3762828052995728515'
          - '2364143054617807433'
          - '-7250483831482694916'
      - name: PROPERTY_ID
        description: Unique identifier for a property in the system.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '3484'
          - '1132'
          - '4342'
      - name: PROPERTY_KEY
        description: Unique identifier for a property or asset, used to track and manage its associated facts and data.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '8445744689957240686'
          - '7046833684769220927'
          - '4103437041332720719'
    primary_key:
      columns:
        - LEAD_KEY
  - name: LEAD_ACTIVITY
    description: This table stores information about activities related to leads in a sales or marketing context, including details about the lead, the activity itself, and the property associated with the lead, as well as timestamps for when the activity was created, completed, and due, and metadata about when the record was inserted into the database.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: LEAD_ACTIVITY
    dimensions:
      - name: ACTIVITY_GROUP
        description: The type of activity that was performed by a lead, such as a scheduled tour of a property or a completed tour that has already taken place.
        expr: ACTIVITY_GROUP
        data_type: VARCHAR(16777216)
        sample_values:
          - Scheduled Tour
          - Completed Tour
      - name: ACTIVITY_TYPE
        description: The type of activity performed by a lead, such as a direct code showing or a requested showing, indicating the method by which the lead was engaged or interacted with.
        expr: ACTIVITY_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - Direct Code Showing
          - Requested Showing
      - name: DESCRIPTION
        description: A brief description of the activity or outcome of a lead interaction, including any relevant details or next steps.
        expr: DESCRIPTION
        data_type: VARCHAR(16777216)
        sample_values:
          - |-
            Application Questions Answered - 10/14- jjs- obc to see if any questions he stated none  encouraged to apply 
             Call time in seconds: 64
          - home too small, advised can tour others
          - 'Left Voicemail -  Call time in seconds: 64'
      - name: ETL_INSERTED_BY
        description: The user or process that inserted the lead activity record into the database.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: LEAD_ACTIVITY_ID
        description: Unique identifier for a lead activity, which represents a specific interaction or event related to a lead, such as a phone call, email, or meeting.
        expr: LEAD_ACTIVITY_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - 00TQi00000IODNYMA5
          - 00TQi00000JDia4MAD
          - 00TQi0000095J3IMAU
      - name: PRIORITY
        description: The priority level of the lead activity, indicating the level of urgency or importance assigned to the activity, with possible values of "Normal" or "High".
        expr: PRIORITY
        data_type: VARCHAR(16777216)
        sample_values:
          - Normal
          - High
      - name: PROPERTY_ADDRESS
        description: The physical location of a property associated with a lead activity.
        expr: PROPERTY_ADDRESS
        data_type: VARCHAR(16777216)
        sample_values:
          - 4210 Syracuse St, Moore, OK, 73160
          - 2348 Floyd St, Greensboro, NC, 27406
          - 11450 Camden Court Cir, Gulfport, MS, 39503
      - name: RENTLY_SUBJECT
        description: The RENTLY_SUBJECT column contains the subject lines of lead outreach emails or messages sent through the Rently platform, including the property address and location.
        expr: RENTLY_SUBJECT
        data_type: VARCHAR(16777216)
        sample_values:
          - Rently Lead Outreach - at3354 Ridgemoor Cir Dallas TX 75241
          - Rently Lead Outreach - Self Schedulingat652 March Ln, Columbia, SC,29229
          - Rently Lead Outreach - inquiryat6710 Hatton, Amarillo, TX,79110
      - name: SALESFORCE_LEAD_ID
        description: Unique identifier for a lead in Salesforce.
        expr: SALESFORCE_LEAD_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - 00QQi00000CPddvMAD
          - 00Q3h00000WnEZ0EAN
          - 00QQi00000CPnJvMAL
      - name: SOURCE
        description: The source system or application where the lead activity originated from.
        expr: SOURCE
        data_type: VARCHAR(16777216)
        sample_values:
          - SalesForce
          - Yardi
          - Findigs
      - name: STATUS
        description: The current status of a leads activity, indicating whether the lead has been denied, is a current resident, or is still an open opportunity.
        expr: STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Denied
          - Resident
          - Open
      - name: SUBJECT
        description: This column captures the specific activities or interactions that a lead has engaged in, providing a detailed description of each activity, including the type of activity, location, and contact information, to track the leads progress and behavior.
        expr: SUBJECT
        data_type: VARCHAR(16777216)
        sample_values:
          - Self Registered Viewing  at  5187 Lown St, North Port, FL, 34286
          - Application Questions Answered call from (252) 676-6705
          - Application Questions Answered call from (678) 588-4384
      - name: YARDI_LEAD_CODE
        description: Unique identifier for a lead in the Yardi system.
        expr: YARDI_LEAD_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - p0082817
          - p0066487
      - name: YARDI_PROPERTY_CODE
        description: A unique identifier for a property in the Yardi property management system.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0000617
          - h0002530
          - h0000559
    time_dimensions:
      - name: ACTIVITY_DTM
        description: Date and time when the lead activity occurred.
        expr: ACTIVITY_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-01-21T14:53:38.000+0000
          - 2020-02-25T00:00:00.000+0000
          - 2022-12-28T21:48:17.570+0000
      - name: ACTIVITY_DUE_DATE
        description: The date by which the activity is due to be completed.
        expr: ACTIVITY_DUE_DATE
        data_type: DATE
        sample_values:
          - '2025-01-29'
          - '2024-04-24'
          - '2025-01-24'
      - name: COMPLETED_DTM_CST
        description: Date and time when the lead activity was completed in the customers local time zone.
        expr: COMPLETED_DTM_CST
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-02-08T16:46:17.000+0000
          - 2023-07-02T19:02:50.917+0000
          - 2024-11-20T11:08:22.000+0000
      - name: COMPLETED_DTM_UTC
        description: Date and time when the lead activity was completed in UTC time zone.
        expr: COMPLETED_DTM_UTC
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2022-04-02T15:01:49.550+0000
          - 2021-10-22T00:00:00.000+0000
          - 2024-08-22T23:55:26.000+0000
      - name: CREATED_DTM_CST
        description: Date and time when the lead activity was created in the Central Standard Time (CST) zone.
        expr: CREATED_DTM_CST
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2023-04-30T11:07:33.883+0000
          - 2022-01-04T14:42:56.167+0000
          - 2024-08-08T11:01:30.000+0000
      - name: CREATED_DTM_UTC
        description: Date and time when the lead activity was created in UTC time zone.
        expr: CREATED_DTM_UTC
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2024-08-22T15:00:05.000+0000
          - 2024-08-12T17:45:50.000+0000
          - 2024-08-05T19:24:00.000+0000
      - name: ETL_INSERTED_DTM
        description: The date and time when the lead activity record was inserted into the system through an ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:28.400+0000
    facts:
      - name: LEAD_ACTIVITY_KEY
        description: Unique identifier for a lead activity record, used to track and manage individual interactions or events related to a lead.
        expr: LEAD_ACTIVITY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-6340563219812652544'
          - '-5370893534835943617'
          - '-7023018933384381934'
      - name: LEAD_KEY
        description: Unique identifier for a lead in the system, used to track and manage lead activities.
        expr: LEAD_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '3408734434969716557'
          - '-2074634138284580852'
          - '7033570539546081899'
      - name: PROPERTY_ID
        description: Unique identifier for a property in the system, used to track and manage lead activities related to that property.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '10545'
          - '8664'
          - '4519'
      - name: PROPERTY_KEY
        description: A unique identifier for a property, used to track and analyze lead activity related to that property.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '8554115346778537152'
          - '-8641875490100986326'
          - '8120646055725302470'
      - name: YARDI_LEAD_ID
        description: Unique identifier for a lead in the Yardi system.
        expr: YARDI_LEAD_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '30171'
          - '37456'
          - '50454'
    primary_key:
      columns:
        - LEAD_ACTIVITY_KEY
    unique_keys:
      - columns:
          - LEAD_KEY
  - name: LEAD_COMMUNICATION
    description: This table stores information about various types of communication interactions with leads, including emails, phone calls, and other messages, capturing details such as sender and receiver information, message content, and interaction outcomes, as well as metadata about when and by whom the data was inserted.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: LEAD_COMMUNICATION
    dimensions:
      - name: AGENT_EMAIL_ADDRESS
        description: The email address of the agent responsible for lead communication.
        expr: AGENT_EMAIL_ADDRESS
        data_type: VARCHAR(16777216)
        sample_values:
          - sscharenberg@kairosliving.com
          - dctrejo@theofficegurus.biz
          - lrivera@kairosliving.com
      - name: AGENT_NAME
        description: The type of agent or team responsible for communicating with the lead.
        expr: AGENT_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - ToG
          - Collections
          - Global
      - name: CALL_CAMPAIGN_TYPE
        description: The type of call campaign used to communicate with leads, indicating the main purpose or product being promoted, such as Kairos Main IB, skill-Leasing IB, or Property Management IB.
        expr: CALL_CAMPAIGN_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - Kairos Main IB
          - skill-Leasing IB
          - Property Management IB
      - name: CALL_DISPOSITION
        description: The CALL_DISPOSITION column captures the outcome or result of a call made to a lead, indicating whether the call was for general communication (None), required further action or escalation (Work Order Issues / Escalations Needed), or was a follow-up on a previous work order (Work Order Follow Up).
        expr: CALL_DISPOSITION
        data_type: VARCHAR(16777216)
        sample_values:
          - None
          - Work Order Issues / Escalations Needed
          - Work Order Follow Up
      - name: CALL_DURATION
        description: The length of time a lead spent on a phone call with a representative.
        expr: CALL_DURATION
        data_type: VARCHAR(16777216)
        sample_values:
          - '00:00:00'
          - '00:01:17'
      - name: CALL_GROUP
        description: The group or team responsible for handling incoming calls.
        expr: CALL_GROUP
        data_type: VARCHAR(16777216)
        sample_values:
          - derived
      - name: CALL_IVR_PATH
        description: This column appears to represent the call flow path for an Interactive Voice Response (IVR) system, detailing the sequence of steps and decisions made during an incoming call, including language selection, holiday and business hour checks, tenant information lookup, and routing to various call queues or agents.
        expr: CALL_IVR_PATH
        data_type: VARCHAR(16777216)
        sample_values:
          - 'mainPM:calledFromKairosMain?:fsContactLookup:fs - Contact Lookup | Start:IfNoANI:LookupContactRecord:SetANI:IFContactExists:Select Contact:fs - Contact Lookup | End:isVoice?:klWelcome:fsLanguageChoice:languageChoice:klLanguageChoice:English:EndCall:set surveyFALSE:fsHOOPS-PM_HOOPS:-FS_4_HOOPS_Lookup:prefixOfURL:HOOPS_LOOKUP_URL Blank?:FS_4.0_set currentDate:FS_4.0.1_Set api_url:FS_4.1_Set api_url to FinalURL:FIVE9_QUERY_GET_HOOPS:FS_4.2_Set KVList = rawData:FS_4.3_Set Query KV Length:FS_4.4_kvLength = 0?:FS_4.7_set HOOPS:FS_4.8_No HOOPS:FS_4.11_Set DOW:FS_4.12_Case: DayofWeek:FS_4.23_Thursday Open Checker:FS_4.23_Thursday Closed Checker:FS_4.23.1_Thursday Parse:FS_4.30_Past Start Time?:****HOURS SET TO OPEN****:fsHOLIDAY_LOOKUP:--START-- FS_5_Holiday_Lookup:FS_5.0_set Value and Type:FS_5.0.1_Set Name api_url:FS_5.1_Set authProvile:FIVE9_QUERY_GET_HOLIDAYS:FS_5.4_Set rawData to KVList:FS_5.5_set Holiday_Name & Holiday_Type:FS_5.6 Full or Partial?:****HOURS SET TO OPEN - NO HOLIDAY****:--RETURN--:isHoliday?:--RETURN--:fsGetYardiInfo:IncomingCall1:set URL:RUN https://api-kairosliving.azure-api.net/v1.0/residents:populateKVList Yardi Info:set Reporting.tenantId, status, type:check Tenant Id NONE:Hangup5:PM_HOOPS SCHEDULE_RESULT CLOSED or HOLIDAY:fsLeasingMainMenu:checkLanguage is en-US:klPropertyManagementMainMenu 2:Collections now Collections IB:set returnToPreviousFalse:fsRouteCall:route_type Check:klCallRecorded:fsPlayQueuePosition:IncomingCall:CALLS_BEFORE_QUEUE_POSITION:fsGeneric_Data_Lookup:Set api_url:set AuthProfile:GET_GENERIC_DATA:rawData to KVList:FS_6.6_Record Found?:CurrentDate and Data:is ENFORCED?:OPTIONAL_TIME_RANGE set?:DATE CHECK FLOW:check if DATES Exist:ENFORCED TRUE no DATES:endScript:ENFORCED is TRUE:skillStats:set minCallsInQueueForMessage:callsInQueue > mincallsInQueueForMessage:endCall:yardiInfo:IncomingCall1:set URL:RUN https://api-kairosliving.azure-api.net/v1.0/residents:populateKVList Yardi Info:set Reporting.tenantId, status, type:check Tenant Id NONE:Hangup5:GET skillCampaignExtension:skillCampaignExtension;IncomingCall4:Custom.participateInSurvey= true:is IVR transfer?:set transferType AGENT and SKILL:LEASING MANAGEMENT PHA OTHER:PM_QCB_STOP_TIME:fsGeneric_Data_Lookup:Set api_url:set AuthProfile:GET_GENERIC_DATA:rawData to KVList:FS_6.6_Record Found?:CurrentDate and Data:is ENFORCED?:OPTIONAL_TIME_RANGE set?:DATE CHECK FLOW:check if DATES Exist:ENFORCED TRUE no DATES:endScript:PM Offer QCB?:MANAGEMENT QCB and VM'
          - 'mainKairosLiving:fsContactLookup:fs - Contact Lookup | Start:IfNoANI:LookupContactRecord:SetANI:IFContactExists:Select Contact:fs - Contact Lookup | End:isVoice?:fsGetYardiInfo:IncomingCall1:set URL:RUN https://api-kairosliving.azure-api.net/v1.0/residents:populateKVList Yardi Info:set Reporting.tenantId, status, type:check Tenant Id NONE:Copy of SetVariable10:Hangup5:klWelcome:fsLanguageChoice:languageChoice:klLanguageChoice:English:EndCall:if propertyManagement:if leasing:klLeasingOrPropertyManagement:mainPM:calledFromKairosMain?:set surveyFALSE:fsHOOPS-PM_HOOPS:-FS_4_HOOPS_Lookup:prefixOfURL:HOOPS_LOOKUP_URL Blank?:FS_4.0_set currentDate:FS_4.0.1_Set api_url:FS_4.1_Set api_url to FinalURL:FIVE9_QUERY_GET_HOOPS:FS_4.2_Set KVList = rawData:FS_4.3_Set Query KV Length:FS_4.4_kvLength = 0?:FS_4.7_set HOOPS:FS_4.8_No HOOPS:FS_4.11_Set DOW:FS_4.12_Case: DayofWeek:FS_4.23_Thursday Open Checker:FS_4.23_Thursday Closed Checker:FS_4.23.1_Thursday Parse:FS_4.30_Past Start Time?:****HOURS SET TO OPEN****:fsHOLIDAY_LOOKUP:--START-- FS_5_Holiday_Lookup:FS_5.0_set Value and Type:FS_5.0.1_Set Name api_url:FS_5.1_Set authProvile:FIVE9_QUERY_GET_HOLIDAYS:FS_5.4_Set rawData to KVList:FS_5.5_set Holiday_Name & Holiday_Type:FS_5.6 Full or Partial?:****HOURS SET TO OPEN - NO HOLIDAY****:--RETURN--:isHoliday?:--RETURN--:fsGetYardiInfo:IncomingCall1:set URL:RUN https://api-kairosliving.azure-api.net/v1.0/residents:populateKVList Yardi Info:set Reporting.tenantId, status, type:check Tenant Id NONE:Copy of SetVariable10:Hangup5:PM_HOOPS SCHEDULE_RESULT CLOSED or HOLIDAY:fsLeasingMainMenu:checkLanguage is en-US:klPropertyManagementMainMenu 2:fsLeasingMainMenu:checkLanguage is en-US:klLeasingMainMenuEN:Schedule a Showing V2 now Showings IB:set returnToPreviousFalse:fsRouteCall:route_type Check:klCallRecorded:fsPlayQueuePosition:IncomingCall:CALLS_BEFORE_QUEUE_POSITION:fsGeneric_Data_Lookup:Set api_url:set AuthProfile:GET_GENERIC_DATA:rawData to KVList:FS_6.6_Record Found?:CurrentDate and Data:is ENFORCED?:OPTIONAL_TIME_RANGE set?:DATE CHECK FLOW:check if DATES Exist:ENFORCED TRUE no DATES:endScript:ENFORCED is TRUE:skillStats:set minCallsInQueueForMessage:callsInQueue > mincallsInQueueForMessage:endCall:yardiInfo:IncomingCall1:set URL:RUN https://api-kairosliving.azure-api.net/v1.0/residents:populateKVList Yardi Info:set Reporting.tenantId, status, type:check Tenant Id NONE:Copy of SetVariable10:Hangup5:GET skillCampaignExtension:skillCampaignExtension;IncomingCall4:Custom.participateInSurvey= true:is IVR transfer?:set transferType AGENT and SKILL:LEASING MANAGEMENT PHA OTHER:LEASING_QCB_STOP_TIME:fsGeneric_Data_Lookup:Set api_url:set AuthProfile:GET_GENERIC_DATA:rawData to KVList:FS_6.6_Record Found?:CurrentDate and Data:is ENFORCED?:OPTIONAL_TIME_RANGE set?:DATE CHECK FLOW:check if DATES Exist:ENFORCED TRUE no DATES:endScript:LEASING Offer QCB?:LEASING QCB and VM'
      - name: CALL_TYPE
        description: The type of call or communication made to the lead, such as a new maintenance request, a move-in inquiry, or an application follow-up.
        expr: CALL_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - Maintenance - New Request
          - Move In
          - Application OB
      - name: COMMUNICATION_DIRECTION
        description: The direction of communication, indicating whether the lead initiated contact (Inbound), the company initiated contact (Outbound), or the communication was a test of outbound processes (Test outbound).
        expr: COMMUNICATION_DIRECTION
        data_type: VARCHAR(16777216)
        sample_values:
          - Inbound
          - Outbound
          - Test outbound
      - name: COMMUNICATION_TYPE
        description: The type of communication method used to interact with the lead.
        expr: COMMUNICATION_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - Text
          - Call
          - Email
      - name: ETL_INSERTED_BY
        description: The user or process that inserted the record into the database during the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: KAIROS_DEPARTMENT
        description: The department within Kairos responsible for the communication.
        expr: KAIROS_DEPARTMENT
        data_type: VARCHAR(16777216)
        sample_values:
          - Leasing
          - ToG
      - name: MESSAGE_CONTENT
        description: The MESSAGE_CONTENT column stores the content of messages or communications sent to leads, capturing the specific request or topic of discussion.
        expr: MESSAGE_CONTENT
        data_type: VARCHAR(16777216)
        sample_values:
          - Requested to speak with  a spanish speaker
      - name: MESSAGE_SUBJECT
        description: The subject of the communication sent to the lead.
        expr: MESSAGE_SUBJECT
        data_type: VARCHAR(16777216)
        sample_values:
          - Leasing SMS - IB
          - Pay Rent
          - Move In
      - name: PRIMARY_LEAD_NAME
        description: The name of the primary lead responsible for communication.
        expr: PRIMARY_LEAD_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Ajza Reddy
          - Britney Curtis
      - name: RECEIVER_BCC_EMAIL_ADDRESS
        description: The email address of the person who received a blind carbon copy of the communication.
        expr: RECEIVER_BCC_EMAIL_ADDRESS
        data_type: VARCHAR(16777216)
      - name: RECEIVER_CC_EMAIL_ADDRESS
        description: The email address of the secondary recipient who will receive a copy of the communication, typically used for informational purposes.
        expr: RECEIVER_CC_EMAIL_ADDRESS
        data_type: VARCHAR(16777216)
        sample_values:
          - jacksoncollette5@gmail.com
      - name: RECEIVER_EMAIL_ADDRESS
        description: The email address of the person or entity that received the communication.
        expr: RECEIVER_EMAIL_ADDRESS
        data_type: VARCHAR(16777216)
        sample_values:
          - gecanto@theofficegurus.biz
          - jlbarclay14@gmail.com
          - ssyearwood@theofficegurus.biz
      - name: RECEIVER_FIRST_NAME
        description: The first name of the person receiving the communication.
        expr: RECEIVER_FIRST_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Valencia
          - Shanita
      - name: RECEIVER_LAST_NAME
        description: The last name of the person who received the communication.
        expr: RECEIVER_LAST_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Smith
          - Harmon
      - name: RECEIVER_PHONE_NUMBER
        description: The phone number of the intended recipient of a communication or notification.
        expr: RECEIVER_PHONE_NUMBER
        data_type: VARCHAR(16777216)
        sample_values:
          - '3528575456'
          - '4783634721'
          - '4052741012'
      - name: RELATED_INTERACTION_FIRST_RESPONSE_DTM
        description: The date and time when the lead first responded to a communication from the company.
        expr: RELATED_INTERACTION_FIRST_RESPONSE_DTM
        data_type: VARCHAR(16777216)
      - name: RELATED_INTERACTION_RESOLVE_DTM
        description: Date and time when the related interaction was resolved.
        expr: RELATED_INTERACTION_RESOLVE_DTM
        data_type: VARCHAR(16777216)
      - name: SENDER_BCC_EMAIL_ADDRESS
        description: The email address of the sender that was blind carbon copied on the communication.
        expr: SENDER_BCC_EMAIL_ADDRESS
        data_type: VARCHAR(16777216)
      - name: SENDER_CC_EMAIL_ADDRESS
        description: The email address of the sender who was copied on the communication.
        expr: SENDER_CC_EMAIL_ADDRESS
        data_type: VARCHAR(16777216)
      - name: SENDER_EMAIL_ADDRESS
        description: The email address of the sender of the communication.
        expr: SENDER_EMAIL_ADDRESS
        data_type: VARCHAR(16777216)
        sample_values:
          - npalma@gurusv.onmicrosoft.com
          - bzimmermann@kairosliving.com
          - gkenyon@kairosliving.com
      - name: SENDER_FIRST_NAME
        description: The first name of the sender in a lead communication.
        expr: SENDER_FIRST_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Paige
          - Caitlyn
          - Lirien
      - name: SENDER_LAST_NAME
        description: The last name of the sender in a lead communication.
        expr: SENDER_LAST_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Johnson
          - Ruiz
          - Malik
      - name: SENDER_PHONE_NUMBER
        description: The phone number of the sender who initiated the communication.
        expr: SENDER_PHONE_NUMBER
        data_type: VARCHAR(16777216)
        sample_values:
          - '3523615833'
          - '8065766911'
      - name: SOURCE
        description: The source of the lead communication, indicating the platform or system through which the lead was generated, such as a call center software or customer support tool.
        expr: SOURCE
        data_type: VARCHAR(16777216)
        sample_values:
          - Five9
          - InContact
          - FreshDesk
      - name: SUPPORT_EMAIL_ADDRESS
        description: The email address used for support-related communication with customers.
        expr: SUPPORT_EMAIL_ADDRESS
        data_type: VARCHAR(16777216)
        sample_values:
          - kairoslivingcompayments@kairosliving.freshdesk.com
          - kairoslivingcomsupport@kairosliving.freshdesk.com
    time_dimensions:
      - name: COMMUNICATION_DTM_CST
        description: Date and time when the lead communication was sent or received.
        expr: COMMUNICATION_DTM_CST
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2022-03-12T13:25:22.257+0000
          - 2023-01-29T19:00:14.560+0000
          - 2022-10-27T18:17:49.003+0000
      - name: COMMUNICATION_DTM_UTC
        description: Date and time of when the lead communication occurred in Coordinated Universal Time (UTC).
        expr: COMMUNICATION_DTM_UTC
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2023-07-06T14:20:51.733+0000
          - 2022-03-01T15:12:56.043+0000
          - 2021-07-27T15:23:53.467+0000
      - name: ETL_INSERTED_DTM
        description: The date and time when the lead communication record was inserted into the system through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:58.788+0000
      - name: RELATED_INTERACTION_END_DTM
        description: Date and time when the related interaction with the lead ended.
        expr: RELATED_INTERACTION_END_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2022-07-28T22:57:21.927+0000
          - 2022-11-29T19:56:25.143+0000
          - 2022-09-19T00:26:10.677+0000
      - name: RELATED_INTERACTION_START_DTM
        description: Date and time when the related interaction started.
        expr: RELATED_INTERACTION_START_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2021-07-14T00:44:48.917+0000
          - 2021-11-03T17:14:50.050+0000
          - 2022-03-26T19:43:43.903+0000
    facts:
      - name: LEAD_COMMUNICATION_KEY
        description: Unique identifier for a lead communication event.
        expr: LEAD_COMMUNICATION_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '8075481577687233687'
          - '2247143183748749338'
          - '5653928535162134368'
      - name: LEAD_KEY
        description: Unique identifier for a lead in the communication process.
        expr: LEAD_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-4325191114034516180'
          - '4460975296279774298'
          - '4692023598024268622'
    primary_key:
      columns:
        - LEAD_COMMUNICATION_KEY
    unique_keys:
      - columns:
          - LEAD_KEY
  - name: LEASE
    description: This table stores information about individual leases for rental properties, including lease details, resident information, lease terms, rent amounts, and dates related to the lease, as well as metadata for data tracking and auditing purposes.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: LEASE
    dimensions:
      - name: ETL_INSERTED_BY
        description: The user or process that inserted the lease record into the system.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: LEASE_CLASSIFICATION
        description: The type of lease agreement in place, indicating whether the lease is a new agreement, a renewal of an existing agreement, or a month-to-month arrangement.
        expr: LEASE_CLASSIFICATION
        data_type: VARCHAR(16777216)
        sample_values:
          - Renewed Lease
          - Month to Month Lease
          - New Lease
      - name: LEASE_STATUS
        description: The current status of a lease agreement, indicating whether it is currently active (Current), has been completed (Final), or has expired (Past).
        expr: LEASE_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Final
          - Current
          - Past
      - name: RESIDENT_CODE
        description: Unique identifier for the resident or tenant associated with the lease.
        expr: RESIDENT_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - t0001024
          - t0005470
          - t0020241
      - name: RESIDENT_STATUS
        description: The current status of the resident in relation to the lease, indicating whether they are a current resident, an applicant for a lease, or in the process of being evicted.
        expr: RESIDENT_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Current
          - Applicant
          - Eviction
      - name: YARDI_PROPERTY_CODE
        description: A unique identifier for a property in the Yardi system, used to track and manage lease information.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0002061
          - h0001788
          - h0003397
    time_dimensions:
      - name: ETL_INSERTED_DTM
        description: The date and time when the lease record was inserted into the system through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:18.357+0000
      - name: LEASE_END_DATE
        description: The date and time when the lease agreement is set to expire.
        expr: LEASE_END_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2023-08-25T00:00:00.000+0000
          - 2022-08-18T00:00:00.000+0000
          - 2019-11-21T00:00:00.000+0000
      - name: LEASE_RENEWAL_DATE
        description: The date and time when the lease was renewed.
        expr: LEASE_RENEWAL_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2022-03-14T09:34:35.000+0000
          - 2024-04-18T09:18:34.000+0000
      - name: LEASE_SIGN_DATE
        description: Date when the lease agreement was signed.
        expr: LEASE_SIGN_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2021-05-04T00:00:00.000+0000
          - 2022-05-20T00:00:00.000+0000
          - 2023-03-31T00:00:00.000+0000
      - name: LEASE_START_DATE
        description: The date and time when the lease agreement began.
        expr: LEASE_START_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2023-09-02T00:00:00.000+0000
          - 2023-10-09T00:00:00.000+0000
          - 2021-06-02T00:00:00.000+0000
      - name: MOVE_IN_DATE
        description: Date when the tenant moved into the leased property.
        expr: MOVE_IN_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2023-12-03T00:00:00.000+0000
          - 2023-11-13T00:00:00.000+0000
          - 2023-05-03T00:00:00.000+0000
      - name: MOVE_OUT_DATE
        description: Date when the tenant is scheduled to move out of the leased property.
        expr: MOVE_OUT_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2022-06-17T00:00:00.000+0000
          - 2024-02-29T00:00:00.000+0000
          - 2024-01-31T00:00:00.000+0000
    facts:
      - name: ADDITIONAL_RENT
        description: Additional rent paid by the lessee in addition to the base rent, which may include charges for services, utilities, or other expenses.
        expr: ADDITIONAL_RENT
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '19.98'
          - '77.46'
          - '4.00'
      - name: AMENITY_FEE
        description: A monthly fee charged to residents for access to community amenities such as a pool, gym, or clubhouse.
        expr: AMENITY_FEE
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '65.00'
          - '99.00'
          - '75.00'
      - name: BASE_RENT
        description: The monthly base rent amount paid by the lessee to the lessor for the use of the leased property.
        expr: BASE_RENT
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '1830.00'
          - '1165.00'
          - '1949.00'
      - name: LEASE_ID
        description: Unique identifier for a lease agreement.
        expr: LEASE_ID
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '62250'
          - '46662'
          - '62403'
      - name: LEASE_KEY
        description: Unique identifier for a lease agreement.
        expr: LEASE_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '1811583673822268662'
          - '-1673376948435953899'
          - '-7108302357195452030'
      - name: LEASE_NUMBER
        description: A unique identifier assigned to a lease agreement, used to distinguish it from other leases.
        expr: LEASE_NUMBER
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '3'
          - '2'
      - name: LEASE_TERM_MONTHS
        description: The number of months the lease agreement is in effect.
        expr: LEASE_TERM_MONTHS
        data_type: NUMBER(17,0)
        access_modifier: public_access
        sample_values:
          - '36'
          - '892'
          - '860'
      - name: MONTH_TO_MONTH_RENT
        description: The monthly rent amount for a month-to-month lease agreement.
        expr: MONTH_TO_MONTH_RENT
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '373.24'
          - '96.77'
          - '135.48'
      - name: PET_RENT
        description: The monthly rent paid by the tenant for pets, if applicable.
        expr: PET_RENT
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '23.39'
          - '100.00'
          - '50.00'
      - name: PROPERTY_ID
        description: Unique identifier for a specific property in the leasing portfolio.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '2701'
          - '9479'
          - '4780'
      - name: PROPERTY_KEY
        description: Unique identifier for a property in the system, used to link lease information to the corresponding property details.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-4367975397190195052'
          - '-3936399226477253945'
          - '1622535193014904252'
      - name: RENT
        description: The monthly rent amount paid by the lessee for the lease.
        expr: RENT
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '2344.00'
          - '1444.00'
          - '1995.00'
      - name: RESIDENT_ID
        description: Unique identifier for the resident associated with the lease.
        expr: RESIDENT_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '60549'
          - '65709'
          - '54109'
      - name: RESIDENT_KEY
        description: Unique identifier for the resident associated with the lease.
        expr: RESIDENT_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '1457133805817290640'
          - '-4885363594000012827'
          - '-1460725123065866395'
      - name: SHORT_TERM_LEASE_RENT
        description: The monthly rent amount charged for a short-term lease agreement.
        expr: SHORT_TERM_LEASE_RENT
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '200.00'
          - '150.00'
          - '110.00'
      - name: UNIT_ID
        description: Unique identifier for a specific rental unit within a property.
        expr: UNIT_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '9167'
          - '5999'
          - '9844'
    primary_key:
      columns:
        - LEASE_KEY
    unique_keys:
      - columns:
          - PROPERTY_KEY
      - columns:
          - RESIDENT_KEY
  - name: LEASE_SEGMENT
    description: This table stores information about individual segments of a lease agreement, including the lease details, resident information, and financial charges associated with the lease segment, such as rent, amenities, concessions, pet rent, and short-term lease fees.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: LEASE_SEGMENT
    dimensions:
      - name: ETL_INSERTED_BY
        description: The user or process that inserted the lease segment record into the database.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: YARDI_PROPERTY_CODE
        description: A unique identifier for a property in the Yardi system, used to track and manage lease segments.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0001868
          - h0004476
          - h0003470
    time_dimensions:
      - name: ETL_INSERTED_DTM
        description: The date and time when the lease segment record was inserted into the system through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:37.423+0000
      - name: LEASE_SEGMENT_END_DATE
        description: The date on which a lease segment is scheduled to end.
        expr: LEASE_SEGMENT_END_DATE
        data_type: DATE
        sample_values:
          - '2023-02-28'
          - '2022-05-31'
          - '2025-07-31'
      - name: LEASE_SEGMENT_START_DATE
        description: The date on which a lease segment begins.
        expr: LEASE_SEGMENT_START_DATE
        data_type: DATE
        sample_values:
          - '2021-04-01'
          - '2025-04-01'
          - '2023-04-01'
    facts:
      - name: AVG_MONTH_TO_MONTH_CHARGES_CHARGED
        description: The average monthly charges billed to a customer for a specific lease segment over a period of time.
        expr: AVG_MONTH_TO_MONTH_CHARGES_CHARGED
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '176242.47'
          - '71123.17'
          - '1174550.00'
      - name: AVG_MONTHLY_CONCESSIONS_CHARGED
        description: The average monthly concessions charged to a lease, representing the amount of revenue concession given to a lessee on a monthly basis.
        expr: AVG_MONTHLY_CONCESSIONS_CHARGED
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '-897.50'
          - '0.00'
          - '22740.00'
      - name: AVG_MONTHLY_PET_RENT_CHARGED
        description: The average monthly rent charged to tenants for pets.
        expr: AVG_MONTHLY_PET_RENT_CHARGED
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '2458.33'
          - '1518.75'
          - '625.00'
      - name: AVG_MONTHLY_SHORT_TERM_LEASE_FEES_CHARGED
        description: The average monthly fees charged to tenants for short-term leases.
        expr: AVG_MONTHLY_SHORT_TERM_LEASE_FEES_CHARGED
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '5430.28'
          - '3157486.08'
          - '25089.99'
      - name: LEASE_ID
        description: Unique identifier for a lease agreement.
        expr: LEASE_ID
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '29349'
          - '28720'
          - '45317'
      - name: LEASE_KEY
        description: Unique identifier for a lease agreement, used to distinguish one lease from another.
        expr: LEASE_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-5161693948209958826'
          - '-7019934993278122265'
          - '7315305516317880274'
      - name: LEASE_SEGMENT_KEY
        description: Unique identifier for a specific segment of a lease agreement, used to distinguish between different segments of the same lease.
        expr: LEASE_SEGMENT_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-1374651641647151119'
          - '3720260386884923872'
          - '-5212617974594430881'
      - name: LEASE_SEGMENT_NUMBER
        description: A unique identifier for a segment of a lease, used to distinguish between multiple segments of the same lease agreement.
        expr: LEASE_SEGMENT_NUMBER
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '2'
          - '1'
          - '3'
      - name: MONTHLY_AMENITIES_CHARGED
        description: Monthly Amenities Charged represents the total amount of monthly fees or charges associated with amenities, such as utilities, services, or facilities, that are billed to the lessee as part of the lease agreement.
        expr: MONTHLY_AMENITIES_CHARGED
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '53244.00'
          - '1105.00'
          - '3306.00'
      - name: MONTHLY_RENT_CHARGED
        description: The monthly rent amount charged to the lessee for the lease segment.
        expr: MONTHLY_RENT_CHARGED
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '2035.00'
          - '2462.00'
          - '1722.00'
      - name: PROPERTY_ID
        description: Unique identifier for a specific property in the companys portfolio.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '9969'
          - '2976'
          - '10263'
      - name: PROPERTY_KEY
        description: Unique identifier for a property in the system, used to link lease segments to their corresponding properties.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '4626469852152864137'
          - '-2060232971374705433'
          - '-40121339506284776'
      - name: RESIDENT_ID
        description: Unique identifier for the resident associated with the lease segment.
        expr: RESIDENT_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '75828'
          - '59357'
          - '38986'
      - name: RESIDENT_KEY
        description: Unique identifier for a resident in the system, used to link lease segments to the corresponding residents information.
        expr: RESIDENT_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '3265124007653040167'
          - '-1288003904521170778'
          - '-8739997322318417601'
    primary_key:
      columns:
        - LEASE_SEGMENT_KEY
  - name: PROPERTY
    description: The table contains records of real estate properties. Each record represents a single property and includes details about its location, ownership, and investment characteristics.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: PROPERTY
    dimensions:
      - name: ACQUISITION_SOURCE
        description: The source from which the property was acquired.
        expr: ACQUISITION_SOURCE
        data_type: VARCHAR(16777216)
        sample_values:
          - Portfolio (Quest)
          - Portfolio (Alamo Buys)
          - Homebuilder (Toulouse Developments)
      - name: ACQUISITION_STATUS
        description: The status of the property at the time of acquisition.
        expr: ACQUISITION_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Purchased Occupied Needs Rehab
          - Purchased Vacant Needs Rehab
          - Purchased Occupied No Rehab
      - name: ACQUISITION_TYPE
        description: The type of property acquisition.
        expr: ACQUISITION_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - New Build
          - One Off
          - Portfolio
      - name: ADDRESS
        description: Street addresses of properties.
        expr: ADDRESS
        data_type: VARCHAR(16777216)
        sample_values:
          - DNU 1014 Piney Woods Rd
          - 68 Dynasty Ln
          - 165 Allentown Way
      - name: BASEMENT
        description: Indication of whether the property has a basement.
        expr: BASEMENT
        data_type: VARCHAR(16777216)
        sample_values:
          - 'No'
          - 'Yes'
      - name: CITY
        description: The name of a city.
        expr: CITY
        data_type: VARCHAR(16777216)
        sample_values:
          - Killeen
          - Huntsville
          - Cartersville
      - name: COMMUNITY_SUBDIVISION
        description: The name of the community or subdivision where the property is located.
        expr: COMMUNITY_SUBDIVISION
        data_type: VARCHAR(16777216)
        sample_values:
          - Emerald Forest
          - The Chateaus
          - Spencers Woods
      - name: COUNTY
        description: County names.
        expr: COUNTY
        data_type: VARCHAR(16777216)
        sample_values:
          - Davidson
          - Columbia
      - name: DEAL_NAME
        description: The name of the real estate development or property deal.
        expr: DEAL_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - LGI 34
          - LGI Bridgewood Coves 15
          - ResiBuilt
      - name: DIRECT_OWNER
        description: The name of the direct owner of the property.
        expr: DIRECT_OWNER
        data_type: VARCHAR(16777216)
        sample_values:
          - SFR KL MS Borrower 1 LLC
          - CF KL Assets 2023-1 LLC
          - CF KL Assets 2019-1 LLC
      - name: DISPOSITION_STATUS
        description: The current status of the propertys disposition.
        expr: DISPOSITION_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Pending Disposition
      - name: ECONOMIC_OCCUPANCY_STATUS
        description: The economic occupancy status of a property, indicating whether it is occupied, vacant, or has a lease in place.
        expr: ECONOMIC_OCCUPANCY_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Lease in Place
          - Occupied
          - Vacant
      - name: ETL_INSERTED_BY
        description: The user who inserted the data during the Extract, Transform, Load process.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: FLOORPLAN
        description: The name or description of a floor plan.
        expr: FLOORPLAN
        data_type: VARCHAR(16777216)
        sample_values:
          - AUBURN
          - Beaumont
          - Juniper
      - name: FUND
        description: The name of the investment fund.
        expr: FUND
        data_type: VARCHAR(16777216)
        sample_values:
          - SFR KL JV II LLC
          - SFR KL JV LLC
      - name: HOA
        description: Whether the property has a homeowners association.
        expr: HOA
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: INVESTMENT_TYPE
        description: The type of investment made in a property.
        expr: INVESTMENT_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - Rent
      - name: LATEST_VALUATION_TYPE
        description: The type of valuation method used for the propertys latest valuation.
        expr: LATEST_VALUATION_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - Goldman Sachs BPO
          - Met Life Desktop Appraisals
          - BPO
      - name: LATITUDE
        description: Geographic latitude coordinates.
        expr: LATITUDE
        data_type: VARCHAR(16777216)
        sample_values:
          - '35.133934'
          - '35.19918'
          - '35.8752518'
      - name: LEGAL_ENTITY
        description: The name of the legal entity associated with the property.
        expr: LEGAL_ENTITY
        data_type: VARCHAR(16777216)
        sample_values:
          - CF KL Assets 2023-1 LLC
          - CF KL Assets 2019-3 LLC
          - CF KL Assets 2019-2 LLC
      - name: LENDER
        description: The name of the financial institution providing the loan.
        expr: LENDER
        data_type: VARCHAR(16777216)
        sample_values:
          - Morgan Stanley
          - Goldman Sachs
      - name: LEVELS
        description: The number of levels in a property.
        expr: LEVELS
        data_type: VARCHAR(16777216)
        sample_values:
          - '1'
          - '2'
      - name: LOCKBOX_CODE
        description: A unique identifier for a lockbox.
        expr: LOCKBOX_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - '3380'
          - '0951'
          - '2106'
      - name: LOCKBOX_INTERIOR_CODE
        description: A code describing the interior of a lockbox.
        expr: LOCKBOX_INTERIOR_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - '6431'
          - '9351'
          - '8822'
      - name: LONGITUDE
        description: Geographic longitude coordinates.
        expr: LONGITUDE
        data_type: VARCHAR(16777216)
        sample_values:
          - '-87.5988876'
          - '-97.4620338'
          - '-97.7030411'
      - name: LOT
        description: A unique identifier for a parcel of land.
        expr: LOT
        data_type: VARCHAR(16777216)
        sample_values:
          - '332'
          - '172'
      - name: MAILBOX_INFORMATION
        description: Location information for mailboxes.
        expr: MAILBOX_INFORMATION
        data_type: VARCHAR(16777216)
        sample_values:
          - Cluster,Box 2 No 18
          - 'Cluster #822'
      - name: MARKET_MSA
        description: Metropolitan Statistical Area name.
        expr: MARKET_MSA
        data_type: VARCHAR(16777216)
        sample_values:
          - Amarillo, TX MSA
          - Winston-Salem, NC MSA
          - Augusta-Richmond County, GA-SC MSA
      - name: MASTER_STATUS
        description: The current status of the propertys master record.
        expr: MASTER_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Stabilized Leased
          - Stabilized Marketing
      - name: ON_HOLD
        description: Indication of whether the property is currently on hold.
        expr: ON_HOLD
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: ON_HOLD_REASON
        description: The reason why a property is on hold.
        expr: ON_HOLD_REASON
        data_type: VARCHAR(16777216)
        sample_values:
          - Pest Control
          - Non-Leasable Asset
      - name: POOL
        description: Whether the property is part of a pool.
        expr: POOL
        data_type: VARCHAR(16777216)
        sample_values:
          - 'No'
          - 'Yes'
      - name: PROPERTY_STATUS
        description: The current status of the property.
        expr: PROPERTY_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Vacant Unrented Ready
          - Notice Unrented
          - Occupied No Notice
      - name: PROPERTY_TYPE
        description: The type of property, such as single-family residence or townhouse.
        expr: PROPERTY_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - SFR
          - Townhouse
      - name: REGION
        description: Geographic region.
        expr: REGION
        data_type: VARCHAR(16777216)
        sample_values:
          - Midwest
          - Southeast
      - name: RENT_CAFE_PROPERTY_CODE
        description: A unique identifier for a property in the Rent Cafe system.
        expr: RENT_CAFE_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - p1284024
          - p1552017
          - p1203196
      - name: RENT_CAFE_PROPERTY_ID
        description: Unique identifier for a property listed on the Rent Cafe platform.
        expr: RENT_CAFE_PROPERTY_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - '1475422'
          - '1460024'
          - '1372772'
      - name: RENT_CHECK_PROPERTY_ID
        description: Unique identifier for a property used for rent checks.
        expr: RENT_CHECK_PROPERTY_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - wI30lmHq6AL125nU8S4R
          - US5HfqtDUg30qADfH6d5
          - CDSvgYyi9s5zjgljhr4X
      - name: RENTCHECK_URL
        description: URLs for rent checks.
        expr: RENTCHECK_URL
        data_type: VARCHAR(16777216)
        sample_values:
          - https://app.getrentcheck.com/properties/d326Bsv60nzDGK4JnhRL
          - https://app.getrentcheck.com/properties/t18s51jXe3rXuz2anqTf
          - https://app.getrentcheck.com/properties/2MZfDfZOeDHm4j4KxRJk
      - name: RENTLY_ASSET_ID
        description: A unique identifier for a rental asset.
        expr: RENTLY_ASSET_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - '144548'
          - '177908'
          - '98411'
      - name: RENTLY_ASSET_URL
        description: The URL of the rental asset.
        expr: RENTLY_ASSET_URL
        data_type: VARCHAR(16777216)
        sample_values:
          - https://app2.keyless.rocks/properties/33951
          - https://app2.keyless.rocks/properties/91719
          - https://app2.keyless.rocks/properties/103053
      - name: RENTLY_IMAGES
        description: URLs of images associated with the property.
        expr: RENTLY_IMAGES
        data_type: VARIANT
        sample_values:
          - |-
            [
              "https://s3.amazonaws.com/Rently_dev/images/54181038/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181041/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181039/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181040/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181042/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181043/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181044/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181045/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181046/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181047/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181048/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181049/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181050/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181051/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181052/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181053/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181054/large",
              "https://s3.amazonaws.com/Rently_dev/images/54181055/large"
            ]
          - |-
            [
              "https://s3.amazonaws.com/Rently_dev/images/52891796/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891797/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891798/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891799/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891800/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891801/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891802/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891803/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891804/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891805/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891806/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891807/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891808/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891809/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891810/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891811/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891812/large",
              "https://s3.amazonaws.com/Rently_dev/images/52891813/large",
              "https://s3.amazonaws.com/Rently_dev/images/52844390/large"
            ]
          - |-
            [
              "https://s3.amazonaws.com/Rently_dev/images/52860322/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860323/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860324/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860325/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860326/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860327/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860328/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860329/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860330/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860331/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860332/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860333/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860334/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860335/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860336/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860337/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860338/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860339/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860340/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860341/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860342/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860343/large",
              "https://s3.amazonaws.com/Rently_dev/images/52860344/large"
            ]
      - name: RENTLY_PROPERTY_ID
        description: A unique identifier for a rental property.
        expr: RENTLY_PROPERTY_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - '4529937'
          - '4695300'
      - name: RENTLY_STATUS
        description: The current rental status of a property.
        expr: RENTLY_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Auto Showing
          - Inactive
      - name: RENTLY_URL
        description: The URL of the property listing on the Rently website.
        expr: RENTLY_URL
        data_type: VARCHAR(16777216)
        sample_values:
          - https://homes.rently.com/homes-for-rent/properties/4672924?source=export&companyID=22411
          - https://homes.rently.com/homes-for-rent/properties/4627119?source=export&companyID=22411
      - name: SALESFORCE_HOME_ID
        description: Unique identifier for a Salesforce home.
        expr: SALESFORCE_HOME_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - a0T3h00000FKeq5EAD
          - a0T3h000000SsqgEAC
          - a0T3h00000FKezGEAT
      - name: SECURITIZATION_DATE
        description: The date on which a property was securitized.
        expr: SECURITIZATION_DATE
        data_type: VARCHAR(16777216)
        sample_values:
          - 8/27/2021
      - name: SERVICE_AREA
        description: Geographic areas where services are provided.
        expr: SERVICE_AREA
        data_type: VARCHAR(16777216)
        sample_values:
          - Macon, GA
          - Jasper, AL
      - name: STATE
        description: The two-letter code representing the state in the United States.
        expr: STATE
        data_type: VARCHAR(16777216)
        sample_values:
          - AL
          - TX
          - LA
      - name: TAX_PIN
        description: Unique identifier assigned to a property for tax purposes.
        expr: TAX_PIN
        data_type: VARCHAR(16777216)
        sample_values:
          - 8012-1437-40
          - '31762270'
          - '148641730'
      - name: YARDI_PROPERTY_CODE
        description: A unique identifier for a property in the Yardi system.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0000215
          - h0004491
          - h0004552
      - name: YARDI_URL
        description: URLs linking to Yardi property pages.
        expr: YARDI_URL
        data_type: VARCHAR(16777216)
        sample_values:
          - https://www.yardipca.com/75881kairospc/pages/UnitSwitch.aspx?UnitId=5450
          - https://www.yardipca.com/75881kairospc/pages/UnitSwitch.aspx?UnitId=5550
          - https://www.yardipca.com/75881kairospc/pages/UnitSwitch.aspx?UnitId=2538
      - name: ZIP_CODE
        description: United States postal zip codes.
        expr: ZIP_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - '36869'
          - '78132'
          - '31216'
    time_dimensions:
      - name: ACQUISITION_DATE
        description: The date when the property was acquired.
        expr: ACQUISITION_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2020-01-17T00:00:00.000+0000
          - 2021-11-23T00:00:00.000+0000
          - 2022-01-28T00:00:00.000+0000
      - name: DISPOSITION_DATE
        description: The date on which the property was disposed of.
        expr: DISPOSITION_DATE
        data_type: TIMESTAMP_NTZ(9)
      - name: ETL_INSERTED_DTM
        description: The date and time when the record was inserted into the database.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:20.606+0000
      - name: FINANCED_DATE
        description: The date on which the property was financed.
        expr: FINANCED_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2024-01-16T00:00:00.000+0000
          - 2020-12-11T00:00:00.000+0000
          - 2023-10-23T00:00:00.000+0000
      - name: IN_SERVICE_DATE
        description: The date when the property was put into service.
        expr: IN_SERVICE_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2020-01-17T00:00:00.000+0000
          - 2022-06-17T00:00:00.000+0000
          - 2023-10-01T00:00:00.000+0000
      - name: INITIAL_REHAB_COMPLETION_DATE
        description: The date when the initial rehabilitation was completed.
        expr: INITIAL_REHAB_COMPLETION_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2021-03-26T00:00:00.000+0000
          - 2025-01-08T00:00:00.000+0000
          - 2021-06-02T00:00:00.000+0000
      - name: LATEST_VALUATION_DATE
        description: The date of the most recent property valuation.
        expr: LATEST_VALUATION_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2023-05-19T00:00:00.000+0000
          - 2024-04-12T00:00:00.000+0000
          - 2024-07-28T00:00:00.000+0000
      - name: MASTER_STATUS_START_DATE
        description: The date and time when the master status started.
        expr: MASTER_STATUS_START_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2022-10-20T00:00:00.000+0000
          - 2023-06-26T00:00:00.000+0000
          - 2022-10-31T00:00:00.000+0000
      - name: ON_HOLD_START_DATE
        description: The date when the property was put on hold.
        expr: ON_HOLD_START_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-08-01T00:00:00.000+0000
          - 2025-08-08T00:00:00.000+0000
          - 2025-08-15T00:00:00.000+0000
      - name: PROPERTY_STATUS_START_DATE
        description: The date when the property status started.
        expr: PROPERTY_STATUS_START_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2023-10-01T00:00:00.000+0000
          - 2020-11-01T00:00:00.000+0000
          - 2024-09-12T00:00:00.000+0000
      - name: STABILIZATION_DATE
        description: The date when the property was stabilized.
        expr: STABILIZATION_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2020-06-19T00:00:00.000+0000
          - 2023-04-17T00:00:00.000+0000
          - 2022-06-17T00:00:00.000+0000
    facts:
      - name: BATHROOMS
        description: The number of bathrooms in a property.
        expr: BATHROOMS
        data_type: NUMBER(22,1)
        access_modifier: public_access
        sample_values:
          - '1.0'
          - '4.0'
          - '2.5'
      - name: BEDROOMS
        description: The number of bedrooms in a property.
        expr: BEDROOMS
        data_type: NUMBER(10,0)
        access_modifier: public_access
        sample_values:
          - '3'
          - '4'
          - '2'
      - name: DEBT_OUTSTANDING
        description: The outstanding debt amount.
        expr: DEBT_OUTSTANDING
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '144067.62'
          - '173849.59'
          - '188514.44'
      - name: INVESTMENT_BASIS
        description: The original investment amount in a property.
        expr: INVESTMENT_BASIS
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '226745.89'
          - '319547.50'
          - '245069.47'
      - name: LATEST_VALUATION
        description: The most recent valuation of a property.
        expr: LATEST_VALUATION
        data_type: NUMBER(10,2)
        access_modifier: public_access
        sample_values:
          - '217000.00'
          - '300000.00'
          - '270821.63'
      - name: LOT_SIZE
        description: The size of the property lot.
        expr: LOT_SIZE
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '5597.46'
          - '10149.48'
          - '8024.00'
      - name: PROPERTY_ID
        description: A unique identifier for a property.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '6324'
          - '7105'
          - '4809'
      - name: PROPERTY_KEY
        description: A unique identifier for a property.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-7752978955795293187'
          - '2039760665913151708'
          - '-7760443470990871302'
      - name: PURCHASE_PRICE
        description: The purchase price of a property.
        expr: PURCHASE_PRICE
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '251889.00'
          - '254850.00'
          - '245723.65'
      - name: SQUARE_FEET
        description: The total area of a property measured in square feet.
        expr: SQUARE_FEET
        data_type: NUMBER(22,0)
        access_modifier: public_access
        sample_values:
          - '1175'
          - '2643'
          - '1624'
      - name: UNIT_ID
        description: A unique identifier for a unit.
        expr: UNIT_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '5946'
          - '8315'
          - '7255'
      - name: YARDI_EXCLUDED_IND
        description: Indicator of whether a property is excluded from Yardi.
        expr: YARDI_EXCLUDED_IND
        data_type: NUMBER(1,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '0'
      - name: YEAR_BUILT
        description: The year in which the property was built.
        expr: YEAR_BUILT
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '2023'
          - '2020'
    primary_key:
      columns:
        - PROPERTY_KEY
  - name: PROPERTY_DEVICE
    description: This table stores information about devices installed at various properties, including device details, status, and settings, as well as the property and hub to which they are associated, allowing for tracking and management of device performance and maintenance.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: PROPERTY_DEVICE
    dimensions:
      - name: BATTERY_STATUS
        description: The current state of the devices battery, such as charging, discharging, full, or empty.
        expr: BATTERY_STATUS
        data_type: VARCHAR(16777216)
      - name: CODE_STATUS
        description: The current status of the property, such as Active, Inactive, Sold, or Under Construction.
        expr: CODE_STATUS
        data_type: VARCHAR(16777216)
      - name: CONNECT_STATUS
        description: The current connection status of a device, indicating whether it is online, offline, or in a transitional state.
        expr: CONNECT_STATUS
        data_type: VARCHAR(16777216)
      - name: COOLING_SETPOINT
        description: The temperature setting for the cooling system, in degrees Fahrenheit, that the device is programmed to maintain.
        expr: COOLING_SETPOINT
        data_type: VARCHAR(16777216)
        sample_values:
          - '76'
      - name: DEVICE_ERRORS
        description: The DEVICE_ERRORS dimension represents the type of error that occurred on a device, allowing for analysis and tracking of device-related issues.
        expr: DEVICE_ERRORS
        data_type: VARCHAR(16777216)
      - name: DEVICE_ID
        description: Unique identifier for a device, used to distinguish one device from another.
        expr: DEVICE_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - c92c4c5f-9dcd-4fe8-8a01-20e4b89a78f3
          - c9eb41d6-bf6b-4b06-ad5f-e5612606e355
      - name: DEVICE_NAME
        description: The type of device associated with a property, such as a lock or thermostat.
        expr: DEVICE_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - lock-60
          - thermostat
      - name: DEVICE_SOURCE
        description: The source of the device, indicating whether the device is rented or owned by the user.
        expr: DEVICE_SOURCE
        data_type: VARCHAR(16777216)
        sample_values:
          - RENTLY
      - name: DEVICE_STATE
        description: The current state or status of a device, such as active, inactive, online, offline, or maintenance mode.
        expr: DEVICE_STATE
        data_type: VARCHAR(16777216)
      - name: DEVICE_TYPE
        description: The type of device being used, such as a security device or a lock.
        expr: DEVICE_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - security
          - lock
      - name: ETL_INSERTED_BY
        description: The user or process that inserted the record into the table during the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: HEATING_SETPOINT
        description: The temperature setting for the heating system, representing the desired indoor temperature that the heating system aims to maintain.
        expr: HEATING_SETPOINT
        data_type: VARCHAR(16777216)
        sample_values:
          - '63'
      - name: HUB_ID
        description: Unique identifier for the devices hub.
        expr: HUB_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - 4f151961-bcc7-41fb-a691-ba399232ea46
          - 0fb860f1-ac1a-4e07-a141-d5a631a7f6ad
          - f730da29-eceb-406e-8b27-89eed3d8818c
      - name: HUB_SERIAL_NUMBER
        description: Unique identifier for a USB hub device.
        expr: HUB_SERIAL_NUMBER
        data_type: VARCHAR(16777216)
        sample_values:
          - '12068471'
          - '50155'
          - '47554'
      - name: HUB_STATUS
        description: The date and time when a device was last reported as being offline.
        expr: HUB_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Offline - 08/09/2025 09:11am
          - Offline - 07/28/2025 11:18pm
          - Offline - 03/28/2025 11:45pm
      - name: MANUFACTURER
        description: The manufacturer of the device.
        expr: MANUFACTURER
        data_type: VARCHAR(16777216)
        sample_values:
          - 2GIG Technologies
          - Honeywell
      - name: OPERATING_STATUS
        description: The current state of the device, indicating whether it is currently operational or not.
        expr: OPERATING_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Off'
      - name: PRODUCT_NAME
        description: The name of the product or device, such as a thermostat or lock model, as reported by the device itself.
        expr: PRODUCT_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Thermostat(700 series)
          - Yale YRD 430/634-ZW3
      - name: PROPERTY_DEVICE_KEY
        description: Unique identifier for a device.
        expr: PROPERTY_DEVICE_KEY
        data_type: NUMBER(19,0)
        sample_values:
          - '-5950979649547247704'
          - '-5131079495039845701'
          - '-8542331271913510843'
      - name: PROPERTY_ID
        description: Unique identifier for a device in the property management system.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        sample_values:
          - '10571'
          - '3421'
          - '666'
      - name: PROPERTY_KEY
        description: Unique identifier for a device, used to track and distinguish individual devices across the system.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        sample_values:
          - '-237937233818785496'
          - '8901318507603753955'
          - '3692721474109850236'
      - name: ROOM_TEMPERATURE
        description: The current temperature of the room in which the device is located, measured in degrees Fahrenheit.
        expr: ROOM_TEMPERATURE
        data_type: NUMBER(38,0)
        sample_values:
          - '74'
          - '76'
          - '73'
      - name: SIGNAL_STRENGTH
        description: The strength of the signal received by the device, typically measured in decibels (dB) or a percentage, indicating the quality of the connection or reception.
        expr: SIGNAL_STRENGTH
        data_type: VARCHAR(16777216)
      - name: VACANCY_STATUS
        description: The current status of a propertys vacancy, indicating whether it is available for rent or lease, occupied, or in a state of transition.
        expr: VACANCY_STATUS
        data_type: VARCHAR(16777216)
      - name: YARDI_PROPERTY_CODE
        description: A unique identifier for a property in the Yardi system.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0001051
          - h0004090
          - h0001427
    time_dimensions:
      - name: DEVICE_LAST_UPDATE_DTM
        description: The date and time when the device was last updated.
        expr: DEVICE_LAST_UPDATE_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-10-09T05:53:43.355+0000
      - name: ETL_INSERTED_DTM
        description: The date and time when the device property record was inserted into the system through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:20.788+0000
    primary_key:
      columns:
        - PROPERTY_DEVICE_KEY
    unique_keys:
      - columns:
          - PROPERTY_KEY
  - name: PROPERTY_HOA
    description: This table stores information about Homeowners Associations (HOAs) for properties, including details about the HOAs management company, fees, amenities, and rules and regulations, as well as information about the propertys maintenance, utilities, and other features.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: PROPERTY_HOA
    dimensions:
      - name: AGE_RESTRICTIONS
        description: Indicates whether the property has any age restrictions, such as a minimum or maximum age requirement for residents.
        expr: AGE_RESTRICTIONS
        data_type: VARCHAR(16777216)
        sample_values:
          - 'No'
      - name: AMENITIES_DETAILS
        description: Amenities details and rules for homeowners and renters, including pool access, insurance requirements, and contact information for the HOA office.
        expr: AMENITIES_DETAILS
        data_type: VARCHAR(16777216)
        sample_values:
          - Email timbercreekestatesyukon@gmail.com for pool fob requests
          - 'Park |  Homeowner must have fire, liability, and extended coverage insurance '
          - 'Pool pass remains active unless payments are delinquent | New Pool card $25 applied to account and can be paid by owner or renter.  Owner must provide proof of lease, written approval for renter to obtain a pool card and confirm how the fee will be paid | CM must have resident information on file for tenants to receive amenity access.  Cards can be picked up at the HOA office located at: 3002 E. 56th Street, Indianapolis, IN 46220 or contact Anna Cardenas at: anna@ardsleymgmt.com or 317-253-1401.'
      - name: AMENITY_ACCESS_METHOD
        description: The method by which residents and guests access community amenities, such as a pool or fitness center, including the use of a key fob, access card, or no access method required (N/A).
        expr: AMENITY_ACCESS_METHOD
        data_type: VARCHAR(16777216)
        sample_values:
          - N/A
          - Fob
          - Card
      - name: AMENITY_ACCESS_REQUIRED
        description: Indicates whether access to amenities is required for a property within the homeowners association.
        expr: AMENITY_ACCESS_REQUIRED
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: APPLICATION_FEE
        description: The one-time fee charged to homeowners or buyers when submitting an application to the homeowners association (HOA) for approval, which may vary in amount depending on the specific HOA or property.
        expr: APPLICATION_FEE
        data_type: VARCHAR(16777216)
        sample_values:
          - '0'
          - '150'
          - '100'
      - name: ARC_APPROVAL_REQUIRED
        description: Indicates whether the homeowners association (HOA) requires approval from the Architectural Review Committee (ARC) for any exterior changes or modifications to a property.
        expr: ARC_APPROVAL_REQUIRED
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: ASSOCIATION_STATUS
        description: The current status of the homeowners association, indicating whether it is actively enforcing covenants, currently active but not enforcing covenants, or operating on a voluntary basis.
        expr: ASSOCIATION_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Covenant Controlled Only
          - Active
          - Voluntary
      - name: COMMUNITY_BUILDING
        description: Indicates whether the property has a community building, such as a clubhouse or recreation center, available for use by residents.
        expr: COMMUNITY_BUILDING
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: DEPOSIT_AMOUNT
        description: The amount of money required as a deposit for a property, with possible values being $0 or $200.
        expr: DEPOSIT_AMOUNT
        data_type: VARCHAR(16777216)
        sample_values:
          - '0'
          - '200'
      - name: DEPOSIT_REQUIRED
        description: Indicates whether a deposit is required for homeowners association (HOA) fees.
        expr: DEPOSIT_REQUIRED
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: DOG_PARK
        description: Indicates whether the property has a dog park facility available for residents.
        expr: DOG_PARK
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: ELECTRICITY_COMMON
        description: Indicates whether the property has common area electricity costs that are covered by the Homeowners Association (HOA).
        expr: ELECTRICITY_COMMON
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: ETL_INSERTED_BY
        description: The user or system account that inserted the record into the PROPERTY_HOA table during the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: GAS_COMMON
        description: Indicates whether the property has a common gas supply shared among units.
        expr: GAS_COMMON
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: GATE
        description: Indicates whether the property has a gate that controls access to the community.
        expr: GATE
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: GATE_ACCESS_METHOD_HOMEOWNER
        description: The method by which homeowners access the gated community, such as through a code, sticker, or other means.
        expr: GATE_ACCESS_METHOD_HOMEOWNER
        data_type: VARCHAR(16777216)
        sample_values:
          - N/A
          - TBD
          - Code/Sticker
      - name: GATE_CODE
        description: The type of gate code or access control method required to enter the propertys Homeowners Association (HOA) community.
        expr: GATE_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - N/A
          - TBD
          - Code/Sticker
      - name: GENERAL_PROPERTY_ADD_INFO
        description: Description of architectural changes or modifications that require approval from the Homeowners Association (HOA) or Architectural Review Committee (ARC), including the process and timeline for obtaining approval.
        expr: GENERAL_PROPERTY_ADD_INFO
        data_type: VARCHAR(16777216)
        sample_values:
          - ARC Modifications/Improvements must be approved such as fences and new buildings.
          - ARC Modifications/Improvements must be approved. If no response received in 30 days automatically approved.
          - ARC Improvements/Modifications must be approved. If no approval received after 30 days no approval is needed.
      - name: GOLF_COURSE
        description: Indicates whether the property has a golf course within the homeowners association (HOA) community.
        expr: GOLF_COURSE
        data_type: VARCHAR(16777216)
        sample_values:
          - 'No'
      - name: HOA_DETAILS
        description: This column stores information about the Homeowners Association (HOA) details for a property, including the type of HOA, management group, and any relevant dates or additional associations.
        expr: HOA_DETAILS
        data_type: VARCHAR(16777216)
        sample_values:
          - Stand Alone HOA per Mike Mullen with SBS Management Group 11/22/19
          - Master Association Coming 2020
          - Association of Poinciana Villages & Lake Marion Golf Resort Homeowners Association
      - name: HOA_NAME
        description: The name of the homeowners association (HOA) that manages the property.
        expr: HOA_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Centennial at Lake Carolina Association, Inc.
          - Heritage Oaks Homeowners Association
          - Villages of Cypress Lakes West
      - name: LANDSCAPE_COMMON_AREA_BY_HOA
        description: Indicates whether the Homeowners Association (HOA) is responsible for maintaining the common area landscaping.
        expr: LANDSCAPE_COMMON_AREA_BY_HOA
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: LANDSCAPE_HOA_MAINTAINED
        description: Indicates whether the homeowners association (HOA) is responsible for maintaining the landscape of the property.
        expr: LANDSCAPE_HOA_MAINTAINED
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: LANDSCAPE_PERSONAL_AREA_BY_HOA
        description: Indicates whether the homeowner is responsible for maintaining the landscape in their personal area within the HOA community.
        expr: LANDSCAPE_PERSONAL_AREA_BY_HOA
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: LEASING_FEE
        description: The amount charged by the propertys homeowners association (HOA) for leasing or renting out a unit, with possible values being $0, $500, or $100.
        expr: LEASING_FEE
        data_type: VARCHAR(16777216)
        sample_values:
          - '0'
          - '500'
          - '100'
      - name: MAILBOX_DETAILS
        description: Describes the arrangement for mailbox management and access within the propertys Homeowners Association (HOA).
        expr: MAILBOX_DETAILS
        data_type: VARCHAR(16777216)
        sample_values:
          - N/A
          - HOA manages mailboxes but access to the mailboxes is through the post office
          - Per USPS, HOA provides mailbox keys.
      - name: MAILBOX_MNGT_BY_HOA
        description: Indicates whether the Homeowners Association (HOA) is responsible for managing the mailboxes for the properties within the community.
        expr: MAILBOX_MNGT_BY_HOA
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: MAINTENANCE_DETAILS
        description: This column describes the maintenance responsibilities of the Homeowners Association (HOA) for each property, including what is covered by the HOA and what is the responsibility of the homeowner.
        expr: MAINTENANCE_DETAILS
        data_type: VARCHAR(16777216)
        sample_values:
          - The HOA takes care of the mowing on all lots.  The flower beds and trees are the homeowners responsibility.
          - N/A
          - Landscaping and/or irrigation issues need to ber reported to the Clubhouse Manager | Juniper Landscaping
      - name: MANAGEMENT_COMPANY_NAME
        description: The name of the management company responsible for overseeing the homeowners association (HOA) of a particular property.
        expr: MANAGEMENT_COMPANY_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Chadbrooke North Neighborhood Association - Voluntary |BOD
          - Wind Wood North Property Owners Association
          - Robinswood CIA (Voluntary)
      - name: MASTER_HOA_NAME
        description: The name of the master homeowners association (HOA) for a property, if applicable.
        expr: MASTER_HOA_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Lake Marion Master Homeowners Association
          - N/A
          - Glen Lakes Master Association
      - name: OCCUPANT_RELATIONAL_RESTRICTIONS
        description: Indicates whether there are any restrictions on who can occupy the property, such as age or familial relationship requirements, as defined by the Homeowners Association (HOA).
        expr: OCCUPANT_RELATIONAL_RESTRICTIONS
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: OTHER_FEE_DESC
        description: Description of other fees associated with the propertys Homeowners Association (HOA).
        expr: OTHER_FEE_DESC
        data_type: VARCHAR(16777216)
        sample_values:
          - 'No'
      - name: PARKING_RESTRICTIONS
        description: Indicates whether there are restrictions on parking within the propertys Homeowners Association (HOA) community.
        expr: PARKING_RESTRICTIONS
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: PARKING_RESTRICTIONS_DETAILS
        description: Details of parking restrictions for homeowners, including rules for recreational vehicles, boats, trailers, and inoperable vehicles.
        expr: PARKING_RESTRICTIONS_DETAILS
        data_type: VARCHAR(16777216)
        sample_values:
          - Recreational vehicles not allowed longer than 48 hours within a 30 day period.
          - 'boats and trailers must be in garage. '
          - Recreational vehicles must be stored in back of lot. Inoperable vehicles must be stored in garage or back of lot after 10 days
      - name: PET_RESTRIC_DESC
        description: Description of restrictions or allowances for pets within a homeowners association (HOA).
        expr: PET_RESTRIC_DESC
        data_type: VARCHAR(16777216)
        sample_values:
          - Per gov docs, no animals or birds expect as allowed by board. However, Board has advised on 2/9/21 that dogs and cats are acceptable without approval. No breeding
          - 'No commercial breeding. Common household pets only unless approved. Shelters, pens, other structures must be approved. '
          - N/A
      - name: PET_RESTRICTIONS
        description: Indicates whether the property has any restrictions on pets.
        expr: PET_RESTRICTIONS
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: PET_WASTE_STATIONS
        description: Indicates whether the property has designated stations for pet owners to dispose of pet waste.
        expr: PET_WASTE_STATIONS
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: PLAYGROUND
        description: Indicates whether the property has a playground facility.
        expr: PLAYGROUND
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: POND_LAKE
        description: Indicates whether the property has a pond or lake on the premises.
        expr: POND_LAKE
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: POOL
        description: Indicates whether the property has a pool or not.
        expr: POOL
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: RENEWAL_NOTICE_REQUIRED
        description: Indicates whether a notice is required to be sent to homeowners prior to the renewal of the propertys HOA (Homeowners Association) agreement.
        expr: RENEWAL_NOTICE_REQUIRED
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: RENTAL_PERIOD_MAX_MOS
        description: Maximum number of months a property can be rented out, with "N/A" indicating no restriction or not applicable.
        expr: RENTAL_PERIOD_MAX_MOS
        data_type: VARCHAR(16777216)
        sample_values:
          - '12'
          - N/A
      - name: RENTAL_PERIOD_MIN_MOS
        description: The minimum rental period required by the homeowners association (HOA), in months, with "N/A" indicating no minimum rental period is specified.
        expr: RENTAL_PERIOD_MIN_MOS
        data_type: VARCHAR(16777216)
        sample_values:
          - '6'
          - '1'
          - N/A
      - name: SATELLITE_RESTRICTION
        description: Indicates whether there are any restrictions on the installation or use of satellite dishes within the propertys homeowners association (HOA) community.
        expr: SATELLITE_RESTRICTION
        data_type: VARCHAR(16777216)
        sample_values:
          - 'No'
      - name: SECURITY
        description: Indicates whether the property has a security feature, such as a gated community or on-site security personnel.
        expr: SECURITY
        data_type: VARCHAR(16777216)
        sample_values:
          - 'No'
      - name: SNOW_REMOVAL_COMMON
        description: Indicates whether snow removal is a common area maintenance responsibility of the homeowners association (HOA).
        expr: SNOW_REMOVAL_COMMON
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: SNOW_REMOVAL_PERSONAL
        description: Indicates whether the homeowners association (HOA) is responsible for snow removal for personal properties within the community.
        expr: SNOW_REMOVAL_PERSONAL
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: SUB_HOA_NAME
        description: The name of the homeowners association (HOA) that governs the property, if applicable.
        expr: SUB_HOA_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Centennial at Lake Carolina Association, Inc.
          - N/A
      - name: TBD
        description: The name of the Homeowners Association (HOA) associated with a property, if applicable.
        expr: TBD
        data_type: VARCHAR(16777216)
      - name: TENANT_APPROVAL_DETAILS
        description: This column stores the details and requirements for tenant approval in a homeowners association (HOA), including any necessary documentation, fees, and approval processes.
        expr: TENANT_APPROVAL_DETAILS
        data_type: VARCHAR(16777216)
        sample_values:
          - Please see Lease Application under Lake Marion Master Homeowners Association Documents Portal. Background check is also required | Copy of the lease must be provided to the HOA along with the $100.00 application fee.
          - lease must be APPROVED by the board at least 7 days PRIOR to the execution of the lease
          - N/A
      - name: TENANT_APPROVAL_REQD
        description: Indicates whether tenant approval is required by the homeowners association (HOA) prior to renting the property.
        expr: TENANT_APPROVAL_REQD
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: TENANT_REGISTRATION_FEE
        description: The one-time fee charged to tenants when they register with the homeowners association (HOA).
        expr: TENANT_REGISTRATION_FEE
        data_type: VARCHAR(16777216)
        sample_values:
          - '25'
          - '0'
          - '100'
      - name: TENANT_REGISTRATION_REQD
        description: Indicates whether tenant registration is required by the homeowners association (HOA) for the property.
        expr: TENANT_REGISTRATION_REQD
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: TENNIS_COURT
        description: Indicates whether the property has a tennis court as an amenity.
        expr: TENNIS_COURT
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: TRASH_COMMON
        description: Indicates whether the property has a common area for trash disposal.
        expr: TRASH_COMMON
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: UTILITY_DETAILS
        description: Details about the utilities and services provided to the property, including internet, cable, and waste management, as well as contact information for the service providers.
        expr: UTILITY_DETAILS
        data_type: VARCHAR(16777216)
        sample_values:
          - N/A
          - 'No'
          - 'Cable & Internet included in HOA fees and services provided by Summit Broadband Inc. | The Summit Broadband Portal can be accessed at: summitbb.com/myaccount | Customer Service contacts: Chat: summitbb.com/support, Email: care@askbb.com, Phone: 877-678-6648, 24 hours/day | Current channel lineups can be found at summitbb.com | One (1) Wi-Fi 6 wireless rounter included and up to 1 Gig download x up tp 1 Gig Mbps upload | Please call Waste Pro before placing bulk items out to inform them that items need to be collected.  Contact: 844-836-3661'
      - name: WATER_SEWER_COMMON
        description: Indicates whether the property has a common water and sewer system shared with other properties in the homeowners association (HOA).
        expr: WATER_SEWER_COMMON
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: WORKOUT_FACILITY
        description: Indicates whether the property has a workout facility available to residents.
        expr: WORKOUT_FACILITY
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: YARDI_PROPERTY_CODE
        description: Unique identifier for a property managed by Yardi, a property management software.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0000025
          - h0000101
          - h0000261
    time_dimensions:
      - name: ETL_INSERTED_DTM
        description: Date and time when the propertys HOA information was inserted into the system.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:42.237+0000
    facts:
      - name: PROPERTY_HOA_KEY
        description: Unique identifier for a propertys Homeowners Association (HOA) record.
        expr: PROPERTY_HOA_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '5151458420134022508'
          - '-4518330303032505427'
          - '-1564868149058398370'
      - name: PROPERTY_ID
        description: Unique identifier for a property within the Homeowners Association.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '17'
          - '127'
          - '584'
      - name: PROPERTY_KEY
        description: Unique identifier for a property within the Homeowners Association (HOA).
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-4868224069324789077'
          - '747138618586897768'
          - '-3387848422656732086'
    primary_key:
      columns:
        - PROPERTY_HOA_KEY
    unique_keys:
      - columns:
          - PROPERTY_KEY
  - name: PROPERTY_MASTER_STATUS
    description: This table stores the historical status of properties, including the start and end dates of each status, and the duration of the status in days. It also tracks who inserted the record and when.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: PROPERTY_MASTER_STATUS
    dimensions:
      - name: ETL_INSERTED_BY
        description: The user or system account that inserted the record into the PROPERTY_MASTER_STATUS table during the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: MASTER_STATUS
        description: The current status of a property, indicating whether it is being marketed, is in a state of repair, or has been stabilized after repairs.
        expr: MASTER_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - In Repair
          - Marketing
          - Stabilized In Repair
      - name: YARDI_PROPERTY_CODE
        description: Unique identifier for a property in the Yardi system.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0002657
          - h0002641
          - h0002386
    time_dimensions:
      - name: ETL_INSERTED_DTM
        description: The date and time when the property record was inserted into the system through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:21.359+0000
      - name: MASTER_STATUS_END_DATE
        description: The date and time when a propertys master status is scheduled to end or has ended.
        expr: MASTER_STATUS_END_DATE
        data_type: TIMESTAMP_TZ(9)
        sample_values:
          - 2020-07-28T00:00:00.000-0500
          - 2022-11-13T00:00:00.000-0600
          - 2024-02-26T00:00:00.000-0600
      - name: MASTER_STATUS_START_DATE
        description: The date and time when the propertys master status became effective.
        expr: MASTER_STATUS_START_DATE
        data_type: TIMESTAMP_TZ(9)
        sample_values:
          - 2020-07-28T00:00:00.000-0500
          - 2023-03-28T00:00:00.000-0500
          - 2022-04-19T00:00:00.000-0500
    facts:
      - name: MASTER_STATUS_DURATION_DAYS
        description: The number of days a property has been in its current master status.
        expr: MASTER_STATUS_DURATION_DAYS
        data_type: NUMBER(9,0)
        access_modifier: public_access
        sample_values:
          - '220'
          - '1358'
          - '568'
      - name: PROPERTY_ID
        description: Unique identifier for a property in the system, used to distinguish one property from another.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '6859'
          - '6193'
          - '1210'
      - name: PROPERTY_KEY
        description: Unique identifier for a property, used to distinguish one property from another in the system.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '5500642619385275834'
          - '-1727663171338217197'
          - '-1528660882394951450'
      - name: PROPERTY_MASTER_STATUS_ID
        description: Unique identifier for a propertys status in the master property database.
        expr: PROPERTY_MASTER_STATUS_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '19347'
          - '8073'
          - '12547'
      - name: PROPERTY_MASTER_STATUS_KEY
        description: Unique identifier for a propertys status in the master property database.
        expr: PROPERTY_MASTER_STATUS_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '7479211157179366281'
          - '-5938957160897354761'
          - '6957603525460981792'
    primary_key:
      columns:
        - PROPERTY_MASTER_STATUS_KEY
    unique_keys:
      - columns:
          - PROPERTY_KEY
  - name: PROPERTY_OCCUPANCY
    description: This table stores historical and current occupancy information for individual units within a property, including the type of occupancy and the status of the unit, with each record representing a specific period of time.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: PROPERTY_OCCUPANCY
    dimensions:
      - name: MASTER_STATUS
        description: The current status of the propertys occupancy, indicating whether it is currently being repaired or leased to another party.
        expr: MASTER_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - In Repair
          - Other Leased
      - name: OCCUPANCY_TYPE
        description: The type of occupancy status of a property, indicating whether it is currently being used by a tenant (Leased) or is currently unoccupied and available for use (Vacant).
        expr: OCCUPANCY_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - Leased
          - Vacant
      - name: YARDI_PROPERTY_CODE
        description: Unique identifier for a property in the Yardi system.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0000003
          - h0000001
          - h0000002
    time_dimensions:
      - name: PERIOD_END_DATE
        description: The date when the occupancy period ended.
        expr: PERIOD_END_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2020-05-24T00:00:00.000+0000
          - 2022-12-26T00:00:00.000+0000
          - 2019-11-21T00:00:00.000+0000
      - name: PERIOD_START_DATE
        description: The date and time when a propertys occupancy period began.
        expr: PERIOD_START_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2019-10-01T00:00:00.000+0000
          - 2020-05-24T00:00:00.000+0000
          - 2021-06-08T00:00:00.000+0000
    facts:
      - name: DAYS_IN_PERIOD
        description: The number of days in a specific time period, such as a year or a billing cycle, used to calculate occupancy rates or other metrics.
        expr: DAYS_IN_PERIOD
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '365'
          - '864'
          - '640'
      - name: PERIOD_NUMBER
        description: The number of periods (e.g. months, quarters, years) that a property has been occupied.
        expr: PERIOD_NUMBER
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '2'
          - '3'
      - name: PROPERTY_ID
        description: Unique identifier for a property in the occupancy records.
        expr: PROPERTY_ID
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '29'
          - '1'
          - '2'
      - name: PROPERTY_KEY
        description: Unique identifier for a property, used to link occupancy data to specific properties in the database.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-2045878793095179452'
          - '6862614923692862013'
          - '-2553060395667570990'
      - name: PROPERTY_OCCUPANCY_KEY
        description: Unique identifier for a specific property occupancy record, used to track and manage occupancy information for a particular property.
        expr: PROPERTY_OCCUPANCY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '5889473207935572958'
          - '-5749297091997135461'
          - '-6986556876002382880'
      - name: UNIT_ID
        description: Unique identifier for a specific unit within a property.
        expr: UNIT_ID
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '29'
          - '1'
          - '2'
  - name: PROPERTY_SERVICES
    description: This table stores information about various services provided to properties, including details about the property, service type, provider, status, and scheduling information, as well as a record of past and upcoming service dates and notes.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: PROPERTY_SERVICES
    dimensions:
      - name: CURRENT_FREQUENCY
        description: The frequency at which a property service is performed, such as maintenance, repairs, or inspections, indicating how often the service is scheduled to occur.
        expr: CURRENT_FREQUENCY
        data_type: VARCHAR(16777216)
        sample_values:
          - MONTHLY
          - BIWEEKLY
          - ONE_TIME
      - name: ENTERED_ADDRESS
        description: The physical location where a property service was performed.
        expr: ENTERED_ADDRESS
        data_type: VARCHAR(16777216)
        sample_values:
          - 3712 Oak Leaf Way  (common areas)
          - 1727 North Powers Drive
          - 125 Salvat Dr
      - name: ENTERED_CITYSTATE
        description: The city and state where the property is located.
        expr: ENTERED_CITYSTATE
        data_type: VARCHAR(16777216)
        sample_values:
          - Greenville, NC
          - Hazel Green, AL
          - Saltillo, MS
      - name: ENTERED_ZIPCODE
        description: The zip code entered by the customer or user when requesting property services.
        expr: ENTERED_ZIPCODE
        data_type: VARCHAR(16777216)
        sample_values:
          - '28590'
          - '35504'
          - '32818'
      - name: ETL_INSERTED_BY
        description: The user or process that inserted the record into the table during the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: LAST_JOB_STATUS
        description: The current status of the last job performed for a property service, indicating whether it is awaiting quality control review (Pending QC) or has been accepted as complete.
        expr: LAST_JOB_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Pending QC
          - Accepted
      - name: NOTES
        description: This column captures the various services provided by a property, such as maintenance or upkeep activities, that are noted or recorded for reference or tracking purposes.
        expr: NOTES
        data_type: VARCHAR(16777216)
        sample_values:
          - Recruitment Dialing
          - Sales Cleans Interior Condition
      - name: SEASONALITY_ZONE
        description: Seasonality zone categorizes properties based on their peak and off-peak seasons, with F indicating a flat seasonality pattern, D indicating a destination-based seasonality pattern, and E indicating an event-based seasonality pattern.
        expr: SEASONALITY_ZONE
        data_type: VARCHAR(16777216)
        sample_values:
          - F
          - D
          - E
      - name: SERVICER
        description: The name of the company or organization providing property services, such as maintenance, repairs, or other support functions, for a given property.
        expr: SERVICER
        data_type: VARCHAR(16777216)
        sample_values:
          - Task Easy
          - First Rate REO
      - name: STATUS
        description: The status of a propertys service, indicating whether it has been serviced recently, is overdue by 7 days or less from the activation date, or is overdue by more than 7 days from the activation date.
        expr: STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - NOT YET SERVICED >7 DAYS FROM ACTIVATION
          - NOT YET SERVICED <=7 DAYS FROM ACTIVATION
          - SERVICED RECENTLY
      - name: TASK_TYPE
        description: Type of service provided by the property management company, such as custom services, sales cleaning, or lawn mowing.
        expr: TASK_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - CUSTOM
          - SALESCLEAN
          - MOWLAWN
      - name: YARDI_PROPERTY_CODE
        description: Unique identifier for a property in the Yardi property management system.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0000130
          - h0000450
          - h0002504
    time_dimensions:
      - name: ETL_INSERTED_DTM
        description: The date and time when the property service record was inserted into the system through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:45.975+0000
      - name: LAST_ACTIVATION_DATE
        description: The date when the property was last activated or made available for use.
        expr: LAST_ACTIVATION_DATE
        data_type: DATE
        sample_values:
          - '2023-08-08'
          - '2023-12-04'
          - '2024-01-09'
      - name: LAST_SERVICE_DATE
        description: The date of the most recent service or maintenance performed on a property.
        expr: LAST_SERVICE_DATE
        data_type: DATE
        sample_values:
          - '2024-01-23'
          - '2023-08-02'
          - '2023-12-29'
      - name: LAST_SERVICER_UPDATE_DTM
        description: The date and time when the propertys service information was last updated.
        expr: LAST_SERVICER_UPDATE_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2024-09-25T04:03:01.918+0000
          - 2025-09-10T10:19:17.180+0000
      - name: NEXT_SERVICE_DATE
        description: The date when the next scheduled maintenance or service is due for a property.
        expr: NEXT_SERVICE_DATE
        data_type: DATE
        sample_values:
          - '2024-01-23'
          - '2024-02-20'
    facts:
      - name: PROPERTY_ID
        description: Unique identifier for a property in the system, used to link services to their respective properties.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '5972'
          - '5751'
          - '50'
      - name: PROPERTY_KEY
        description: Unique identifier for a property, used to distinguish it from other properties in the database.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '8817975702393619368'
          - '3743289001203982805'
          - '8131657066640449184'
      - name: PROPERTY_SERVICES_KEY
        description: Unique identifier for a property service, used to distinguish between different services offered for a property.
        expr: PROPERTY_SERVICES_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '678758231354302452'
          - '-7332921179427909923'
          - '-2196642373566764162'
    primary_key:
      columns:
        - PROPERTY_SERVICES_KEY
    unique_keys:
      - columns:
          - PROPERTY_KEY
  - name: PROPERTY_UNDERWRITING
    description: This table stores detailed underwriting information for real estate properties, including financial metrics, valuation data, and other relevant details used to assess the viability and potential return on investment for a property acquisition.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: PROPERTY_UNDERWRITING
    dimensions:
      - name: DEAL_NAME
        description: The name of the deal or project being underwritten.
        expr: DEAL_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - FirstKey Homes
          - Quest
          - Lennar_2
      - name: ETL_INSERTED_BY
        description: The user or system account that inserted the record into the database during the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: LATITUDE
        description: The latitude coordinate of the property location, representing the angular distance north or south of the equator, measured in decimal degrees.
        expr: LATITUDE
        data_type: VARCHAR(16777216)
        sample_values:
          - '39.7061586'
          - '39.7061585'
          - '39.727167'
      - name: LONGITUDE
        description: The longitude coordinate of the property location, representing the angular distance east or west of the prime meridian, measured in decimal degrees.
        expr: LONGITUDE
        data_type: VARCHAR(16777216)
        sample_values:
          - '-85.9793687'
          - '-90.3285209'
          - '-80.1317145'
      - name: SALESFORCE_HOME_ID
        description: Unique identifier for a property in Salesforce, used to link property underwriting data to the corresponding property record in Salesforce.
        expr: SALESFORCE_HOME_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - a0T3h00000FKelAEAT
          - a0T3h00000FKeuEEAT
          - a0T3h00000FKfSPEA1
      - name: TAX_PIN
        description: Unique identifier assigned to a parcel of land by the local government for taxation purposes.
        expr: TAX_PIN
        data_type: VARCHAR(16777216)
        sample_values:
          - '100249300'
          - '50809590090'
          - R206111580
      - name: YARDI_PROPERTY_CODE
        description: Unique identifier for a property in the Yardi system, used to track and manage property-related data.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0000234
          - h0000003
          - h0000122
    time_dimensions:
      - name: ETL_INSERTED_DTM
        description: The date and time when the property underwriting data was inserted into the system through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:41.526+0000
      - name: THIRD_PARTY_APPRAISAL_DATE
        description: Date and time when a third-party appraisal was completed for the property.
        expr: THIRD_PARTY_APPRAISAL_DATE
        data_type: TIMESTAMP_TZ(9)
        sample_values:
          - 2019-09-23T00:00:00.000-0500
          - 2019-11-20T00:00:00.000-0600
          - 2020-07-08T00:00:00.000-0500
    facts:
      - name: ACQUISITION_COSTS
        description: The total cost incurred by the insurance company to acquire a property, including purchase price, closing costs, and other expenses.
        expr: ACQUISITION_COSTS
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '6457.00'
          - '2635.00'
          - '7565.79'
      - name: ACQUISITION_DISCOUNT
        description: The percentage discount applied to the acquisition cost of a property, representing the reduction in value due to various factors such as market conditions, property type, or location.
        expr: ACQUISITION_DISCOUNT
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '0.07'
          - '0.11'
          - '0.12'
      - name: ACTUAL_PURCHASE_PRICE
        description: The actual amount paid by the buyer to purchase the property.
        expr: ACTUAL_PURCHASE_PRICE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '150400.00'
          - '229445.00'
          - '114400.00'
      - name: ADVANCED_RATE
        description: The Advanced Rate represents the percentage of the total premium that is paid upfront or in advance for a property insurance policy, indicating the proportion of the premium that is collected at the beginning of the policy term.
        expr: ADVANCED_RATE
        data_type: NUMBER(18,4)
        access_modifier: public_access
        sample_values:
          - '0.0000'
          - '0.6750'
          - '0.7500'
      - name: BAD_DEBT_EXPENSE_ESTIMATE
        description: Estimated amount of bad debt expense for a property underwriting.
        expr: BAD_DEBT_EXPENSE_ESTIMATE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '175.95'
          - '152.16'
          - '165.00'
      - name: BROKER_FEE
        description: The amount paid to the insurance broker for their services in facilitating the placement of the insurance policy.
        expr: BROKER_FEE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '1600.00'
          - '1543.97'
      - name: CAPEX_RESERVE
        description: The amount set aside to cover future capital expenditures, such as maintenance, repairs, and replacements of assets, to ensure the property remains in good condition and maintains its value over time.
        expr: CAPEX_RESERVE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '8005.50'
          - '500.00'
          - '350.00'
      - name: CAPEX_SPENT
        description: The total amount of capital expenditures (CAPEX) spent on a property, representing the funds invested in acquiring or improving the property.
        expr: CAPEX_SPENT
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
      - name: CASH_PAID
        description: The total amount of cash paid by the insurer for a claim or loss under a property insurance policy.
        expr: CASH_PAID
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '132357.86'
          - '127782.08'
          - '199819.05'
      - name: CLOSING_COSTS_PAID
        description: The amount of closing costs paid by the borrower at the time of loan origination, typically including fees associated with title insurance, appraisal, and loan origination.
        expr: CLOSING_COSTS_PAID
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '3128.77'
          - '1224.59'
          - '1610.79'
      - name: CONSTRUCTION_FEE
        description: The construction fee is the amount charged to the policyholder for the cost of rebuilding or repairing the insured property in the event of a loss.
        expr: CONSTRUCTION_FEE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '1080.00'
          - '326.70'
      - name: DEBT_FUNDING
        description: The amount of debt funding provided to a property, representing the portion of the propertys purchase price or development cost that is financed through debt.
        expr: DEBT_FUNDING
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '139387.50'
          - '104625.00'
          - '83531.25'
      - name: EQUITY_FUNDING
        description: The amount of funding provided by investors or shareholders to support the purchase or development of a property, typically in exchange for equity or ownership in the property.
        expr: EQUITY_FUNDING
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '139387.50'
          - '104625.00'
          - '83531.25'
      - name: EQUITY_INVESTED
        description: The amount of money invested by the property owner or shareholders in the property, representing their equity stake in the asset.
        expr: EQUITY_INVESTED
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '38076.02'
          - '29900.00'
          - '31350.00'
      - name: FULLY_LEVERED_DEBT
        description: The total amount of debt that is secured by a property, including both the initial mortgage and any additional loans or liens, which can be used to finance a portion of the propertys purchase price or other expenses.
        expr: FULLY_LEVERED_DEBT
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '179250.00'
          - '210750.00'
          - '142425.00'
      - name: GROSS_POTENTIAL_RENT
        description: The total potential annual rental income that a property can generate if all units are fully occupied and all rent is collected.
        expr: GROSS_POTENTIAL_RENT
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '17100.00'
          - '16734.67'
          - '18440.66'
      - name: GROSS_RENT
        description: The total annual rent collected from a property before any expenses or deductions are taken into account.
        expr: GROSS_RENT
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '17595.00'
          - '13479.84'
          - '19340.64'
      - name: GROSS_YIELD
        description: The percentage return on investment generated by a property, typically expressed as a ratio of annual rental income to the propertys value.
        expr: GROSS_YIELD
        data_type: NUMBER(18,4)
        access_modifier: public_access
        sample_values:
          - '0.1254'
          - '0.1379'
          - '0.1034'
      - name: HOA_ESTIMATE
        description: Estimated annual Homeowners Association (HOA) fees for the property.
        expr: HOA_ESTIMATE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '110.00'
          - '360.00'
      - name: HOA_PRORATION
        description: The amount of Homeowners Association (HOA) fees prorated to the buyer or seller at closing, representing the portion of annual or monthly fees that have been prepaid or accrued but not yet due.
        expr: HOA_PRORATION
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '76.44'
          - '83.29'
          - '674.32'
      - name: INSURANCE_ESTIMATE
        description: The estimated cost of insurance for a property.
        expr: INSURANCE_ESTIMATE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '1025.00'
          - '529.30'
          - '1125.10'
      - name: INTERNAL_ARV
        description: The INTERNAL_ARV column represents the internally estimated After Repair Value of a property, which is the expected value of the property after any necessary repairs or renovations have been completed.
        expr: INTERNAL_ARV
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '154000.00'
          - '274499.00'
          - '143490.00'
      - name: INTERNAL_ASIS_VALUE
        description: The current value of the property as it exists, including any existing improvements or upgrades, used for underwriting purposes.
        expr: INTERNAL_ASIS_VALUE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '154000.00'
          - '143490.00'
          - '315000.00'
      - name: LEASING_FEE
        description: The leasing fee represents the amount charged to a tenant or lessee for the use of a property, typically paid periodically, and is a key factor in determining the overall cost of occupying the property.
        expr: LEASING_FEE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '565.23'
          - '667.52'
          - '686.11'
      - name: MANAGEMENT_FEE
        description: The management fee is the amount charged by the property management company for overseeing the day-to-day operations of the property, including tasks such as rent collection, maintenance, and tenant relations.
        expr: MANAGEMENT_FEE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '1102.44'
          - '825.11'
          - '1758.58'
      - name: MARKETING_TECH_COSTS
        description: The total costs associated with the use of technology in marketing efforts for a property, including software, hardware, and other digital tools.
        expr: MARKETING_TECH_COSTS
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '800.00'
          - '700.00'
          - '1200.00'
      - name: NET_CASHFLOW
        description: The net cash flow represents the total amount of money generated by a propertys operations after deducting all expenses, including mortgage payments, property taxes, insurance, maintenance, and other operating costs, resulting in the actual cash available to the property owner or investor.
        expr: NET_CASHFLOW
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '10130.74'
          - '13094.91'
          - '9509.96'
      - name: NET_RENT
        description: The annual rental income generated by a property, after deducting operating expenses, taxes, and other charges, representing the net amount available for debt service and other purposes.
        expr: NET_RENT
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '20612.54'
          - '42297.87'
          - '23265.50'
      - name: NET_YIELD
        description: The net yield of a property, representing the rate of return on investment after accounting for expenses and other deductions, expressed as a decimal value.
        expr: NET_YIELD
        data_type: NUMBER(18,4)
        access_modifier: public_access
        sample_values:
          - '0.0685'
          - '0.0511'
          - '0.0831'
      - name: OTHER_PRORATION
        description: The amount of proration applied to the policy premium that is not related to the standard proration factors, such as mortgagee or vendor interests.
        expr: OTHER_PRORATION
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '-65.00'
          - '549.55'
      - name: PREREHAB_COST_BASIS
        description: The cost basis of the property prior to rehabilitation or renovation, representing the original purchase price or value of the property before any improvements or upgrades were made.
        expr: PREREHAB_COST_BASIS
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '199600.00'
          - '176178.24'
          - '238228.95'
      - name: PROPERTY_ID
        description: Unique identifier for a property being underwritten.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '17'
          - '79'
          - '127'
      - name: PROPERTY_KEY
        description: Unique identifier for a property, used to distinguish one property from another in the underwriting process.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-4868224069324789077'
          - '8529479094993640963'
          - '-3387848422656732086'
      - name: PURCHASE_PRICE
        description: The purchase price of the property being underwritten, representing the total amount paid by the buyer to acquire the property.
        expr: PURCHASE_PRICE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '150400.00'
          - '229445.00'
          - '114400.00'
      - name: REHAB_BUDGET
        description: The estimated budget allocated for rehabilitation or renovation work on a property.
        expr: REHAB_BUDGET
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '1100.00'
          - '2558.00'
      - name: RENT_IN_PLACE
        description: The annual rent amount that the property would generate if it were fully occupied by tenants, used to determine the propertys income potential and assess its insurability.
        expr: RENT_IN_PLACE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '17100.00'
          - '19140.00'
      - name: RENT_PRORATION
        description: Rent proration is the amount of rent that is allocated to the landlord or property owner for a partial rental period, typically at the beginning or end of a lease, and is usually calculated as a fraction of the total monthly rent.
        expr: RENT_PRORATION
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '-750.83'
          - '-119.48'
          - '-2887.50'
      - name: REPAIR_MAINTENANCE_ESTIMATE
        description: Estimated cost of repairs and maintenance for a property.
        expr: REPAIR_MAINTENANCE_ESTIMATE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '750.00'
          - '500.00'
          - '650.00'
      - name: SECURITY_DEPOSIT_PRORATION
        description: The amount of security deposit that is prorated or split between the landlord and tenant, typically when a lease is terminated early or a tenant moves out before the end of the lease term.
        expr: SECURITY_DEPOSIT_PRORATION
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '-1145.00'
          - '-65.00'
          - '-748.00'
      - name: STABILIZED_GROSS_POTENTIAL_RENT
        description: The total potential gross rent that a property can generate when it is fully occupied and all units are rented at market rates, after stabilization, which is typically achieved after a certain period of time, usually 1-2 years, after the property has been renovated or repositioned.
        expr: STABILIZED_GROSS_POTENTIAL_RENT
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '17100.00'
          - '16734.67'
          - '22740.00'
      - name: TAXES_ESTIMATE
        description: Estimated annual property taxes for the insured property.
        expr: TAXES_ESTIMATE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '3099.00'
          - '1559.71'
          - '2796.58'
      - name: TAXES_PRORATION
        description: The amount of taxes prorated between the buyer and seller at the time of property sale, representing the adjustment for taxes paid or owed on the property.
        expr: TAXES_PRORATION
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '-873.81'
          - '513.47'
          - '-167.83'
      - name: THIRD_PARTY_ARV
        description: The Actual Replacement Value (ARV) of a property as determined by a third-party assessment, representing the estimated cost to rebuild or replace the property in the event of a total loss.
        expr: THIRD_PARTY_ARV
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '185000.00'
          - '239000.00'
      - name: THIRD_PARTY_ASIS_VALUE
        description: The estimated value of the property as determined by a third-party assessment, representing the propertys worth in its current condition, without any improvements or renovations.
        expr: THIRD_PARTY_ASIS_VALUE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '216482.00'
          - '215000.00'
          - '225000.00'
      - name: TOTAL_INVESTMENT_BASIS
        description: The total amount invested in a property, representing the initial cost or basis of the investment, typically including the purchase price and any additional costs such as closing costs, renovations, or other expenses.
        expr: TOTAL_INVESTMENT_BASIS
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '124814.20'
          - '197566.92'
          - '260928.00'
      - name: TURN_ESTIMATE
        description: Estimated construction turn time, representing the amount of time required to rebuild or repair a property in the event of a loss, expressed in days.
        expr: TURN_ESTIMATE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '400.00'
          - '300.00'
          - '500.00'
      - name: UTILITIES_ESTIMATE
        description: Estimated annual cost of utilities for the property.
        expr: UTILITIES_ESTIMATE
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '150.00'
          - '300.00'
          - '100.00'
      - name: UTILITIES_PRORATION
        description: The proportion of utility costs (such as water, gas, and electricity) that are allocated to the property owner versus the tenant, typically used to determine the amount of utility costs that the property owner is responsible for paying.
        expr: UTILITIES_PRORATION
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
      - name: VACANCY_LOSS_ESTIMATE
        description: Estimated loss due to vacancy, representing the potential reduction in revenue or value of a property due to unoccupied or vacant space.
        expr: VACANCY_LOSS_ESTIMATE
        data_type: NUMBER(18,4)
        access_modifier: public_access
        sample_values:
          - '405.0000'
          - '576.0000'
          - '558.6774'
      - name: VALUATION
        description: The estimated or appraised value of the property being insured, representing the amount that the insurer would pay in the event of a total loss.
        expr: VALUATION
        data_type: NUMBER(18,2)
        access_modifier: public_access
        sample_values:
          - '216482.00'
          - '215000.00'
          - '225000.00'
    primary_key:
      columns:
        - PROPERTY_KEY
  - name: PROPERTY_UTILITIES
    description: This table stores information about the utilities and services associated with a property, including electricity, gas, water, sewer, trash, storm water, irrigation systems, and pools, as well as the status, providers, and maintenance details for each utility.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: PROPERTY_UTILITIES
    dimensions:
      - name: BUNDLED_DATA_BUNDLED_UTILITIES
        description: 'This column represents the types of bundled utilities that are included with a property, where each letter corresponds to a specific utility: W (Water), S (Sewer), E (Electricity), and T (Trash).'
        expr: BUNDLED_DATA_BUNDLED_UTILITIES
        data_type: VARCHAR(16777216)
        sample_values:
          - W, S, E
          - S, T, W, E
          - W, S
      - name: BUNDLED_DATA_BUNDLED_Y_N
        description: Indicates whether the propertys utilities are bundled with the rent or not.
        expr: BUNDLED_DATA_BUNDLED_Y_N
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: ELECTRIC_BUNDLED_Y_N
        description: Indicates whether the propertys electricity is bundled with other utilities, such as gas or water, under a single provider or contract.
        expr: ELECTRIC_BUNDLED_Y_N
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: ELECTRIC_PROVIDER
        description: The name of the electric provider for the property, indicating the company or municipality responsible for supplying electricity to the property.
        expr: ELECTRIC_PROVIDER
        data_type: VARCHAR(16777216)
        sample_values:
          - City of St Petersburg FL
          - Douglasville-Douglas County Water & Sewer 1178
          - Snapping Shoals EMC
      - name: ELECTRIC_PROVIDER_ID
        description: Unique identifier for the electric provider servicing the property.
        expr: ELECTRIC_PROVIDER_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - 5116897172-h0000003
          - 4611079725-KL000229
          - '250102062956'
      - name: ELECTRIC_PROVIDER_PHONE
        description: The phone number of the electric provider for a specific property.
        expr: ELECTRIC_PROVIDER_PHONE
        data_type: VARCHAR(16777216)
        sample_values:
          - (770) 385-2000
          - (407) 423-9018
          - (404) 559-6250
      - name: ELECTRIC_STATUS
        description: Indicates whether the electric utility service is currently active or inactive for a property.
        expr: ELECTRIC_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Inactive
          - Active
      - name: ETL_INSERTED_BY
        description: The user or system account that inserted the record into the database through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: GAS_BUNDLED_Y_N
        description: Indicates whether gas is bundled with other utilities for the property.
        expr: GAS_BUNDLED_Y_N
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: GAS_PROVIDER
        description: The name of the gas provider for a property, indicating the company or municipality responsible for supplying natural gas to the property.
        expr: GAS_PROVIDER
        data_type: VARCHAR(16777216)
        sample_values:
          - Spire - 2224
          - City of St Petersburg FL
          - Douglasville-Douglas County Water & Sewer 1178
      - name: GAS_PROVIDER_ID
        description: Unique identifier for the gas provider servicing the property.
        expr: GAS_PROVIDER_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - 5116897172-h0000003
          - 4611079725-KL000229
          - '250102062956'
      - name: GAS_PROVIDER_PHONE
        description: The phone number of the gas provider for the property.
        expr: GAS_PROVIDER_PHONE
        data_type: VARCHAR(16777216)
        sample_values:
          - (770) 385-2000
          - (407) 423-9018
          - (877) 850-6200
      - name: GAS_STATUS
        description: Indicates the current status of gas service at a property, including whether it is not present, inactive, or active.
        expr: GAS_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Not Present
          - Inactive
          - Active
      - name: INHERITED_RESIDENT_MOVE_OUT_DATE
        description: Date when a resident moved out of a property, inherited from a parent property or portfolio.
        expr: INHERITED_RESIDENT_MOVE_OUT_DATE
        data_type: VARCHAR(16777216)
        sample_values:
          - '2020-01-28'
          - '2020-08-31'
          - '2021-05-05'
      - name: INHERITED_STATUS
        description: Indicates whether the propertys utility setup is inherited from a parent property or is unique to the property itself.
        expr: INHERITED_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: IRRIGATION_SYSTEM_MAINTENANCE_PROVIDER
        description: The entity responsible for maintaining the irrigation system at the property.
        expr: IRRIGATION_SYSTEM_MAINTENANCE_PROVIDER
        data_type: VARCHAR(16777216)
        sample_values:
          - The Wallace Company
          - N/A
      - name: IRRIGATION_SYSTEM_NOTES
        description: This column captures any additional information or notes related to the irrigation system of a property, with options including "Master Controlled" indicating a centralized irrigation system and "N/A" indicating no irrigation system or not applicable.
        expr: IRRIGATION_SYSTEM_NOTES
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Master Controlled '
          - N/A
      - name: IRRIGATION_SYSTEM_PROVIDER_PHONE
        description: The phone number of the provider of the irrigation system for the property, if applicable.
        expr: IRRIGATION_SYSTEM_PROVIDER_PHONE
        data_type: VARCHAR(16777216)
        sample_values:
          - (850) 434-1199
          - N/A
      - name: IRRIGATION_SYSTEM_STATUS
        description: Indicates whether the property has an irrigation system installed.
        expr: IRRIGATION_SYSTEM_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - '#N/A'
          - 'Yes'
          - 'No'
      - name: POOL_MAINTENANCE_PROVIDER
        description: The company or entity responsible for maintaining the pool at the property, if applicable.
        expr: POOL_MAINTENANCE_PROVIDER
        data_type: VARCHAR(16777216)
        sample_values:
          - N/A
      - name: POOL_NOTES
        description: Notes or comments related to the pool at the property.
        expr: POOL_NOTES
        data_type: VARCHAR(16777216)
        sample_values:
          - N/A
      - name: POOL_PROVIDER_PHONE
        description: The phone number of the provider responsible for maintaining the pool at the property.
        expr: POOL_PROVIDER_PHONE
        data_type: VARCHAR(16777216)
        sample_values:
          - N/A
      - name: POOL_STATUS
        description: The current status of the pool at the property, indicating whether it is operational or not.
        expr: POOL_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - N/A
      - name: SEWER_BUNDLED_Y_N
        description: Indicates whether sewer services are bundled with other utilities for the property.
        expr: SEWER_BUNDLED_Y_N
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: SEWER_PROVIDER
        description: The entity responsible for providing sewer services to the property.
        expr: SEWER_PROVIDER
        data_type: VARCHAR(16777216)
        sample_values:
          - City of St Petersburg FL
          - Douglasville-Douglas County Water & Sewer 1178
          - City of Alvin TX
      - name: SEWER_PROVIDER_ID
        description: Unique identifier for the provider of sewer services for a property.
        expr: SEWER_PROVIDER_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - 5116897172-h0000003
          - 4611079725-KL000229
          - '250102062956'
      - name: SEWER_PROVIDER_PHONE
        description: The phone number of the provider responsible for maintaining and servicing the sewer system for the property.
        expr: SEWER_PROVIDER_PHONE
        data_type: VARCHAR(16777216)
        sample_values:
          - (770) 385-2000
          - (407) 423-9018
          - 219 762 2016
      - name: SEWER_SEPTIC_Y_N
        description: Indicates whether the property is connected to a sewer system or has a septic system.
        expr: SEWER_SEPTIC_Y_N
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: SEWER_STATUS
        description: Indicates whether the sewer utility is currently in use or not.
        expr: SEWER_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Inactive
          - Active
      - name: STORM_WATER_BUNDLED_Y_N
        description: Indicates whether storm water management is bundled with other utility services for the property.
        expr: STORM_WATER_BUNDLED_Y_N
        data_type: VARCHAR(16777216)
        sample_values:
          - '#N/A'
          - 'Yes'
          - 'No'
      - name: STORM_WATER_PROVIDER
        description: The entity responsible for providing storm water management services to the property.
        expr: STORM_WATER_PROVIDER
        data_type: VARCHAR(16777216)
        sample_values:
          - City of St Petersburg FL
          - Douglasville-Douglas County Water & Sewer 1178
          - City of Alvin TX
      - name: STORM_WATER_PROVIDER_ID
        description: Unique identifier for the provider of storm water management services for a property.
        expr: STORM_WATER_PROVIDER_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - 5116897172-h0000003
          - 4611079725-KL000229
          - '250102062956'
      - name: STORM_WATER_PROVIDER_PHONE
        description: The phone number of the provider responsible for storm water management services for the property.
        expr: STORM_WATER_PROVIDER_PHONE
        data_type: VARCHAR(16777216)
        sample_values:
          - (770) 385-2000
          - (407) 423-9018
          - (404) 559-6250
      - name: STORM_WATER_STATUS
        description: The status of storm water management systems or infrastructure on a property, indicating whether they are functioning properly or require maintenance or repair.
        expr: STORM_WATER_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - h0000100
          - h0000043
          - h0000048
      - name: SUBDIVISION
        description: The subdivision or neighborhood where the property is located.
        expr: SUBDIVISION
        data_type: VARCHAR(16777216)
        sample_values:
          - Hunters Crossing
          - N/A
          - Shiloh Creek
      - name: TRASH_BUNDLED_Y_N
        description: Indicates whether trash collection is bundled with other property utilities.
        expr: TRASH_BUNDLED_Y_N
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: TRASH_PROVIDER
        description: The entity responsible for providing trash collection services to the property.
        expr: TRASH_PROVIDER
        data_type: VARCHAR(16777216)
        sample_values:
          - Advanced Disposal 743019
          - City of St Petersburg FL
          - Douglasville-Douglas County Water & Sewer 1178
      - name: TRASH_PROVIDER_ID
        description: Unique identifier for the provider of trash collection services for a property.
        expr: TRASH_PROVIDER_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - 5116897172-h0000003
          - 4611079725-KL000229
          - '250102062956'
      - name: TRASH_PROVIDER_PHONE
        description: The phone number of the provider responsible for collecting and disposing of trash for a specific property.
        expr: TRASH_PROVIDER_PHONE
        data_type: VARCHAR(16777216)
        sample_values:
          - (770) 385-2000
          - (407) 423-9018
          - 219 762 2016
      - name: TRASH_STATUS
        description: Indicates whether trash collection is currently available or not for a property.
        expr: TRASH_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Inactive
          - Active
      - name: UNIT_STATUS
        description: The current status of a rental unit, indicating whether it is vacant, occupied, or in the process of being rented or vacated.
        expr: UNIT_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Vacant Unrented Ready
          - Occupied No Notice
          - Notice Unrented
      - name: WATER_BUNDLED_Y_N
        description: Indicates whether water utility is bundled with other services or billed separately.
        expr: WATER_BUNDLED_Y_N
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: WATER_PROVIDER
        description: The name of the water provider servicing the property.
        expr: WATER_PROVIDER
        data_type: VARCHAR(16777216)
        sample_values:
          - City of St Petersburg FL
          - Douglasville-Douglas County Water & Sewer 1178
          - City of Alvin TX
      - name: WATER_PROVIDER_ID
        description: Unique identifier for the water provider servicing the property.
        expr: WATER_PROVIDER_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - 5116897172-h0000003
          - 4611079725-KL000229
          - '250102062956'
      - name: WATER_PROVIDER_PHONE
        description: The phone number of the water provider for a specific property.
        expr: WATER_PROVIDER_PHONE
        data_type: VARCHAR(16777216)
        sample_values:
          - (770) 385-2000
          - (407) 423-9018
          - 219 762 2016
      - name: WATER_STATUS
        description: Indicates whether the water utility is currently in use or not.
        expr: WATER_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Inactive
          - Active
      - name: WATER_WELL_Y_N
        description: Indicates whether the property has a water well.
        expr: WATER_WELL_Y_N
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: YARDI_GROUP
        description: Yardi Group categorizes properties into distinct groups based on their characteristics, such as property type, location, or other relevant attributes, to facilitate analysis and reporting across similar properties.
        expr: YARDI_GROUP
        data_type: VARCHAR(16777216)
        sample_values:
          - A
          - D
          - C
      - name: YARDI_PROPERTY_CODE
        description: Unique identifier for a property in the Yardi system.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0000088
          - h0000234
          - h0000003
    time_dimensions:
      - name: ELECTRIC_LAST_ACTIVATION_DATE
        description: The date when electricity was last activated at a property.
        expr: ELECTRIC_LAST_ACTIVATION_DATE
        data_type: DATE
        sample_values:
          - '2021-12-12'
          - '2022-09-04'
          - '2022-01-14'
      - name: ETL_INSERTED_DTM
        description: Date and time when the property utility record was inserted into the system.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:36.351+0000
      - name: GAS_LAST_ACTIVATION_DATE
        description: The date when gas utility was last activated at a property.
        expr: GAS_LAST_ACTIVATION_DATE
        data_type: DATE
        sample_values:
          - '2024-02-07'
          - '2023-07-07'
      - name: SEWER_LAST_ACTIVATION_DATE
        description: The date when the sewer utility was last activated or used at a specific property.
        expr: SEWER_LAST_ACTIVATION_DATE
        data_type: DATE
        sample_values:
          - '2021-07-09'
          - '2024-01-21'
          - '2019-11-02'
      - name: STORM_WATER_LAST_ACTIVATION_DATE
        description: The date when storm water utilities were last activated or utilized at a specific property.
        expr: STORM_WATER_LAST_ACTIVATION_DATE
        data_type: DATE
        sample_values:
          - '2022-01-06'
          - '2019-10-25'
          - '2019-10-05'
      - name: TRASH_LAST_ACTIVATION_DATE
        description: The date when trash collection services were last activated or became available at a property.
        expr: TRASH_LAST_ACTIVATION_DATE
        data_type: DATE
        sample_values:
          - '2019-10-24'
          - '2021-05-01'
          - '2019-12-07'
      - name: WATER_LAST_ACTIVATION_DATE
        description: The date when water utility was last activated at a property.
        expr: WATER_LAST_ACTIVATION_DATE
        data_type: DATE
        sample_values:
          - '2021-07-09'
          - '2022-01-21'
          - '2021-02-11'
    facts:
      - name: PROPERTY_ID
        description: Unique identifier for a property in the utilities database, used to track and manage various utility-related information for each property.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '565'
          - '98'
          - '29'
      - name: PROPERTY_KEY
        description: Unique identifier for a property's utility information.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-2045878793095179452'
          - '6862614923692862013'
          - '-2553060395667570990'
      - name: PROPERTY_UTILITIES_KEY
        description: Unique identifier for a property's utility information.
        expr: PROPERTY_UTILITIES_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '1839118040869041495'
          - '-8051664127062993376'
          - '-5932516985806023945'
    primary_key:
      columns:
        - PROPERTY_UTILITIES_KEY
  - name: RENT_ROLL
    description: This table stores information about rental agreements, including property and resident details, lease terms, rent charges, and deposits. It appears to be a comprehensive record of rental roll data, likely used for property management and accounting purposes.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: RENT_ROLL
    dimensions:
      - name: ETL_INSERTED_BY
        description: The user or process that inserted the record into the database during the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: MARKET_SUBSIDY
        description: Indicates whether the rent roll is for a subsidized unit or a market-rate unit.
        expr: MARKET_SUBSIDY
        data_type: VARCHAR(16777216)
        sample_values:
          - Subsidy
          - Market
      - name: MONTH_TO_MONTH
        description: Indicates whether the rental agreement is a month-to-month lease, allowing the tenant to rent the property on a month-by-month basis without a fixed lease term.
        expr: MONTH_TO_MONTH
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: ORGANIC_INHERITED
        description: Indicates whether the rent roll is comprised of organic leases (originated by the current owner) or inherited leases (assumed from a previous owner).
        expr: ORGANIC_INHERITED
        data_type: VARCHAR(16777216)
        sample_values:
          - Organic
          - Inherited
      - name: PROPERTY_ADDRESS
        description: The physical location of a rental property, including the street address, city, and zip code.
        expr: PROPERTY_ADDRESS
        data_type: VARCHAR(16777216)
        sample_values:
          - 1676 S Razorback Rd, Fayetteville AR 72701
          - 109 Leighs Ct, Tarboro NC 27886
          - 11524 Crimson Ridge Rd, Brookwood AL 35444
      - name: RESIDENT_CODE
        description: Unique identifier for a resident in the rental property.
        expr: RESIDENT_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - t0024930
          - t0007575
          - t0019716
      - name: RESIDENT_NAME
        description: The name of the resident who is renting the property.
        expr: RESIDENT_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Heidi HansenDeur
          - David Dunn
          - Kaitlin Stelly
      - name: YARDI_PROPERTY_CODE
        description: Unique identifier for a property in the Yardi property management system.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0000198
          - h0003195
          - h0004486
    time_dimensions:
      - name: CALCULATION_PERIOD
        description: The date for which the rent roll calculations are being performed.
        expr: CALCULATION_PERIOD
        data_type: DATE
        sample_values:
          - '2025-11-11'
      - name: ECONOMIC_RESPONSIBILTY_DATE
        description: The date by which the economic responsibility for a rental agreement begins or ends.
        expr: ECONOMIC_RESPONSIBILTY_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2026-11-30T00:00:00.000+0000
          - 2026-05-31T00:00:00.000+0000
      - name: ETL_INSERTED_DTM
        description: The date and time when the record was inserted into the RENT_ROLL table as part of the Extract, Transform, Load (ETL) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:39.528+0000
      - name: LEASE_END_DATE
        description: The date on which the lease agreement is set to expire.
        expr: LEASE_END_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2022-12-31T00:00:00.000+0000
          - 2021-09-30T00:00:00.000+0000
          - 2023-12-31T00:00:00.000+0000
      - name: LEASE_RENEWAL_DATE
        description: Date and time when the lease was renewed.
        expr: LEASE_RENEWAL_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2022-04-05T11:07:38.000+0000
          - 2023-12-05T14:21:38.000+0000
          - 2024-08-21T12:00:22.000+0000
      - name: LEASE_START_DATE
        description: The date and time when the lease agreement for a rental property began.
        expr: LEASE_START_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2023-12-30T00:00:00.000+0000
          - 2024-02-21T00:00:00.000+0000
          - 2024-05-03T00:00:00.000+0000
      - name: MOVE_IN_DATE
        description: Date when the tenant moved into the rental property.
        expr: MOVE_IN_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2022-10-20T00:00:00.000+0000
          - 2022-10-25T00:00:00.000+0000
          - 2022-02-23T00:00:00.000+0000
      - name: MOVE_OUT_DATE
        description: Date when a tenant is scheduled to or has moved out of the rental property.
        expr: MOVE_OUT_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2024-07-29T00:00:00.000+0000
          - 2024-08-13T00:00:00.000+0000
    facts:
      - name: ADDITIONAL_RRECURRING_CHARGE
        description: This column represents any additional recurring charges that are applied to a rental property, such as utility fees, parking fees, or other regular expenses that are not included in the base rent.
        expr: ADDITIONAL_RRECURRING_CHARGE
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
      - name: AMENITY_CHARGE
        description: The amount charged to the resident for amenities such as parking, storage, or pet fees.
        expr: AMENITY_CHARGE
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
      - name: BASE_RENT_CHARGE
        description: The base rent charge is the minimum amount of rent that a tenant is required to pay, excluding any additional fees or charges, such as utilities, parking, or amenities.
        expr: BASE_RENT_CHARGE
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
      - name: JETTY_DEPOSIT
        description: The amount of money paid by a tenant as a deposit for the use of a jetty or dock, typically refundable at the end of the rental period.
        expr: JETTY_DEPOSIT
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '1699.00'
          - '1675.00'
          - '4470.00'
      - name: LEASE_LOCK_DEPOSIT
        description: The amount of money paid by the tenant as a security deposit to secure the lease, which is refundable at the end of the lease term provided the tenant fulfills all lease obligations.
        expr: LEASE_LOCK_DEPOSIT
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '5500.00'
      - name: LEASE_REMAINING_TERM_MONTHS
        description: The number of months remaining on the lease agreement.
        expr: LEASE_REMAINING_TERM_MONTHS
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '41.00'
          - '9.00'
          - '12.00'
      - name: LEASE_TERM_MONTHS
        description: The number of months a tenant has agreed to lease a property.
        expr: LEASE_TERM_MONTHS
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '41.00'
          - '20.00'
          - '15.00'
      - name: MONTH_TO_MONTH_CHARGE
        description: The monthly charge for a rental property that is paid on a month-to-month basis, as opposed to a fixed-term lease.
        expr: MONTH_TO_MONTH_CHARGE
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
      - name: PET_DEPOSIT
        description: The amount of money a tenant is required to pay as a deposit for pets, in addition to the standard security deposit, to cover any potential damages caused by the pet during the rental period.
        expr: PET_DEPOSIT
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
          - '500.00'
          - '1200.00'
      - name: PROPERTY_ID
        description: Unique identifier for a rental property.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '8209'
          - '10139'
          - '6852'
      - name: PROPERTY_KEY
        description: Unique identifier for a rental property.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-5832135557912656606'
          - '233909475622179423'
          - '-646735829512067748'
      - name: RENT_CHARGE
        description: The amount of rent charged to a tenant for a specific period, typically a month.
        expr: RENT_CHARGE
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
      - name: RENT_ROLL_KEY
        description: Unique identifier for a rental agreement or lease, used to track and manage rental properties and associated financial transactions.
        expr: RENT_ROLL_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '844538178027524413'
          - '4696805886605493529'
          - '5297500486949450189'
      - name: RESIDENT_ID
        description: Unique identifier for a resident in the rental property.
        expr: RESIDENT_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '51823'
          - '38075'
          - '68322'
      - name: RESIDENT_KEY
        description: Unique identifier for a resident in the rental property.
        expr: RESIDENT_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '3837595794813513927'
          - '5882450099932563433'
          - '-7503761557286499449'
      - name: RHINO_DEPOSIT
        description: The amount of money paid by a tenant as a security deposit for a rental property, held by the landlord until the end of the tenancy to cover any damages or unpaid rent.
        expr: RHINO_DEPOSIT
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '2998.00'
          - '1895.00'
          - '1910.00'
      - name: SECURITY_DEPOSIT
        description: The amount of money paid by a tenant as a security deposit to secure a rental property, which is typically refundable at the end of the lease term if the property is left in good condition.
        expr: SECURITY_DEPOSIT
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '2475.00'
          - '1595.00'
          - '2115.00'
      - name: SHORT_TERM_LEASE_CHARGE
        description: A one-time fee charged to tenants who rent a property for a short-term lease, typically less than 6 or 12 months, in addition to the regular monthly rent.
        expr: SHORT_TERM_LEASE_CHARGE
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '0.00'
      - name: TOTAL_OCCUPIED_DAYS
        description: The total number of days a rental property was occupied by a tenant during a given period.
        expr: TOTAL_OCCUPIED_DAYS
        data_type: NUMBER(38,2)
        access_modifier: public_access
        sample_values:
          - '30.00'
    primary_key:
      columns:
        - RENT_ROLL_KEY
    unique_keys:
      - columns:
          - PROPERTY_KEY
  - name: RESIDENT
    description: This table stores information about residents, including their personal details, contact information, and status. It appears to be part of a larger system that tracks residents and their interactions with an organization, possibly a healthcare or social services provider. The table includes fields for resident identification, demographic information, phone numbers, email addresses, and status codes, as well as timestamps for when the residents economic responsibility began and when the record was inserted into the system.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: RESIDENT
    dimensions:
      - name: EMAIL_ADDRESS
        description: The email address associated with a resident.
        expr: EMAIL_ADDRESS
        data_type: VARCHAR(16777216)
        sample_values:
          - borra2007@hotmail.com;
          - tgilmo45@gmail.com;
          - amandaperez8083@icloud.com;
      - name: EMAIL_ADDRESS_ADDITONAL
        description: Email addresses of residents that are in addition to their primary email address.
        expr: EMAIL_ADDRESS_ADDITONAL
        data_type: VARCHAR(16777216)
        sample_values:
          - james2261998@icloud.com;
          - andij74@gmail.com;
      - name: ETL_INSERTED_BY
        description: The user or process that inserted the resident record into the database.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: FAX_PHONE_NUMBER
        description: The FAX_PHONE_NUMBER column stores the fax phone numbers of residents, formatted with area codes and dashes, allowing for easy identification and communication with residents via fax.
        expr: FAX_PHONE_NUMBER
        data_type: VARCHAR(16777216)
        sample_values:
          - (787) 238-8050
          - (205) 529-4989
          - (425) 404-0590
      - name: FIRST_NAME
        description: The first name of the resident.
        expr: FIRST_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - DEBORRA
          - Kandace
          - Tyler
      - name: HOME_PHONE_NUMBER
        description: The home phone number of the resident.
        expr: HOME_PHONE_NUMBER
        data_type: VARCHAR(16777216)
        sample_values:
          - (803) 922-7566
          - (901) 395-9993
          - (757) 254-0619
      - name: LAST_NAME
        description: The last name of the resident.
        expr: LAST_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Davenport
          - FRAZIER
          - MURPHY
      - name: MOBILE_PHONE_NUMBER
        description: The mobile phone number of the resident.
        expr: MOBILE_PHONE_NUMBER
        data_type: VARCHAR(16777216)
        sample_values:
          - (228) 671-0487
          - (404) 210-7331
          - (405) 986-1611
      - name: OFFICE_PHONE_NUMBER
        description: The phone number of the office where the resident is located.
        expr: OFFICE_PHONE_NUMBER
        data_type: VARCHAR(16777216)
        sample_values:
          - (512) 878-3889
          - (901) 395-9993
          - (918) 384-9134
      - name: PERSON_CODE
        description: Unique identifier for a resident, used to distinguish between different individuals.
        expr: PERSON_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - 't0022236    '
          - 't0010846    '
          - 't0021851    '
      - name: RESIDENT_CODE
        description: Unique identifier for a resident in the system.
        expr: RESIDENT_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - t0001139
          - t0004876
          - t0001618
      - name: RESIDENT_STATUS
        description: The current status of a residents application or residency, indicating whether it has been denied, is no longer active (past), or has been canceled.
        expr: RESIDENT_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Denied
          - Past
          - Canceled
      - name: RESIDENT_TYPE
        description: The type of individual residing in the unit, either a roommate or the primary resident.
        expr: RESIDENT_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - Roommate
          - Resident
    time_dimensions:
      - name: ECONOMIC_RESPONSIBILTY_DATE
        description: Date when the residents economic responsibility for a specific expense or financial obligation began or was last updated.
        expr: ECONOMIC_RESPONSIBILTY_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2021-06-30T00:00:00.000+0000
          - 2021-10-29T00:00:00.000+0000
          - 2024-02-29T00:00:00.000+0000
      - name: ETL_INSERTED_DTM
        description: Date and time when the resident record was inserted into the system.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:35.510+0000
    facts:
      - name: LEAD_KEY
        description: Unique identifier for the lead or prospect, used to track and manage interactions and activities related to the individual or organization.
        expr: LEAD_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '6415584488409219326'
          - '426724195719042192'
          - '2836108187079066100'
      - name: RESIDENT_ID
        description: Unique identifier for a resident in the system.
        expr: RESIDENT_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '72'
          - '41502'
          - '39421'
      - name: RESIDENT_KEY
        description: Unique identifier for a resident in the healthcare system.
        expr: RESIDENT_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '5806758196852409091'
          - '-8990407334603823011'
          - '4059527727262046243'
      - name: RESIDENT_STATUS_CODE
        description: A code indicating the current status of a resident, such as active, inactive, or deceased.
        expr: RESIDENT_STATUS_CODE
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '9'
          - '1'
          - '7'
    primary_key:
      columns:
        - RESIDENT_KEY
    unique_keys:
      - columns:
          - LEAD_KEY
  - name: RESIDENT_CHARGE
    description: This table stores information about charges associated with residents, including the charge details, resident and property information, and tracking data for when the charge was posted and by whom.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: RESIDENT_CHARGE
    dimensions:
      - name: CHARGE_CODE
        description: Type of charge or fee associated with a residents account, such as pet rent, security deposit, or gas charges.
        expr: CHARGE_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - petrent
          - secdep
          - gas
      - name: CHARGE_NAME
        description: The type of charge applied to a residents account, such as utility fees, security deposits, or fees for non-sufficient funds.
        expr: CHARGE_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Electricity
          - Security Deposit
          - NSF Fees
      - name: CHARGE_REF
        description: Unique identifier for a specific charge or fee associated with a resident.
        expr: CHARGE_REF
        data_type: VARCHAR(16777216)
        sample_values:
          - '  153100'
          - '  145726'
          - '  145275'
      - name: ETL_INSERTED_BY
        description: The user or system account that inserted the record into the database through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: TRANSACTION_TYPE
        description: The type of transaction that occurred, indicating whether it was a write-off of a debt, a new charge, or a recovery of a previously written-off debt.
        expr: TRANSACTION_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - Write Off
          - Charge
          - Bad Debt Recovery
      - name: YARDI_PROPERTY_CODE
        description: Unique identifier for a property in the Yardi system, used to track and manage charges associated with that property.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0000444
          - h0002393
          - h0001856
    time_dimensions:
      - name: CHARGE_DATE
        description: Date and time when the resident was charged.
        expr: CHARGE_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2024-05-28T14:59:11.000+0000
          - 2024-04-29T13:35:00.000+0000
          - 2024-07-29T14:56:38.000+0000
      - name: CHARGE_POST_MONTH
        description: The month in which a charge was posted to a residents account.
        expr: CHARGE_POST_MONTH
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2024-02-01T00:00:00.000+0000
          - 2024-04-01T00:00:00.000+0000
          - 2024-05-01T00:00:00.000+0000
      - name: ETL_INSERTED_DTM
        description: The date and time when the resident charge record was inserted into the system through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:39.622+0000
    facts:
      - name: CHARGE_AMOUNT
        description: The amount of money charged to a resident for a specific service or expense.
        expr: CHARGE_AMOUNT
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '1705.00'
          - '-210.40'
          - '96.65'
      - name: CHARGE_BATCH
        description: Unique identifier for a batch of charges.
        expr: CHARGE_BATCH
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '1600022585'
          - '1600020941'
          - '1600006003'
      - name: CHARGE_CODE_ID
        description: Unique identifier for a specific charge or fee associated with a resident.
        expr: CHARGE_CODE_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '25'
          - '47'
          - '2'
      - name: OPEN_INDICATOR
        description: Indicator of whether a residents charge is open (0) or closed (-1).
        expr: OPEN_INDICATOR
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '0'
          - '-1'
      - name: PROPERTY_ID
        description: Unique identifier for a property where a resident is charged.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '8416'
          - '2995'
          - '6275'
      - name: PROPERTY_KEY
        description: Unique identifier for a property, used to link charges to a specific property or location.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-7757672073539795186'
          - '-2039830812974366015'
          - '-850438320784276902'
      - name: RESIDENT_CHARGE_ID
        description: Unique identifier for a residents charge.
        expr: RESIDENT_CHARGE_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '700146011'
          - '700150202'
          - '700820782'
      - name: RESIDENT_CHARGE_KEY
        description: Unique identifier for a residents charge, used to track and manage individual charges assigned to residents.
        expr: RESIDENT_CHARGE_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-2684298767552389601'
          - '-2907315854286100899'
          - '-901000260735256375'
      - name: RESIDENT_ID
        description: Unique identifier for a resident in the system, used to track and manage charges associated with that resident.
        expr: RESIDENT_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '23251'
          - '24804'
          - '17741'
      - name: RESIDENT_KEY
        description: Unique identifier for a resident in the system, used to link a resident to their associated charges.
        expr: RESIDENT_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-4164710277209099478'
          - '-1537464816869418823'
          - '1405380679819613250'
      - name: TRANSACTION_ID
        description: Unique identifier for a specific transaction or charge associated with a resident.
        expr: TRANSACTION_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '7'
    primary_key:
      columns:
        - RESIDENT_CHARGE_KEY
    unique_keys:
      - columns:
          - RESIDENT_KEY
      - columns:
          - PROPERTY_KEY
  - name: RESIDENT_RECEIPT
    description: This table stores information about receipts received from residents, including details about the resident, property, charge, and transaction, as well as the receipt amount, date, and posting information.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: RESIDENT_RECEIPT
    dimensions:
      - name: CHARGE_CODE
        description: Type of charge applied to the residents receipt, such as housing payment (HAP Rent) or water and sewer fees (WATSEW).
        expr: CHARGE_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - haprentt
          - watsew
      - name: CHECK_NUMBER
        description: Unique identifier for a residents payment receipt.
        expr: CHECK_NUMBER
        data_type: VARCHAR(16777216)
        sample_values:
          - '98743487'
          - '98547997'
          - '99675479'
      - name: ETL_INSERTED_BY
        description: The user or process that inserted the resident receipt record into the system.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: RECEIPT_NOTES
        description: Description of notes or comments related to a residents payment receipt, including payment type, payment method, and any additional relevant information.
        expr: RECEIPT_NOTES
        data_type: VARCHAR(16777216)
        sample_values:
          - ':HAP - September 2022 HAP Payment'
          - Flex Payment 5039283
          - Debit Card One Time Payment ; Roommate Logan Tate (r0022597) ;
      - name: RECEIPT_REF
        description: Unique reference number assigned to a residents receipt.
        expr: RECEIPT_REF
        data_type: VARCHAR(16777216)
      - name: TRANSACTION_TYPE
        description: The type of transaction recorded in the residents receipt, either a write-off (a reduction in the amount owed) or a receipt (a payment made).
        expr: TRANSACTION_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - Write Off
          - Receipt
      - name: YARDI_PROPERTY_CODE
        description: Unique identifier for a property in the Yardi system, used to track and manage resident receipts.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0002100
          - h0002256
          - h0003876
    time_dimensions:
      - name: CHARGE_POST_MONTH
        description: The month in which a charge was posted to a residents account.
        expr: CHARGE_POST_MONTH
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2020-10-01T00:00:00.000+0000
          - 2023-11-01T00:00:00.000+0000
          - 2019-09-01T00:00:00.000+0000
      - name: ETL_INSERTED_DTM
        description: Date and time when the residents receipt information was inserted into the system through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:37.634+0000
      - name: RECEIPT_DATE
        description: Date and time when the resident received the receipt.
        expr: RECEIPT_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2019-10-07T00:00:00.000+0000
          - 2019-09-20T00:00:00.000+0000
          - 2019-09-23T00:00:00.000+0000
      - name: RECEIPT_POST_MONTH
        description: The month in which the residents receipt was posted.
        expr: RECEIPT_POST_MONTH
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2021-09-01T00:00:00.000+0000
          - 2021-07-01T00:00:00.000+0000
          - 2021-11-01T00:00:00.000+0000
    facts:
      - name: PROPERTY_ID
        description: Unique identifier for the property associated with the residents receipt.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '213'
          - '5474'
          - '5348'
      - name: PROPERTY_KEY
        description: Unique identifier for a property, used to link a residents receipt to the specific property they are associated with.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-1965321265119917481'
          - '-7463468268988142278'
          - '5806758196852409091'
      - name: RECEIPT_AMOUNT
        description: The amount of money received from a resident, which can be a payment, refund, or credit, and is used to track the financial transactions related to the residents account.
        expr: RECEIPT_AMOUNT
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '13.02'
          - '822.26'
          - '-50.98'
      - name: RECEIPT_BATCH
        description: Unique identifier for a batch of receipts.
        expr: RECEIPT_BATCH
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '1200128441'
          - '1200126409'
          - '1200129620'
      - name: RESIDENT_CHARGE_ID
        description: Unique identifier for a residents charge or assessment.
        expr: RESIDENT_CHARGE_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '600042246'
          - '700072423'
          - '700071775'
      - name: RESIDENT_CHARGE_KEY
        description: Unique identifier for a residents charge, used to track and manage individual charges or fees associated with a residents account.
        expr: RESIDENT_CHARGE_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '8280945077404515768'
          - '871692578554797352'
          - '-7334884690285263279'
      - name: RESIDENT_ID
        description: Unique identifier for a resident who has received a receipt.
        expr: RESIDENT_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '61146'
          - '64259'
          - '50828'
      - name: RESIDENT_KEY
        description: Unique identifier for a resident in the receipt data.
        expr: RESIDENT_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-315686664600354304'
          - '1154749886977109273'
          - '3265124007653040167'
      - name: RESIDENT_RECEIPT_ID
        description: Unique identifier for a residents receipt.
        expr: RESIDENT_RECEIPT_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '600540010'
          - '600558486'
          - '600549265'
      - name: RESIDENT_RECEIPT_KEY
        description: Unique identifier for a residents receipt.
        expr: RESIDENT_RECEIPT_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '1352508880082310084'
          - '-7345380893923709856'
          - '-6185704455064979241'
      - name: TOTAL_RECEIPT_AMOUNT
        description: The total amount of receipts received by a resident.
        expr: TOTAL_RECEIPT_AMOUNT
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '791.16'
          - '4580.73'
          - '530.68'
      - name: TRANSACTION_ID
        description: Unique identifier for a transaction in the resident receipt process.
        expr: TRANSACTION_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '15'
          - '6'
    primary_key:
      columns:
        - RESIDENT_RECEIPT_KEY
    unique_keys:
      - columns:
          - RESIDENT_CHARGE_KEY
      - columns:
          - PROPERTY_KEY
  - name: TEMP_DATA_DICTIONARY
    description: This table stores metadata about data fields used in reports, including the table and field names, data type, description, source system, and other relevant information to provide context and documentation for data analysis and reporting purposes.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: TEMP_DATA_DICTIONARY
    dimensions:
      - name: ALIAS
        description: This column, ALIAS, is a dimension that captures alternative names or labels for various metrics or categories, including physical occupancy percentage, property investment type, and the number of homes under management, providing a way to reference these metrics in a more user-friendly or descriptive manner.
        expr: ALIAS
        data_type: VARCHAR(2000)
        sample_values:
          - Physical Occupancy %
          - Property Investment Type
          - Homes Under Management
      - name: CATEGORY
        description: 'This column categorizes key performance indicators (KPIs) into three main groups: company-wide metrics, cross-departmental metrics related to occupancy, and cross-departmental metrics related to homes under management.'
        expr: CATEGORY
        data_type: VARCHAR(1000)
        sample_values:
          - KPI - Company Level
          - KPI - Cross Departmental - Occupancy
          - KPI - Cross Departmental - Homes Under Management
      - name: COMMENTS
        description: Target value of +1500 by end of year.
        expr: COMMENTS
        data_type: VARCHAR(2000)
        sample_values:
          - 'Target: +1500 by EoY'
          - Field is calculated based on CONTACT_SOURCE which is determined by calculations throughout the entire SQL query.
          - 'Source objects (s0, s2, fq1, fq2, fq3) are nested multiple times within the query. '
      - name: DESCRIPTION
        description: Broad classification for organizing financial data within general ledger accounts.
        expr: DESCRIPTION
        data_type: VARCHAR(2000)
        sample_values:
          - Broad classification for organizing financial data within general ledger accounts.
          - Total properties managed by the company.
          - 'Specifies if the vendor performs work/services in relation to: Fences'
      - name: FIELD_NAME
        description: This column appears to contain various field names related to customer or account data, including occupancy percentage, last contact ID, and vendor code, which are likely used to track and manage customer interactions and relationships.
        expr: FIELD_NAME
        data_type: VARCHAR(200)
        sample_values:
          - OCCUPANCY_PERCENT
          - LAST_INCONTACT_ID
          - VENDOR_CODE
      - name: FIELD_TYPE
        description: The type of data stored in a field, such as a whole number, text, or a date and time value.
        expr: FIELD_TYPE
        data_type: VARCHAR(200)
        sample_values:
          - Integer
          - String
          - Date Time
      - name: REPORT_URL
        description: URLs of Power BI reports used in the application.
        expr: REPORT_URL
        data_type: VARCHAR(1000)
        sample_values:
          - https://app.powerbi.com/groups/me/apps/f76fac2d-44ed-43cd-bf41-619b62993dd8/reports/62e6e583-5bab-43ff-876e-efa44f221570/ReportSection0017e52c6bf23bf28f70?ctid=eca3d788-d344-4317-a6f3-83bd58ca7d74&experience=power-bi
          - https://app.powerbi.com/groups/me/apps/f76fac2d-44ed-43cd-bf41-619b62993dd8/reports/3fecd763-7d28-43b6-8e11-a656d32dbbbb/ReportSection?ctid=eca3d788-d344-4317-a6f3-83bd58ca7d74&experience=power-bi
          - https://app.powerbi.com/groups/me/apps/f76fac2d-44ed-43cd-bf41-619b62993dd8/reports/62e6e583-5bab-43ff-876e-efa44f221570/ReportSectionee221e507b2b06aac6b0?ctid=eca3d788-d344-4317-a6f3-83bd58ca7d74&experience=power-bi
      - name: SOURCE_FIELD_NAME_CALC
        description: Net Operating Income (NOI) calculated by annualizing net income, which is derived from total income minus operating expenses, excluding taxes, mortgage, depreciation, and amortization, and then dividing by the aggregate home value.
        expr: SOURCE_FIELD_NAME_CALC
        data_type: VARCHAR(2000)
        sample_values:
          - NOI can be calculated by figuring out the net income and annualizing it (multiply by 12). The net income is calculated by the RAW_YARDI.GLTOTAL.SMTD colunmn, summing each unique combination of account, month, category, subcategory, book name, and property. Then divide by the aggregate home value which is a sum of RAW_YARDI.KL_BALANCE_SHEET.PURCHASE_PRICE
          - Get the difference between RAW_YARDI.KL_LEASE_HISTORY.DTLEASEFROM and RAW_YARDI.KL_LEASE_HISTORY.DTLEASETO and then divide by the sum DM.FACT_PROPERTY_LIFE_CYCLE.VACANCY_DURATION_DAYS and DM.FACT_PROPERTY_LIFE_CYCLE.TENANCY_DURATION_DAYS (this last sum gets total available days)
          - Same calculation as budgeted and actual cash flow but exclude all taxes, mortgage, depriaciation and amortization expenses in order to just focus on operating income.
      - name: SOURCE_SYSTEM
        description: The system or application from which the data originated, with possible values including Yardi, Freshdesk, InContact, and Rently.
        expr: SOURCE_SYSTEM
        data_type: VARCHAR(2000)
        sample_values:
          - YARDI
          - YARDI, FRESHDESK
          - YARDI, INCONTACT, FRESHDESK, RENTLY
      - name: SOURCE_TABLE_NAME
        description: The source table from which the data is derived.
        expr: SOURCE_TABLE_NAME
        data_type: VARCHAR(1000)
        sample_values:
          - TBD when Calculation is final
          - PERSON, TENANT, AGENT_DETAILS, AGENTS, TICKETS, LEAD_ACTIVITIES, EMAIL_INQUERIES
          - PROSPECT
      - name: TABLE_NAME
        description: 'The type of data being stored in the table, which can be one of the following: CORE, HOMES_UNDER_MANAGEMENT, or OCCUPANCY, indicating the category or classification of the data.'
        expr: TABLE_NAME
        data_type: VARCHAR(100)
        sample_values:
          - CORE
          - HOMES_UNDER_MANAGEMENT
          - OCCUPANCY
  - name: VENDOR
    description: This table stores information about vendors, including their contact details, services offered, and other relevant attributes, to facilitate management and tracking of vendor relationships and activities.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: VENDOR
    dimensions:
      - name: ADDRESS
        description: The physical location of the vendors business.
        expr: ADDRESS
        data_type: VARCHAR(16777216)
        sample_values:
          - 301 N Howes St, Ste 110
          - '15345 N. Scottsdale Road #3006'
          - 2170 Satellite Blvd., Suite 375
      - name: ADDRESS_ADDITIONAL
        description: This column stores any additional address information for a vendor, such as apartment or suite numbers, building names, or other secondary location details that supplement the primary address.
        expr: ADDRESS_ADDITIONAL
        data_type: VARCHAR(16777216)
        sample_values:
          - Unit 1610
          - 'Blvd #378'
      - name: APPLIANCES
        description: Indicates whether the vendor sells appliances.
        expr: APPLIANCES
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: CABINETS
        description: Indicates whether the vendor provides cabinets as part of their offerings.
        expr: CABINETS
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: CAPACITY_CONSTRUCTION
        description: The maximum amount of construction work that a vendor is capable of handling at any given time.
        expr: CAPACITY_CONSTRUCTION
        data_type: VARCHAR(16777216)
        sample_values:
          - '6'
          - '2'
      - name: CAPACITY_MAINTENANCE
        description: The maximum amount of maintenance work that a vendor is capable of handling at any given time.
        expr: CAPACITY_MAINTENANCE
        data_type: VARCHAR(16777216)
        sample_values:
          - '5'
          - '4'
      - name: CELL_PHONE_NUMBER
        description: The phone number of the vendors cell phone.
        expr: CELL_PHONE_NUMBER
        data_type: VARCHAR(16777216)
        sample_values:
          - '8133479620'
          - '9549930546'
      - name: CITY
        description: The city where the vendor is located.
        expr: CITY
        data_type: VARCHAR(16777216)
        sample_values:
          - Farmington
          - Scottsdale
          - Salt Lake City
      - name: CLEAN_AND_SECURE
        description: Indicates whether the vendor adheres to clean and secure standards in their operations.
        expr: CLEAN_AND_SECURE
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: CLEANING
        description: Indicates whether the vendor provides cleaning services.
        expr: CLEANING
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: CONTACT_NAME
        description: The name of the primary contact person for the vendor.
        expr: CONTACT_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - Erica Conley
          - Joy Pearson
          - Wendy Binning
      - name: COUNTERTOPS
        description: Indicates whether the vendor provides countertops as part of their services.
        expr: COUNTERTOPS
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: DECKING
        description: Indicates whether the vendor provides decking materials or services.
        expr: DECKING
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: DEMOLITION
        description: Indicates whether the vendor provides demolition services.
        expr: DEMOLITION
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: DOORS
        description: Indicates whether the vendor provides doors as part of their offerings.
        expr: DOORS
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: DRYWALL
        description: Indicates whether the vendor provides drywall services.
        expr: DRYWALL
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: ELECTRICAL
        description: Indicates whether the vendor provides electrical services.
        expr: ELECTRICAL
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: EMAIL_ADDRESS
        description: The email address of the vendor.
        expr: EMAIL_ADDRESS
        data_type: VARCHAR(16777216)
        sample_values:
          - barbaraburlingame@normanok.gov
          - justin@hendrickheatandair.com
          - whitney.rodriguez@yardi.com
      - name: EMAIL_ADDRESS_ADDITIONAL
        description: Additional email addresses for vendors, used for secondary contact or billing purposes.
        expr: EMAIL_ADDRESS_ADDITIONAL
        data_type: VARCHAR(16777216)
        sample_values:
          - jesse@primepropertyservices.net
          - DIBilling@OneDigital.com
      - name: ETL_INSERTED_BY
        description: The user or process that inserted the vendor record into the system.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: EVICTION
        description: Indicates whether the vendor has been evicted from a property.
        expr: EVICTION
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: FENCE
        description: Indicates whether the vendor is a fence, meaning they are a middleman who buys and sells goods, often without adding significant value, or not.
        expr: FENCE
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: FLATWORK
        description: Indicates whether the vendor provides flatwork services, such as laundry and linen supply.
        expr: FLATWORK
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: FLOORING
        description: Indicates whether the vendor provides flooring services or products.
        expr: FLOORING
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: FOUNDATION
        description: Indicates whether the vendor is a foundation or not.
        expr: FOUNDATION
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: GARAGE
        description: Indicates whether the vendor is a garage or not.
        expr: GARAGE
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: GENERAL_CONTRACTOR
        description: Indicates whether the vendor is a general contractor, responsible for overseeing and managing a construction project from start to finish, or a specialized contractor who provides a specific service or trade.
        expr: GENERAL_CONTRACTOR
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: GETS1099_IND
        description: Indicates whether the vendor is eligible to receive a 1099 tax form, with 'Yes' indicating the vendor is eligible and 'No' indicating they are not.
        expr: GETS1099_IND
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: GUTTERS
        description: Indicates whether the vendor provides gutter-related products or services.
        expr: GUTTERS
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: HANDYMAN
        description: Indicates whether the vendor is a handyman or not, with possible values being 'Yes' or 'No'.
        expr: HANDYMAN
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: HVAC
        description: Indicates whether the vendor provides heating, ventilation, and air conditioning (HVAC) services.
        expr: HVAC
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: INSPECTION
        description: Indicates whether the vendor requires inspection of goods or services prior to payment.
        expr: INSPECTION
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: LANDSCAPING
        description: Indicates whether the vendor provides landscaping services.
        expr: LANDSCAPING
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: LIGHTING
        description: Indicates whether the vendor provides lighting products or services.
        expr: LIGHTING
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: OFFICE_PHONE_NUMBER
        description: The office phone number of the vendor.
        expr: OFFICE_PHONE_NUMBER
        data_type: VARCHAR(16777216)
        sample_values:
          - '5018243144'
          - '9702261324'
          - '9549930546'
      - name: OFFSITE
        description: Indicates whether the vendor is located offsite or not, with 'Yes' indicating the vendor is not located on company premises and 'No' indicating the vendor is located on company premises.
        expr: OFFSITE
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: PAINTING
        description: Indicates whether the vendor provides painting services.
        expr: PAINTING
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: PEST_CONTROL
        description: Indicates whether the vendor provides pest control services.
        expr: PEST_CONTROL
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: PLUMBING
        description: Indicates whether the vendor provides plumbing services.
        expr: PLUMBING
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: POOLS
        description: Indicates whether the vendor provides pool services.
        expr: POOLS
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: PROPERTY_PRESERVATION
        description: Indicates whether the vendor provides property preservation services, which involve maintaining and securing vacant or foreclosed properties to prevent damage and deterioration.
        expr: PROPERTY_PRESERVATION
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: REMEDIATION
        description: Indicates whether the vendor is currently undergoing remediation efforts to address any issues or concerns.
        expr: REMEDIATION
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: ROOFING
        description: Indicates whether the vendor provides roofing services.
        expr: ROOFING
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: SEPTIC
        description: Indicates whether the property has a septic system.
        expr: SEPTIC
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: SMART_HOME
        description: Indicates whether the vendor is a smart home device provider.
        expr: SMART_HOME
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: STATE
        description: The two-letter code representing the state in the United States where the vendor is located.
        expr: STATE
        data_type: VARCHAR(16777216)
        sample_values:
          - MN
          - AZ
          - CA
      - name: VENDOR_CODE
        description: Unique identifier for the vendor.
        expr: VENDOR_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - 'v0000001    '
          - 'v0000081    '
          - 'v0000161    '
      - name: VENDOR_FEDERAL_ID
        description: Unique identifier assigned to a vendor by the federal government, typically an Employer Identification Number (EIN) in the format XX-XXXXXXX, used for tax purposes and to track vendor information.
        expr: VENDOR_FEDERAL_ID
        data_type: VARCHAR(16777216)
        sample_values:
          - 84-4132115
          - 47-5495758
          - 20-3501468
      - name: VENDOR_FEDERAL_NAME
        description: The name of the vendor or supplier, typically a company or individual providing goods or services.
        expr: VENDOR_FEDERAL_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - 1st Choice Properties LLC
          - Jason Ault
          - Northsight Management, LLC
      - name: VENDOR_NAME
        description: The name of the vendor or supplier, which can be an individual or a company, that provides goods or services to the organization.
        expr: VENDOR_NAME
        data_type: VARCHAR(16777216)
        sample_values:
          - HMJ Inc
          - WENDY BINNING
          - Larkin Mechanical Co.
      - name: VENDOR_STATUS
        description: The current status of the vendor, indicating whether they are currently able to conduct business with the company (Active) or not (Inactive).
        expr: VENDOR_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Inactive
          - Active
      - name: VENDOR_TAG
        description: The type of vendor providing services or support to the organization, such as a law firm or warranty provider.
        expr: VENDOR_TAG
        data_type: VARCHAR(16777216)
        sample_values:
          - Law Firm
          - Warranty
      - name: VENDOR_TYPE
        description: Type of vendor, indicating whether they provide maintenance, turnkey, or construction services.
        expr: VENDOR_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - Maint/Turn
          - Maint/Turn/Const
      - name: WINDOWS
        description: Indicates whether the vendor is a Windows-based system or not.
        expr: WINDOWS
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - 'No'
      - name: ZIP_CODE
        description: The ZIP code of the vendors primary business location.
        expr: ZIP_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - '85254'
          - '98245'
          - '77501'
    time_dimensions:
      - name: ETL_INSERTED_DTM
        description: Date and time when the vendor record was inserted into the system through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:34:30.451+0000
      - name: INSURANCE_EXPIRATION_DATE
        description: Date when the vendors insurance coverage expires.
        expr: INSURANCE_EXPIRATION_DATE
        data_type: DATE
        sample_values:
          - '2024-01-01'
          - '2024-07-06'
      - name: VENDOR_CREATED_DATE
        description: Date and time when the vendor record was created.
        expr: VENDOR_CREATED_DATE
        data_type: TIMESTAMP_TZ(9)
        sample_values:
          - 2019-09-05T14:22:49.977-0500
          - 2019-09-05T14:49:15.883-0500
          - 2019-09-09T16:45:01.857-0500
    facts:
      - name: VENDOR_ID
        description: Unique identifier for a vendor in the system.
        expr: VENDOR_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '34'
          - '8859'
          - '33'
      - name: VENDOR_KEY
        description: Unique identifier for a vendor in the system, used to track and manage vendor-specific information and transactions.
        expr: VENDOR_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-523120047346037977'
          - '-4357038242838809896'
          - '-5949798095413668964'
    primary_key:
      columns:
        - VENDOR_KEY
  - name: WORK_ORDER
    description: This table stores information about work orders, which are requests for maintenance or repairs to properties. It captures details about the work order, including the property and unit affected, the resident and vendor involved, the status and priority of the work, and the costs associated with the work. The table also tracks the history of the work order, including when it was created, updated, and completed, as well as any changes or issues that arose during the process.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: WORK_ORDER
    dimensions:
      - name: ACCESS_NOTES
        description: This column contains notes and special instructions for accessing a work site, including door codes, locations of important features, and contact information.
        expr: ACCESS_NOTES
        data_type: VARCHAR(16777216)
        sample_values:
          - Door code 83961
          - The breaker box is on the back of the house on the outside. Code to the house is 07932. We do have dogs but if we arent there they will be put up in their kennels
          - Please call (678) 468-2638
      - name: CATEGORY_SIMPLE
        description: The type of work or service being performed as part of the work order, such as a gas leak repair, routine inspection, or HVAC maintenance.
        expr: CATEGORY_SIMPLE
        data_type: VARCHAR(16777216)
        sample_values:
          - Gas Leak
          - Inspection
          - HVAC
      - name: CATEGORY_YARDI
        description: Category of the work order, describing the type of work being performed, such as installation of a new countertop, repair of a gas leak, or construction of a new building.
        expr: CATEGORY_YARDI
        data_type: VARCHAR(16777216)
        sample_values:
          - Countertop
          - Gas Leak
          - New Build
      - name: ETL_INSERTED_BY
        description: The user or system account that inserted the work order into the system through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
      - name: EXPENSE_TYPE
        description: The type of expense associated with a work order, indicating whether it is for maintenance, construction, or plant operations.
        expr: EXPENSE_TYPE
        data_type: VARCHAR(16777216)
        sample_values:
          - WO - Maintenance
          - Construction
          - P-Cent Ops
      - name: FULL_DESCRIPTION
        description: This column contains a detailed description of the work order, including updates, actions taken, and communication with various parties involved, such as home builders, vendors, and residents.
        expr: FULL_DESCRIPTION
        data_type: VARCHAR(16777216)
        sample_values:
          - '1/31-YM-WO was completed. Please see FD 1006187.    01/31 AE sent a follow-up email to the home builder FD 1006187     1/18-Ym-Waiting for an update in FD 1006187.    1/11 AC - Please reference this to Work Order #30949. Home builder did not reach out to the resident. Resubmitting to them via Yardi.'
          - '1/12 MP - Per AP, this was a test Vendor. She advised to close. '
          - 6/9 AC - asking for an update - FD1563164    6/4-HB - Taylor Construction confirmed they will do this for $375
      - name: INSURANCE
        description: Indicates whether the work order is covered by insurance, with options for "Yes" (covered by standard insurance) or "RI Claim" (covered by a Rhode Island claim, likely referring to a workers compensation claim).
        expr: INSURANCE
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Yes'
          - RI Claim
      - name: LAST_UPDATED_BY
        description: The user who last updated the work order.
        expr: LAST_UPDATED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ajmejia@theofficegurus.biz
          - sjones@kairosliving.com
          - jewan@theofficegurus.biz
      - name: ORIGIN
        description: The origin of the work order, indicating how the work order was initiated, such as through an online submission, a residents mobile app, or a direct work order request.
        expr: ORIGIN
        data_type: VARCHAR(16777216)
        sample_values:
          - Online
          - Resident App
          - Work Order
      - name: PREVIOUSLY_WORK_COMPLETED
        description: Indicates whether work was previously completed on the work order.
        expr: PREVIOUSLY_WORK_COMPLETED
        data_type: VARCHAR(16777216)
        sample_values:
          - 'No'
          - 'Yes'
      - name: PRIORITY_CLASS
        description: The priority classification of a work order, indicating whether it is a routine "Make Ready" task or a higher-priority "Recall" task that requires immediate attention.
        expr: PRIORITY_CLASS
        data_type: VARCHAR(16777216)
        sample_values:
          - Make Ready
          - Recall
      - name: PRIORITY_SIMPLE
        description: The level of importance assigned to a work order, indicating the urgency with which it should be completed, with options including Critical (highest priority), Urgent (high priority), and Medium (standard priority).
        expr: PRIORITY_SIMPLE
        data_type: VARCHAR(16777216)
        sample_values:
          - Critical
          - Urgent
          - Medium
      - name: PRIORITY_YARDI
        description: The priority level assigned to a work order based on its urgency and warranty status, indicating the level of importance and required response time.
        expr: PRIORITY_YARDI
        data_type: VARCHAR(16777216)
        sample_values:
          - Warranty - Urgent
          - Warranty - Routine
          - Warranty - Medium
      - name: PROBLEM_DESCRIPTION
        description: A brief description of the issue or problem that the work order is intended to address.
        expr: PROBLEM_DESCRIPTION
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Landscaling is tenant responsiblity. '
          - 'Our Conservice team is checking with the service provider. '
          - 'Comment--this work order has been combined into work order #917'
      - name: REASON
        description: The reason for the work order, indicating the underlying cause or justification for the work being performed, such as a resident being unresponsive or the issue being outside the scope of normal maintenance.
        expr: REASON
        data_type: VARCHAR(16777216)
        sample_values:
          - Unresponsive Resident
          - Out of Scope
      - name: RELOCATION
        description: The reason for the work order, indicating whether the work was related to relocating a customer, the customer refused the work, or a portable unit was involved.
        expr: RELOCATION
        data_type: VARCHAR(16777216)
        sample_values:
          - 'No'
          - Resident Refused
          - Portable Unit
      - name: RENTER_INSURANCE_CLAIM_AMOUNT
        description: The amount claimed by the renter for insurance purposes, representing the monetary value of damages or losses incurred, typically related to a specific work order or incident.
        expr: RENTER_INSURANCE_CLAIM_AMOUNT
        data_type: VARCHAR(16777216)
        sample_values:
          - '1000.00'
          - '0'
          - '879.11'
      - name: REQUESTED_BY
        description: The person or entity that initiated the work order.
        expr: REQUESTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - rjrequena@theofficegurus.biz
          - egibson@kairosliving.com
          - imacias@kairosliving.com
      - name: STATUS_CLASS
        description: The current status of the work order, indicating whether it has been bid on, canceled, or completed by the vendor.
        expr: STATUS_CLASS
        data_type: VARCHAR(16777216)
        sample_values:
          - Bid Submitted
          - Canceled
          - Vendor Completed
      - name: STATUS_SIMPLE
        description: The current state of a work order, indicating whether it has been canceled, is still open and pending completion, or has been completed and closed.
        expr: STATUS_SIMPLE
        data_type: VARCHAR(16777216)
        sample_values:
          - Canceled
          - Open
          - Closed
      - name: STATUS_YARDI
        description: The current status of the work order in the yard, indicating whether it has been bid on, is currently on hold, or has been completed and closed.
        expr: STATUS_YARDI
        data_type: VARCHAR(16777216)
        sample_values:
          - Bid Submitted
          - On Hold
          - Closed
      - name: SUBCATEGORY_YARDI
        description: The type of maintenance or repair work being performed, categorized into specific subcategories such as plumbing issues, scheduled maintenance, or yard work.
        expr: SUBCATEGORY_YARDI
        data_type: VARCHAR(16777216)
        sample_values:
          - Sink - Leak
          - S8 Annual 2nd Attempt
          - Drainage / Grading
      - name: TEAM
        description: The TEAM column represents the department or group within the organization that is responsible for or associated with the work order, such as the team handling credit requests, general maintenance (GM), or construction projects.
        expr: TEAM
        data_type: VARCHAR(16777216)
        sample_values:
          - 'Credit Request '
          - GM
          - Construction
      - name: TECH_NOTES
        description: This column contains notes and comments from technicians regarding issues or problems identified during a work order, including descriptions of defects, needed repairs, and other relevant information.
        expr: TECH_NOTES
        data_type: VARCHAR(16777216)
        sample_values:
          - 1. The toilets are extremely hard to flush.   2. The shower in the upstairs master bath creeks really bad. It sounds like you are falling through almost when you step on it.  3. The bottom of the railing is gently coming off the wall in the stairs.  4. The downstairs bathroom light has not worked  5.
          - 'There is a crack in the shower basin in the primary bath. Photo attached. '
          - Check the septic breaker to ensure it has a 20-amp dedicated breaker for septic.  Also, check the aerator receptacle to be sure it is not a GFCI.  If it is a GFCI receptacle, then it will need to be replaced.
      - name: TENANT_RESPONSIBLE
        description: Indicates whether the tenant is responsible for the work order.
        expr: TENANT_RESPONSIBLE
        data_type: VARCHAR(16777216)
        sample_values:
          - 'No'
          - 'Yes'
      - name: VENDOR_NOTES
        description: Date when notes were last updated by the vendor.
        expr: VENDOR_NOTES
        data_type: VARCHAR(16777216)
        sample_values:
          - 08/22/2025
          - 07/08/2025
          - 06/10/2025
      - name: YARDI_PROPERTY_CODE
        description: Unique identifier for a property managed by Yardi, a property management software system.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0001673
          - h0001703
          - h0000505
      - name: YARDI_WORK_ORDER_URL
        description: URL link to the specific work order details page in the Yardi system.
        expr: YARDI_WORK_ORDER_URL
        data_type: VARCHAR(16777216)
        sample_values:
          - https://www.yardipca.com/75881kairospc/Pages/WO.aspx?id=55169
          - https://www.yardipca.com/75881kairospc/Pages/WO.aspx?id=70538
          - https://www.yardipca.com/75881kairospc/Pages/WO.aspx?id=38331
    time_dimensions:
      - name: CALL_DATE
        description: Date and time when the work order was called in or initiated.
        expr: CALL_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2023-01-09T12:25:00.000+0000
          - 2025-03-20T14:38:00.000+0000
          - 2022-06-24T11:38:00.000+0000
      - name: CANCELED_DATE
        description: Date and time when the work order was canceled.
        expr: CANCELED_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2024-08-06T10:49:21.000+0000
          - 2022-10-24T15:06:25.000+0000
          - 2023-02-16T21:50:01.000+0000
      - name: CLOSED_DATE
        description: Date and time when the work order was closed.
        expr: CLOSED_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2024-12-03T17:04:37.000+0000
          - 2022-06-22T17:03:14.000+0000
          - 2024-02-23T16:45:16.000+0000
      - name: CREATED_DATE
        description: Date and time when the work order was created.
        expr: CREATED_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-01-20T08:25:03.000+0000
          - 2021-01-15T00:00:00.000+0000
          - 2023-04-17T00:00:00.000+0000
      - name: ETL_INSERTED_DTM
        description: The date and time when the work order was inserted into the system through an ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-11T13:33:41.490+0000
      - name: FIRST_SCHEDULED_DATE
        description: The date and time when the work order was first scheduled to be performed.
        expr: FIRST_SCHEDULED_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2024-05-21T11:31:47.000+0000
          - 2023-10-18T10:35:09.000+0000
          - 2024-12-13T00:28:30.000+0000
      - name: IN_PROGRESS_DATE
        description: Date and time when the work order was marked as in progress.
        expr: IN_PROGRESS_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2024-08-30T09:16:00.000+0000
          - 2024-04-02T14:52:00.000+0000
          - 2023-08-16T09:45:00.000+0000
      - name: LAST_UPDATED_DATE
        description: The date and time when the work order was last updated.
        expr: LAST_UPDATED_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2021-02-15T14:18:59.000+0000
          - 2023-10-24T20:00:46.887+0000
          - 2022-06-15T14:53:48.000+0000
      - name: WORK_COMPLETED_DATE
        description: Date and time when the work order was completed.
        expr: WORK_COMPLETED_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-06-27T09:49:33.000+0000
          - 2025-05-01T07:34:01.000+0000
          - 2021-02-26T18:09:01.000+0000
    facts:
      - name: BID_AMOUNT
        description: The amount bid by a contractor or supplier for a specific work order.
        expr: BID_AMOUNT
        data_type: NUMBER(15,2)
        access_modifier: public_access
        sample_values:
          - '2085.00'
          - '4962.20'
          - '1635.00'
      - name: CHANGE_ORDER_AMOUNT
        description: The amount of change to the original order value, representing any adjustments or modifications made to the order.
        expr: CHANGE_ORDER_AMOUNT
        data_type: NUMBER(15,2)
        access_modifier: public_access
        sample_values:
          - '370.00'
          - '5270.57'
          - '0.00'
      - name: CHARGE_BACK_AMOUNT
        description: The amount charged back to a customer or vendor for a work order, typically due to a return, refund, or credit.
        expr: CHARGE_BACK_AMOUNT
        data_type: NUMBER(15,2)
        access_modifier: public_access
        sample_values:
          - '276.16'
          - '549.36'
          - '479.13'
      - name: DAYS_SINCE_LAST_UPDATE
        description: The number of days since the work order was last updated.
        expr: DAYS_SINCE_LAST_UPDATE
        data_type: NUMBER(9,0)
        access_modifier: public_access
        sample_values:
          - '72'
          - '708'
          - '981'
      - name: HAS_PERMISSION_TO_ENTER
        description: Indicates whether the work order has been granted permission to enter the site or location where the work is to be performed.
        expr: HAS_PERMISSION_TO_ENTER
        data_type: NUMBER(1,0)
        access_modifier: public_access
        sample_values:
          - '-1'
          - '0'
      - name: INVOICE_HEADER_TOTAL_AMOUNT
        description: The total amount billed to the customer for the work order, including all labor, materials, and other charges.
        expr: INVOICE_HEADER_TOTAL_AMOUNT
        data_type: NUMBER(33,2)
        access_modifier: public_access
        sample_values:
          - '632.10'
          - '6495.00'
          - '2394.00'
      - name: NUMBER_OF_CHARGEBACKS
        description: The total number of chargebacks associated with a work order, indicating the number of times a customer has disputed a charge related to the work performed.
        expr: NUMBER_OF_CHARGEBACKS
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '1'
      - name: NUMBER_OF_TIMES_PENDING_PUNCHLIST_WOHISTORY
        description: The number of times a work order has been pending in a punch list status with a work history entry.
        expr: NUMBER_OF_TIMES_PENDING_PUNCHLIST_WOHISTORY
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '0'
          - '2'
          - '1'
      - name: NUMBER_OF_TIMES_REASSIGNED_WOHISTORY
        description: The number of times a work order has been reassigned throughout its history.
        expr: NUMBER_OF_TIMES_REASSIGNED_WOHISTORY
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '0'
          - '3'
          - '1'
      - name: NUMBER_OF_TIMES_REASSIGNED_WOVENDORPROPOSAL
        description: The number of times a work order was reassigned to a different vendor for proposal.
        expr: NUMBER_OF_TIMES_REASSIGNED_WOVENDORPROPOSAL
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '0'
          - '2'
          - '1'
      - name: NUMBER_OF_TIMES_UNRESPONSIVE_RESIDENT_WOHISTORY
        description: The number of times a resident with a work order history has been unresponsive.
        expr: NUMBER_OF_TIMES_UNRESPONSIVE_RESIDENT_WOHISTORY
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '1'
          - '2'
          - '0'
      - name: NUMBER_OF_TIMES_WORK_COMPLETED_WOHISTORY
        description: The number of times a work order has been completed with a work history record.
        expr: NUMBER_OF_TIMES_WORK_COMPLETED_WOHISTORY
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '2'
          - '3'
          - '1'
      - name: PROPERTY_ID
        description: Unique identifier for a property associated with a work order.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '5714'
          - '2546'
          - '688'
      - name: PROPERTY_KEY
        description: Unique identifier for a specific property or asset being serviced or maintained as part of the work order.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-1499877103179951890'
          - '-8060412989972440853'
          - '-7219175675658469085'
      - name: RELATED_WORK_ORDER_ID
        description: The identifier of a related work order, indicating that the current work order is associated with or dependent on another work order.
        expr: RELATED_WORK_ORDER_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '36088'
          - '58985'
          - '73637'
      - name: RESIDENT_ID
        description: Unique identifier for the resident associated with the work order.
        expr: RESIDENT_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '72689'
          - '88343'
          - '37053'
      - name: RESIDENT_KEY
        description: Unique identifier for the resident associated with the work order.
        expr: RESIDENT_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '7955336039366155910'
          - '7385804023235494898'
          - '6143471392374746884'
      - name: TOTAL_AMOUNT
        description: The total amount of the work order, representing the overall cost or value of the work being performed.
        expr: TOTAL_AMOUNT
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '1719.64'
          - '304.10'
          - '149.99'
      - name: TOTAL_CHARGEBACKS
        description: The total amount of charges that have been reversed or credited back to a customers account due to errors, disputes, or other issues with a work order.
        expr: TOTAL_CHARGEBACKS
        data_type: NUMBER(33,2)
        access_modifier: public_access
        sample_values:
          - '10.00'
          - '4080.00'
          - '2116.00'
      - name: UNIT_ID
        description: Unique identifier for a specific unit or equipment within the organization, used to track and manage work orders.
        expr: UNIT_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '3480'
          - '6883'
          - '624'
      - name: UPDATED_BID_AMOUNT
        description: The amount of the bid that was updated, representing the revised or changed bid value for a work order.
        expr: UPDATED_BID_AMOUNT
        data_type: NUMBER(15,2)
        access_modifier: public_access
        sample_values:
          - '1267.25'
          - '845.00'
          - '850.00'
      - name: VENDOR_ID
        description: Unique identifier for the vendor associated with the work order.
        expr: VENDOR_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '28865'
          - '76427'
          - '75487'
      - name: VENDOR_KEY
        description: Unique identifier for the vendor associated with the work order.
        expr: VENDOR_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-7630539492740085270'
          - '8987090057501508606'
          - '1003117667369507784'
      - name: WORK_ORDER_ID
        description: Unique identifier for a work order, used to track and manage maintenance, repair, or other tasks performed on equipment, assets, or facilities.
        expr: WORK_ORDER_ID
        data_type: NUMBER(21,0)
        access_modifier: public_access
        sample_values:
          - '53043'
          - '47185'
          - '86683'
      - name: WORK_ORDER_KEY
        description: Unique identifier for a work order, used to track and manage a specific maintenance or repair activity.
        expr: WORK_ORDER_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '9029342436334613565'
          - '-5289477508093209070'
          - '-895409696048819663'
    primary_key:
      columns:
        - WORK_ORDER_KEY
    unique_keys:
      - columns:
          - VENDOR_KEY
      - columns:
          - PROPERTY_KEY
      - columns:
          - RESIDENT_KEY
  - name: WORK_ORDER_ATTACHMENTS
    description: This table stores attachments related to work orders, including photos taken at specific properties, with details such as the work order ID, property code, photo name, path, and date, as well as metadata about when and by whom the attachment was added.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: WORK_ORDER_ATTACHMENTS
    dimensions:
      - name: ETL_INSERTED_BY
        description: The user or system account that inserted the attachment into the database during the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - API_USER_DEV
      - name: PHOTO_DATE
        description: Date and time when the photo was taken.
        expr: PHOTO_DATE
        data_type: VARCHAR(200)
        sample_values:
          - '2020-12-11T11:48:33'
          - '2020-12-11T11:48:12'
          - '2023-09-05T08:46:32'
      - name: PHOTO_NAME
        description: The name of the file attached to a work order, typically a photo or document related to the work being performed.
        expr: PHOTO_NAME
        data_type: VARCHAR(200)
        sample_values:
          - ROOF REPORT.pdf
          - 1344_201210103802_001 (2).pdf
          - 1346_201210103845_001 (1).pdf
      - name: PHOTO_PATH
        description: URLs of attached photos or documents related to a work order.
        expr: PHOTO_PATH
        data_type: VARCHAR(500)
        sample_values:
          - https://sakldataservicesprod.blob.core.windows.net/workorder/test/h0000012/photos/1346_201210103845_001 (1).pdf?sp=r&st=2025-09-10T11:25:44Z&se=2099-09-10T19:40:44Z&spr=https&sv=2024-11-04&sr=c&sig=ckkw2IhmTUZdIc29Ng%2BL7Yx0btBcyJP4LNeJyBCTCr8%3D
          - https://sakldataservicesprod.blob.core.windows.net/workorder/test/h0000012/photos/1344_201210103802_001 (2).pdf?sp=r&st=2025-09-10T11:25:44Z&se=2099-09-10T19:40:44Z&spr=https&sv=2024-11-04&sr=c&sig=ckkw2IhmTUZdIc29Ng%2BL7Yx0btBcyJP4LNeJyBCTCr8%3D
          - https://sakldataservicesprod.blob.core.windows.net/workorder/test/h0000022/photos/ROOF REPORT.pdf?sp=r&st=2025-09-10T11:25:44Z&se=2099-09-10T19:40:44Z&spr=https&sv=2024-11-04&sr=c&sig=ckkw2IhmTUZdIc29Ng%2BL7Yx0btBcyJP4LNeJyBCTCr8%3D
      - name: YARDI_PROPERTY_CODE
        description: Unique identifier for a property in the Yardi system, used to associate attachments with a specific property.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(200)
        sample_values:
          - h0000012
          - h0003100
          - h0000022
    time_dimensions:
      - name: ETL_INSERTED_DTM
        description: Date and time when the attachment was inserted into the system through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-10-02T12:42:54.758+0000
          - 2025-10-03T08:04:21.996+0000
          - 2025-10-02T12:43:18.108+0000
    facts:
      - name: ID
        description: Unique identifier for a work order attachment.
        expr: ID
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '901'
          - '1001'
          - '1002'
      - name: WORK_ORDER_ID
        description: Unique identifier for the work order that the attachment is associated with.
        expr: WORK_ORDER_ID
        data_type: NUMBER(38,0)
        access_modifier: public_access
        sample_values:
          - '4483'
          - '44151'
          - '56750'
    primary_key:
      columns:
        - ID
    unique_keys:
      - columns:
          - WORK_ORDER_ID
  - name: WORK_ORDER_INVOICE
    description: This table stores information about invoices related to work orders, including details about the work order, property, vendor, and payment status, as well as timestamps for invoice creation, due date, payment, and posting, to track and manage the financial aspects of work orders.
    base_table:
      database: DISCOVERY_PROD
      schema: DATAHUB
      table: WORK_ORDER_INVOICE
    dimensions:
      - name: ETL_INSERTED_BY
        description: The user or system account that inserted the work order invoice into the system.
        expr: ETL_INSERTED_BY
        data_type: VARCHAR(16777216)
        sample_values:
          - ADF_USER_DEV
          - API_USER_DEV
      - name: INVOICE_MEMO
        description: A brief description of the type of work or service being invoiced, such as maintenance, initial rehabilitation, or preventive maintenance.
        expr: INVOICE_MEMO
        data_type: VARCHAR(16777216)
        sample_values:
          - WO - Maintenance
          - WO - Initial Rehab
          - P-Maintenance
      - name: INVOICE_NOTES
        description: Free-form text notes related to the invoice, including the work order ID, vendor code, and any additional comments or explanations.
        expr: INVOICE_NOTES
        data_type: VARCHAR(16777216)
        sample_values:
          - 63331:06/20/2024
          - 'WORKORDER_ID: 69830 | VENDOR_CODE: v0000678 | NOTES: test notes'
          - 62382:06/06/2024
      - name: INVOICE_SOURCE
        description: The source system or method used to generate the invoice.
        expr: INVOICE_SOURCE
        data_type: VARCHAR(16777216)
        sample_values:
          - KOSAPI
          - VENDORCafe
          - ScanOCR
      - name: INVOICE_STATUS
        description: The current status of the invoice, indicating whether it has been posted, is currently being processed through a workflow, or is awaiting workflow initiation.
        expr: INVOICE_STATUS
        data_type: VARCHAR(16777216)
        sample_values:
          - Posted
          - Workflow in Progress
          - Workflow
      - name: OPEN_INDICATOR
        description: Indicates whether the work order invoice is still open (unpaid) or has been paid.
        expr: OPEN_INDICATOR
        data_type: VARCHAR(16777216)
        sample_values:
          - Paid
      - name: YARDI_PROPERTY_CODE
        description: Unique identifier for a property managed in the Yardi property management system.
        expr: YARDI_PROPERTY_CODE
        data_type: VARCHAR(16777216)
        sample_values:
          - h0000146
          - h0004028
          - h0000540
    time_dimensions:
      - name: DUE_DATE
        description: The date by which the invoice is due for payment.
        expr: DUE_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2022-06-17T00:00:00.000+0000
          - 2022-11-17T00:00:00.000+0000
          - 2023-10-24T00:00:00.000+0000
      - name: ETL_INSERTED_DTM
        description: The date and time when the work order invoice record was inserted into the system through the ETL (Extract, Transform, Load) process.
        expr: ETL_INSERTED_DTM
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2025-11-18T05:48:05.922+0000
          - 2025-11-13T08:27:12.074+0000
          - 2025-11-13T08:59:54.240+0000
      - name: INVOICE_DATE
        description: Date the invoice was generated.
        expr: INVOICE_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2023-05-11T00:00:00.000+0000
          - 2024-03-08T00:00:00.000+0000
          - 2022-06-14T00:00:00.000+0000
      - name: PAID_DATE
        description: Date and time when the invoice was marked as paid.
        expr: PAID_DATE
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2023-08-08T21:25:22.000+0000
          - 2023-08-02T00:13:37.000+0000
          - 2024-09-10T11:36:49.000+0000
      - name: POST_MONTH
        description: The month in which the work order was posted for invoicing.
        expr: POST_MONTH
        data_type: TIMESTAMP_NTZ(9)
        sample_values:
          - 2023-03-01T00:00:00.000+0000
          - 2024-07-01T00:00:00.000+0000
          - 2024-06-01T00:00:00.000+0000
    facts:
      - name: ACCOUNT_ID
        description: Unique identifier for the account associated with the work order invoice.
        expr: ACCOUNT_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '696'
          - '705'
      - name: ACCOUNT_KEY
        description: Unique identifier for the account associated with the work order invoice.
        expr: ACCOUNT_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '3923303937854577399'
          - '8817975702393619368'
      - name: PAYABLE_ID
        description: Unique identifier for the payable associated with the work order invoice.
        expr: PAYABLE_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '300074698'
          - '300074816'
          - '300070422'
      - name: PROPERTY_ID
        description: Unique identifier for the property associated with the work order invoice.
        expr: PROPERTY_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '7804'
          - '1078'
          - '9970'
      - name: PROPERTY_KEY
        description: Unique identifier for a property associated with the work order invoice.
        expr: PROPERTY_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-1965321265119917481'
          - '-1196499207120614130'
          - '6517346267157219994'
      - name: RESIDENT_ID
        description: Unique identifier for the resident associated with the work order invoice.
        expr: RESIDENT_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '31695'
          - '30068'
          - '51693'
      - name: RESIDENT_KEY
        description: Unique identifier for the resident associated with the work order invoice.
        expr: RESIDENT_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-5558566526684918278'
          - '5217221728503519292'
          - '-5998208107825902567'
      - name: TOTAL_AMOUNT
        description: The total amount invoiced for a work order, representing the sum of all charges, including labor, materials, and other expenses.
        expr: TOTAL_AMOUNT
        data_type: NUMBER(21,2)
        access_modifier: public_access
        sample_values:
          - '5718.00'
          - '9622.85'
          - '279.18'
      - name: UNIT_ID
        description: Unique identifier for the unit or equipment being serviced or maintained, as referenced in the work order and invoice.
        expr: UNIT_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '107'
          - '9715'
          - '3078'
      - name: VENDOR_ID
        description: Unique identifier for the vendor associated with the work order invoice.
        expr: VENDOR_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '43172'
          - '28456'
          - '58810'
      - name: VENDOR_KEY
        description: Unique identifier for the vendor associated with the work order invoice.
        expr: VENDOR_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '5362073873431694033'
          - '-8996876093463792467'
          - '7881216885354403809'
      - name: WORK_ORDER_ID
        description: Unique identifier for a work order that has been invoiced.
        expr: WORK_ORDER_ID
        data_type: NUMBER(21,0)
        access_modifier: public_access
        sample_values:
          - '65130'
          - '65722'
          - '63893'
      - name: WORK_ORDER_INVOICE_ID
        description: Unique identifier for a work order invoice.
        expr: WORK_ORDER_INVOICE_ID
        data_type: NUMBER(18,0)
        access_modifier: public_access
        sample_values:
          - '71933'
          - '71927'
          - '71928'
      - name: WORK_ORDER_INVOICE_KEY
        description: Unique identifier for a work order invoice.
        expr: WORK_ORDER_INVOICE_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '-8106386400657093596'
          - '7978238216882358704'
          - '-4985368641291093803'
      - name: WORK_ORDER_KEY
        description: Unique identifier for a work order, used to link work order details to corresponding invoices.
        expr: WORK_ORDER_KEY
        data_type: NUMBER(19,0)
        access_modifier: public_access
        sample_values:
          - '1662004081591369625'
          - '-8442467721832572770'
          - '-3095423654497498208'
    primary_key:
      columns:
        - WORK_ORDER_INVOICE_KEY
    unique_keys:
      - columns:
          - WORK_ORDER_KEY
      - columns:
          - PROPERTY_KEY
      - columns:
          - RESIDENT_KEY
      - columns:
          - VENDOR_KEY
relationships:
  - name: '"Lead,Property"'
    left_table: LEAD
    right_table: PROPERTY
    relationship_columns:
      - left_column: PROPERTY_KEY
        right_column: PROPERTY_KEY
  - name: '"Leads, Activity"'
    left_table: LEAD
    right_table: LEAD_ACTIVITY
    relationship_columns:
      - left_column: LEAD_KEY
        right_column: LEAD_KEY
  - name: '"Leads, Communication"'
    left_table: LEAD
    right_table: LEAD_COMMUNICATION
    relationship_columns:
      - left_column: LEAD_KEY
        right_column: LEAD_KEY
  - name: '"lead ,RESIDENT"'
    left_table: LEAD
    right_table: RESIDENT
    relationship_columns:
      - left_column: LEAD_KEY
        right_column: LEAD_KEY
  - name: '"Properties,Devices"'
    left_table: PROPERTY
    right_table: PROPERTY_DEVICE
    relationship_columns:
      - left_column: PROPERTY_KEY
        right_column: PROPERTY_KEY
  - name: '"Properties,Services"'
    left_table: PROPERTY
    right_table: PROPERTY_SERVICES
    relationship_columns:
      - left_column: PROPERTY_KEY
        right_column: PROPERTY_KEY
  - name: '"Property, Work_order_invoice"'
    left_table: PROPERTY
    right_table: WORK_ORDER_INVOICE
    relationship_columns:
      - left_column: PROPERTY_KEY
        right_column: PROPERTY_KEY
  - name: '"Property,Lease"'
    left_table: PROPERTY
    right_table: LEASE
    relationship_columns:
      - left_column: PROPERTY_KEY
        right_column: PROPERTY_KEY
  - name: '"Property,Property_hoa"'
    left_table: PROPERTY
    right_table: PROPERTY_HOA
    relationship_columns:
      - left_column: PROPERTY_KEY
        right_column: PROPERTY_KEY
  - name: '"Property,Property_master_status"'
    left_table: PROPERTY
    right_table: PROPERTY_MASTER_STATUS
    relationship_columns:
      - left_column: PROPERTY_KEY
        right_column: PROPERTY_KEY
  - name: '"Property,balancesheet"'
    left_table: PROPERTY
    right_table: BALANCE_SHEET
    relationship_columns:
      - left_column: PROPERTY_KEY
        right_column: PROPERTY_KEY
  - name: '"Property,rent_roll"'
    left_table: PROPERTY
    right_table: RENT_ROLL
    relationship_columns:
      - left_column: PROPERTY_KEY
        right_column: PROPERTY_KEY
  - name: '"Property,resident_charge"'
    left_table: PROPERTY
    right_table: RESIDENT_CHARGE
    relationship_columns:
      - left_column: PROPERTY_KEY
        right_column: PROPERTY_KEY
  - name: '"Property,residentreciept"'
    left_table: PROPERTY
    right_table: RESIDENT_RECEIPT
    relationship_columns:
      - left_column: PROPERTY_KEY
        right_column: PROPERTY_KEY
  - name: '"Property.Work_order"'
    left_table: PROPERTY
    right_table: WORK_ORDER
    relationship_columns:
      - left_column: PROPERTY_KEY
        right_column: PROPERTY_KEY
  - name: '"rent_roll , RESIDENT"'
    left_table: RENT_ROLL
    right_table: RESIDENT
    relationship_columns:
      - left_column: RESIDENT_KEY
        right_column: RESIDENT_KEY
  - name: '"RESIDENT, RESIDENT_CHARGE"'
    left_table: RESIDENT
    right_table: RESIDENT_CHARGE
    relationship_columns:
      - left_column: RESIDENT_KEY
        right_column: RESIDENT_KEY
  - name: '"RESIDENT, work_order_invoice"'
    left_table: RESIDENT
    right_table: WORK_ORDER_INVOICE
    relationship_columns:
      - left_column: RESIDENT_KEY
        right_column: RESIDENT_KEY
  - name: '"RESIDENT,lease"'
    left_table: RESIDENT
    right_table: LEASE
    relationship_columns:
      - left_column: RESIDENT_KEY
        right_column: RESIDENT_KEY
  - name: '"Resident,Workorder"'
    left_table: RESIDENT
    right_table: WORK_ORDER
    relationship_columns:
      - left_column: RESIDENT_KEY
        right_column: RESIDENT_KEY
  - name: '"RESIDENT_CHARGE , RESIDENT_RECEIPT"'
    left_table: RESIDENT_CHARGE
    right_table: RESIDENT_RECEIPT
    relationship_columns:
      - left_column: RESIDENT_CHARGE_KEY
        right_column: RESIDENT_CHARGE_KEY
  - name: '"resident_charge, charge_type"'
    left_table: RESIDENT_CHARGE
    right_table: CHARGE_TYPE
    relationship_columns:
      - left_column: CHARGE_CODE
        right_column: CHARGE_CODE
  - name: '"VENDOR ,work_order_invoice"'
    left_table: VENDOR
    right_table: WORK_ORDER_INVOICE
    relationship_columns:
      - left_column: VENDOR_KEY
        right_column: VENDOR_KEY
  - name: '"VENDOR,WORK_ORDER"'
    left_table: VENDOR
    right_table: WORK_ORDER
    relationship_columns:
      - left_column: VENDOR_KEY
        right_column: VENDOR_KEY
  - name: '"WORK_ORDER , work_order_attachments"'
    left_table: WORK_ORDER
    right_table: WORK_ORDER_ATTACHMENTS
    relationship_columns:
      - left_column: WORK_ORDER_ID
        right_column: WORK_ORDER_ID
  - name: '"WORK_ORDER , work_order_invoice"'
    left_table: WORK_ORDER
    right_table: WORK_ORDER_INVOICE
    relationship_columns:
      - left_column: WORK_ORDER_KEY
        right_column: WORK_ORDER_KEY
$$;

/*ROLLBACK*/

DROP SEMANTIC VIEW IF EXISTS DISCOVERY_PROD.DATAHUB.DATAHUB;