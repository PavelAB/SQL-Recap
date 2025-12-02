-- 2.4.7

SELECT section_id, MAX(year_result) as 'Résultat maximum'
FROM student
GROUP BY section_id

-- 2.4.8

SELECT section_id, AVG(CONVERT(FLOAT, year_result))
FROM student
WHERE section_id like '10%'
GROUP BY section_id

-- 2.4.9

SELECT MONTH(birth_date) as 'Mois de naissance', AVG(year_result) as 'Moyenne'
FROM student
WHERE YEAR(birth_date) BETWEEN 1970 AND 1985
GROUP BY MONTH(birth_date)

-- 2.4.10

SELECT section_id, AVG(CONVERT(FLOAT, year_result))
FROM student
GROUP BY section_id
HAVING COUNT(first_name) > 3

-- 2.4.11

SELECT section_id, AVG(year_result), MAX(year_result)
FROM student
GROUP BY section_id
HAVING AVG(year_result) > 8

-- 2.5.6

SELECT section_id, course_id, AVG(CONVERT(FLOAT, year_result))
FROM student
WHERE section_id IN (1010, 1320)
GROUP BY ROLLUP (section_id, course_id)

-- 2.5.7

SELECT section_id, course_id, AVG(CONVERT(FLOAT, year_result))
FROM student
WHERE section_id IN (1010, 1320)
GROUP BY CUBE (course_id, section_id)
