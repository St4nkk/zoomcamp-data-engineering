CREATE EXTERNAL TABLE `zoomcamp.external_yellow_tripdata_2019_2020`
OPTIONS (
  format = 'CSV',
  uris = [
    'gs://kestra-snadbox-kestra/yellow/yellow_tripdata_2019-*.csv.gz', 
    'gs://kestra-snadbox-kestra/yellow/yellow_tripdata_2020-*.csv.gz'
  ],
  skip_leading_rows = 1
);


CREATE OR REPLACE TABLE zoomcamp.yellow_tripdata_2019_2020 AS 
SELECT *
FROM `zoomcamp.external_yellow_tripdata_2019_2020`;


CREATE EXTERNAL TABLE `zoomcamp.external_green_tripdata_2019_2020`
OPTIONS (
  format = 'CSV',
  uris = [
    'gs://kestra-snadbox-kestra/green/green_tripdata_2019-*.csv.gz', 
    'gs://kestra-snadbox-kestra/green/green_tripdata_2020-*.csv.gz'
  ],
  skip_leading_rows = 1
);


CREATE OR REPLACE TABLE zoomcamp.green_tripdata_2019_2020 AS 
SELECT *
FROM `zoomcamp.external_green_tripdata_2019_2020`;
