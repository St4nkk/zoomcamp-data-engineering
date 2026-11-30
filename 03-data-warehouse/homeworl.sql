CREATE OR REPLACE EXTERNAL TABLE `kestra-snadbox.zoomcamp.external_yellow_tripdata_2024`
OPTIONS (
    format = 'parquet',
    uris = [
        'gs://kestra-snadbox-kestra/yellow_tripdata_2024-*.parquet'
    ]
);

SELECT *
FROM kestra-snadbox.zoomcamp.external_yellow_tripdata_2024
LIMIT 10;

CREATE OR REPLACE TABLE kestra-snadbox.zoomcamp.yellow_tripdata_2024
AS SELECT *
FROM kestra-snadbox.zoomcamp.external_yellow_tripdata_2024;


-- q1
SELECT 
COUNT(*)
FROM kestra-snadbox.zoomcamp.yellow_tripdata_2024;
-- 20332093

-- q2
SELECT  COUNT(DISTINCT PULocationID)
FROM kestra-snadbox.zoomcamp.external_yellow_tripdata_2024;

SELECT  COUNT(DISTINCT PULocationID)
FROM kestra-snadbox.zoomcamp.yellow_tripdata_2024;

-- q3
SELECT  PULocationID
FROM kestra-snadbox.zoomcamp.yellow_tripdata_2024;

SELECT  PULocationID, DOLocationID
FROM kestra-snadbox.zoomcamp.yellow_tripdata_2024;

-- q4
SELECT COUNT(*)
FROM kestra-snadbox.zoomcamp.yellow_tripdata_2024
WHERE fare_amount = 0;

-- q5
CREATE OR REPLACE TABLE kestra-snadbox.zoomcamp.yellow_tripdata_2024_partitioned_clustered
PARTITION BY DATE(tpep_pickup_datetime)
CLUSTER BY VendorID
AS SELECT *
FROM kestra-snadbox.zoomcamp.external_yellow_tripdata_2024;

-- q6
SELECT DISTINCT(VendorID)
FROM  kestra-snadbox.zoomcamp.yellow_tripdata_2024
WHERE tpep_pickup_datetime >= '2024-03-01' 
  AND tpep_pickup_datetime < '2024-03-16';

  SELECT DISTINCT(VendorID)
FROM  kestra-snadbox.zoomcamp.yellow_tripdata_2024_partitioned_clustered
WHERE tpep_pickup_datetime >= '2024-03-01' 
  AND tpep_pickup_datetime < '2024-03-16';

-- q9
SELECT COUNT(*)
FROM kestra-snadbox.zoomcamp.yellow_tripdata_2024;