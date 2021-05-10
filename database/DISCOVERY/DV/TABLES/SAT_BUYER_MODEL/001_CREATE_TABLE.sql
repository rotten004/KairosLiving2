/*CHANGE*/
CREATE OR REPLACE TABLE dv.sat_buyer_model (
  table_key                   VARCHAR(40)         NOT NULL,
  buyer_key                   VARCHAR(40)         NOT NULL,
  effective_from_date         TIMESTAMP_NTZ(9)    NOT NULL,
  effective_to_date           TIMESTAMP_NTZ(9)    NOT NULL,
  buyer_id                    VARCHAR(255)        NOT NULL,
  type                        VARCHAR(50),
  annual_vacant_utilities_amt NUMBER,
  bad_debt_pct                NUMBER(6,5),
  bd_reserve_ind              BOOLEAN,
  capex_amt                   NUMBER,
  exit_cap_pct                NUMBER(6,5),
  exit_costs_pct              NUMBER(6,5),
  expense_growth_pct          NUMBER(6,5),
  hc_z_rent_basis_pct         NUMBER(6,5),
  hold_term                   VARCHAR(255),
  initial_vac_term            VARCHAR(255),
  interest_expense_pct        NUMBER(6,5),
  interest_rate_spread_pct    NUMBER(6,5),
  lease_fee_pct               NUMBER(6,5),
  ltv_pct                     NUMBER(6,5),
  m_and_t_amt                 NUMBER,
  max_offer_to_list_pct       NUMBER(6,5),
  projected_hpa_pct           NUMBER(6,5),
  prop_mgmt_pct               NUMBER(6,5),
  r_and_m_amt                 NUMBER,
  rehab_fee_pct               NUMBER(6,5),
  rent_growth_pct             NUMBER(6,5),
  req_cap_rate_pct            NUMBER(6,5),
  req_discount_pct            NUMBER(6,5),
  reqd_ann_flip_return_pct    NUMBER(6,5),
  reqd_flip_profit_amt        NUMBER,
  turn_amt                    NUMBER,
  vacancy_pct                 NUMBER(6,5),
  zillow_premium_pct          NUMBER(6,5),
  etl_inserted_date           TIMESTAMP_NTZ(9)    NOT NULL,
  etl_inserted_by             VARCHAR(100)        NOT NULL,
  is_current                  BOOLEAN             NOT NULL,
  hash_diff_key               VARCHAR(40)         NOT NULL,
  etl_task_key                NUMBER              NOT NULL,
  
  CONSTRAINT pk_sat_buyer_model PRIMARY KEY (table_key),
  CONSTRAINT ak_sat_buyer_model UNIQUE (buyer_id, effective_from_date)
);


/*ROLLBACK*/
DROP TABLE IF EXISTS dv.sat_buyer_model;