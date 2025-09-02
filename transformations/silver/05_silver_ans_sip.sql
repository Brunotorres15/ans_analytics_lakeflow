CREATE STREAMING LIVE TABLE dev.silver.silver_ans_sip;

APPLY CHANGES INTO dev.silver.silver_ans_sip
from STREAM(vw_silver_ans_sip)
  KEYS(event_uuid)
  --APPLY AS DELETE WHEN change_type = "delete"
  SEQUENCE BY tratamento_ts
  COLUMNS * EXCEPT (source_ingestion)
  STORED AS SCD TYPE 1;