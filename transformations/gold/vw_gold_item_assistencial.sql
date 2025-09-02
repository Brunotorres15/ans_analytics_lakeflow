CREATE OR REFRESH STREAMING LIVE VIEW vw_gold_item_assistencial
AS
SELECT
  ID_ITEM_ASST,
  NM_ITEM_ASST,
  tratamento_ts
FROM STREAM(vw_silver_ans_sip);
