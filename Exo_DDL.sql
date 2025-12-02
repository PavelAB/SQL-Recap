-- Exercice 1.1
-- A -> OK
CREATE TABLE T_office 
(	office_id INTEGER,
	office_adress VARCHAR(30),
	CONSTRAINT PK_office PRIMARY KEY (office_id)
)

-- B -> crs name -> crs_name
CREATE TABLE T_course
(	crs_code CHAR(8) NOT NULL PRIMARY KEY,
	crs_name VARCHAR(30),
	CONSTRAINT UK_crs UNIQUE (crs_name)
)

-- C
-- -> ON DELETE same line, and column must be NULL
CREATE TABLE T_professor
(	prf_id INTEGER NOT NULL PRIMARY KEY,
	prf_name VARCHAR(30),
	prf_course CHAR(8) NULL, 
	office_id INTEGER,
	CONSTRAINT FK_office FOREIGN KEY (office_id) REFERENCES T_office(office_id),
	CONSTRAINT FK_course FOREIGN KEY (prf_course) REFERENCES T_course(crs_code) ON DELETE SET NULL,
	CONSTRAINT UK_prf_name UNIQUE (prf_name)
)
