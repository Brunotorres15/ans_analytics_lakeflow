CREATE OR REFRESH TEMPORARY STREAMING LIVE TABLE dev.silver.temp_tb_validacao_sip
(
  CONSTRAINT invalid_qtd_benef EXPECT (
    qt_benef_fora_carencia <> 'nan'
    AND CAST(qt_benef_fora_carencia AS DOUBLE) > 0
  ),
  CONSTRAINT invalid_porte_operadora EXPECT (
    PORTE_OPERADORA <> '0'
    AND PORTE_OPERADORA <> 'nan'
  ),
  CONSTRAINT invalid_vl_despesa EXPECT (
    VL_DESPESA_ASST_LIQ <> 'nan'
    AND CAST(VL_DESPESA_ASST_LIQ AS DOUBLE) > 0
  ),
  CONSTRAINT invalid_qt_eventos EXPECT (
    QT_EVENTOS <> 'nan'
    AND CAST(QT_EVENTOS AS DOUBLE) > 0
  )
)
PARTITIONED BY (fl_invalid_data)
AS 
SELECT
  *,
  CASE 
    WHEN qt_benef_fora_carencia = 'nan' 
         OR CAST(qt_benef_fora_carencia AS DOUBLE) < 1
         OR PORTE_OPERADORA = '0'
         OR PORTE_OPERADORA = 'nan'
         OR VL_DESPESA_ASST_LIQ = 'nan'
         OR CAST(VL_DESPESA_ASST_LIQ AS DOUBLE) < 1
         OR QT_EVENTOS = 'nan'
         OR CAST(QT_EVENTOS AS DOUBLE) < 1
      THEN TRUE
    ELSE FALSE
  END AS fl_invalid_data
FROM STREAM(vw_bronze_ans_sip);
