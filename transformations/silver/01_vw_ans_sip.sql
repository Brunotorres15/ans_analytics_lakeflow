CREATE TEMPORARY STREAMING LIVE VIEW vw_bronze_ans_sip
AS
  SELECT 
  *
  EXCEPT(nome_arquivo, _rescued_data, file_path, ingest_ts)
  from STREAM(LIVE.bronze_ans_sip)