CREATE OR REPLACE VIEW v_generated_dates AS
SELECT DISTINCT generate_series('2022-01-01'::date, '2022-01-31'::date, '1 days')::date AS generated_date
FROM generate_series('2022-01-01'::date, '2022-01-31'::date, '1 days') 
ORDER BY 1;

SELECT * 
FROM v_generated_dates;
