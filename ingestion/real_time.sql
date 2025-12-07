-- ----------------------------------
-- Ingest fund transfer data (JSON format)
-- Real-time payment transactions performed by customers
-- Streaming data available in real-time through Kafka
-- ----------------------------------

CREATE OR REFRESH STREAMING TABLE users.ricky_kartolo.fund_trans_bronze AS
  SELECT
    -- value::string:events,                 -- extract the field `events`
    value,
    to_timestamp(value::string:ts) as ts  -- extract the field `ts` and cast to timestamp
  FROM STREAM read_kafka(
    bootstrapServers => 'ricky-cloud-kafka-ricky-cloud-kafka.j.aivencloud.com:12483',
    subscribe => 'fund_transfers',
    options => {
      "security.protocol": "SSL",
      "ssl.truststore.location": "/Volumes/users/ricky_kartolo/kafka_certs/truststore.jks",
      "ssl.truststore.password": dbutils.secrets.get(scope="ricky-secrets", key="truststore_pass"),
      "ssl.keystore.location": "/Volumes/users/ricky_kartolo/kafka_certs/keystore.jks",
      "ssl.keystore.password": dbutils.secrets.get(scope="ricky-secrets", key="keystore_pass")
    }
  );

-- Ricky
-- 1. Update source to point to kakfa topic
-- 2. ensure watermark logic is present (describe the logic)
-- 3. simulate data to show streaming