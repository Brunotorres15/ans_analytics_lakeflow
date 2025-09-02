
CREATE OR REFRESH STREAMING LIVE TABLE `bronze_ans_sip` 
TBLPROPERTIES ("quality" = "bronze")
AS
SELECT
    *,
    _metadata.file_path,
    current_timestamp() as ingest_ts
FROM cloud_files(
    '/Volumes/dev/landing/raw_ans',
    'parquet'
);
