CREATE OR REFRESH STREAMING LIVE TABLE dev.silver.tb_quarentena
TBLPROPERTIES ("quality" = "silver")
AS
  SELECT 
  GR_MODALIDADE,
  COBERTURA,
  ID_TRIMESTRE,
  CONTRATACAO,
  ID_ITEM_ASST, 
  DE_ITEM_ASST,
  CAST(qt_benef_fora_carencia AS STRING) AS qt_benef_fora_carencia,
  CAST(VL_DESPESA_ASST_LIQ AS STRING) AS VL_DESPESA_ASST_LIQ,
  CAST(QT_EVENTOS AS STRING) AS QT_EVENTOS,
  CAST(PORTE_OPERADORA AS STRING) AS PORTE_OPERADORA,
  fl_invalid_data
  from STREAM(dev.silver.temp_tb_validacao_sip)
  where fl_invalid_data=TRUE;