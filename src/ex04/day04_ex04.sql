CREATE OR REPLACE VIEW v_symmetric_union AS
(WITH tab1 AS (SELECT person_id FROM person_visits WHERE visit_date = '2022-01-02'
EXCEPT
SELECT person_id FROM person_visits WHERE visit_date = '2022-01-06'),
tab2 AS (SELECT person_id FROM person_visits WHERE visit_date = '2022-01-06'
EXCEPT
SELECT person_id FROM person_visits WHERE visit_date = '2022-01-02')
SELECT * FROM tab1
UNION
SELECT * FROM tab2
ORDER BY person_id);

SELECT *
FROM v_symmetric_union;

