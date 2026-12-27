-- One row that proves which environment the job used.
-- :catalog_name comes from the job parameter with the same name.
SELECT
  :catalog_name                      AS catalog,
  count(*)                           AS silver_rows,
  count_if(pii = 'masked')           AS masked_rows,
  count(DISTINCT patient_id)         AS patients
FROM IDENTIFIER(:catalog_name || '.demo02.health_silver');
