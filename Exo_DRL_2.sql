-- 2.3.7

SELECT AVG(year_result) as 'Résultat annuel moyen'
FROM student

-- 2.3.8

SELECT MAX(year_result)
FROM student

-- 2.3.9
SELECT SUM(year_result) 
FROM student

-- 2.3.10

SELECT MIN(year_result)
FROM student

-- 2.3.11

SELECT COUNT(*) 
FROM student

-- 2.3.12

SELECT login, YEAR(birth_date) as "Année de naissance"
FROM student
WHERE YEAR(birth_date) > 1970

-- 2.3.13

SELECT login, last_name
FROM student
WHERE LEN(last_name) >= 8

-- 2.3.14

SELECT UPPER(last_name) as 'Nom de famille', first_name, year_result
FROM student
WHERE year_result >= 16
ORDER BY year_result DESC

-- 2.3.15

SELECT last_name, first_name, login, LOWER(CONCAT(SUBSTRING(first_name, 1, 2), SUBSTRING(last_name, 1, 4))) as 'Nouveau login'
FROM student
WHERE year_result BETWEEN 6 AND 10

-- 2.3.16

SELECT last_name, first_name, login ,CONCAT(RIGHT(first_name, 3), YEAR(GETDATE()) - YEAR(birth_date)) as 'Nouveau login'
FROM student
WHERE year_result IN (10, 12, 14)

-- 2.3.17

SELECT last_name, login, year_result
FROM student
WHERE LEFT(last_name, 1) IN ('D','M','S')
ORDER BY birth_date

-- 2.3.18

SELECT last_name, login, year_result
FROM student
WHERE year_result > 10 AND year_result % 2 = 1
ORDER BY year_result DESC

-- 2.3.19

SELECT COUNT(*)
FROM student
WHERE LEN(last_name) >= 7

-- 2.3.20

SELECT last_name, year_result, IIF(year_result >= 12, 'OK', 'KO' )
FROM student
WHERE YEAR(birth_date) < 1955

-- 2.3.21

SELECT 
	last_name, 
	year_result, 
	CASE
		WHEN year_result < 10 THEN 'inférieure'
		WHEN year_result = 10 THEN 'neutre'
		WHEN year_result > 10 THEN 'supérieure'
	END as 'Catégorie'
FROM student
WHERE YEAR(birth_date) BETWEEN 1955 AND 1965

-- 2.3.22

SELECT last_name, year_result, FORMAT(birth_date, 'dd MMMM yyyy', 'fr')
FROM student
WHERE YEAR(birth_date) BETWEEN 1975 AND 1985

-- 2.3.23

SELECT last_name, MONTH(birth_date), year_result, IIF(year_result = 4, NULL, year_result) as 'Nouveau résultat'
FROM student
WHERE MONTH(birth_date) NOT IN (1,2,12) AND year_result < 7
