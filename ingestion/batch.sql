-- ----------------------------------
-- Ingest relationship data (from delta table)
-- Represents the relationship between the bank and the customer
-- Source: Internal banking databases
-- ----------------------------------
CREATE OR REFRESH STREAMING TABLE sql_server_customer_bronze
AS
SELECT *
FROM STREAM(marcus_tay.maybank_sql_server.customer_bronze);

-- ----------------------------------
-- Ingest relationship data (CSV format)
-- Represents the relationship between the bank and the customer
-- Source: Internal banking databases
-- ----------------------------------

CREATE OR REFRESH STREAMING TABLE relationship_bronze
AS
SELECT *
FROM STREAM read_files(
  '/Volumes/marcus_tay/dbdemos_fsi_credit/credit_raw_data/internalbanking/relationship',
  format => 'csv',
  header => true,
  inferSchema => true,
  inferColumnTypes => true
);

-- ----------------------------------
-- Ingest account data (CSV format)
-- Customer account informatio n from internal banking systems
-- Daily ingestion via CDC pipeline
-- ----------------------------------

-- CREATE OR REFRESH STREAMING TABLE account_bronze
-- AS
-- SELECT *
-- FROM STREAM read_files(
--   '/Volumes/marcus_tay/dbdemos_fsi_credit/credit_raw_data/internalbanking/account',
--   format => 'csv',
--   header => true,
--   inferSchema => true,
--   inferColumnTypes => true
-- );

-- (CONSTRAINT account_id_not_null EXPECT (account_id IS NOT NULL) ON VIOLATION DROP ROW,
-- CONSTRAINT balance_non_negative EXPECT (balance >= 0)ON VIOLATION DROP ROW)

CREATE OR REFRESH STREAMING TABLE account_bronze (
  id INT,
  branch INT,
  acc_type INT,
  currency STRING,
  balance DOUBLE,
  cust_id INT,
  interest_rate DOUBLE,
  available_balance DOUBLE,
  status INT,
  operation STRING,
  CONSTRAINT balance_non_zero EXPECT (balance > 0) ON VIOLATION DROP ROW,
  CONSTRAINT available_balance_non_zero EXPECT (available_balance > 0) ON VIOLATION DROP ROW
)
AS
SELECT
  id,
  branch,
  acc_type,
  currency,
  balance,
  cust_id,
  interest_rate,
  available_balance,
  status,
  operation
FROM STREAM read_files(
  '/Volumes/marcus_tay/dbdemos_fsi_credit/credit_raw_data/internalbanking/account',
  format => 'csv',
  header => true,
  inferSchema => true,
  inferColumnTypes => true
);


-- ----------------------------------
-- Ingest telco partner data (JSON format)
-- External partner data to augment internal banking data
-- Weekly ingestion containing payment features for common customers
-- Used to evaluate creditworthiness through alternative data sources
-- ----------------------------------

CREATE OR REFRESH STREAMING TABLE share_telco_bronze
AS
SELECT *
FROM STREAM(maybank_share.db_demos_lakehouse_fsi_credit.telco_bronze);
