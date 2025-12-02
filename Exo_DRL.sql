-- 2.1.2
SELECT first_name, birth_date, login, year_result
FROM student
-- 2.1.3
SELECT CONCAT(first_name, ' ', last_name) as 'Student name', student_id, birth_date
FROM student
-- 2.1.4
SELECT CONCAT_WS(' | ', student_id, first_name, last_name, login, birth_date, year_result, section_id, course_id) as 'Info Étudiant' 
FROM student

-- 2.2.1
SELECT login, year_result
FROM student
WHERE year_result > 16

-- 2.2.2
SELECT last_name, section_id
FROM student
WHERE first_name = 'Georges'

-- 2.2.3
SELECT last_name, year_result
FROM student
WHERE year_result BETWEEN 12 AND 16

-- 2.2.4
SELECT last_name, student_id, section_id, year_result
FROM student
WHERE section_id NOT IN (1010, 1020, 1110)

-- 2.2.5
SELECT last_name, section_id
FROM student
WHERE last_name LIKE '%r'

-- 2.2.6
SELECT last_name, year_result
FROM student 
WHERE year_result > 10 AND last_name LIKE '__n%'

-- 2.2.7
SELECT last_name, year_result
FROM student 
WHERE year_result <= 3
ORDER BY year_result desc

-- 2.2.8
SELECT CONCAT(last_name, ' ', first_name) as 'Nom complet', year_result
FROM student 
WHERE section_id LIKE 1010
ORDER BY last_name

-- 2.2.9
SELECT last_name, section_id, year_result 
FROM student 
WHERE section_id IN (1010, 1020) AND year_result NOT BETWEEN 12 AND 18
ORDER BY section_id 

-- 2.2.10
SELECT last_name, section_id, year_result*5 as 'Résultat sur 100' 
FROM student
WHERE section_id LIKE '13%' AND year_result*5 <= 60
ORDER BY year_result desc






