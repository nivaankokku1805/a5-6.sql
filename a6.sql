CREATE TABLE IF NOT EXISTS DEPARTMENT(
    EMPLOYEE_ID TEXT,
    NAME TEXT,
    DEPARTMENT_id TEXT,
    MANAGER_ID TEXT,
    SALARY REAL
);

INSERT INTO DEPARTMENT (EMPLOYEE_ID, NAME, DEPARTMENT_ID, MANAGER_ID, SALARY) VALUES
('100', 'STEVEN KING', '90', '100', 24000),
('101', 'NEENA KAMER', '90', '100', 17000),
('102', 'LEX DE HAGE', '90', '100', 17000),
('103', 'ALEXANDER HUNOLD', '60', '102', 9000),
('104', 'BRUCE ERNST', '60', '102', 6000),
('105', 'DAVID AUSTIN', '60', '102', 4800),
('106', 'VIVIAN WARD', '60', '102', 4800),
('107', 'DANA LEE', '60', '102', 42000),
('108', 'JOHN FAYE', '60', '102', 42000),
('109', 'DANIEL FAVENNE', '60', '102', 90000),
('110', 'MATTHEW WEISS', '60', '102', 60000),
('111', 'MARK HUNOLD', '60', '102', 90000),
('112', 'JULIET BROWN', '60', '102', 64000),
('113', 'LUCAS POOLE', '60', '102', 58000),
('114', 'DANA SCOTT', '60', '102', 48000),
('115', 'JOHN RUSSELL', '60', '102', 32000);

select* from department;
DROP TABLE DEPARTMENT;

SELECT department_id AS "DEPARTMENT CODE",
    COUNT(*) AS "NUMBER OF EMPLOYEES"
FROM department
GROUP BY department_id;

SELECT department_id, SUM(salary)
FROM department
GROUP BY department_id;

SELECT department_id AS "DEPARTMENT CODE",
    COUNT(*) AS "NUMBER OF EMPLOYEES",
    SUM(salary) AS "TOTAL SALARY"
FROM department
GROUP BY department_id;

SELECT department_id AS "DEPARTMENT CODE",
    SUM(salary) AS "TOTAL SALARY"
FROM department
GROUP BY department_id;

SELECT department_id, COUNT(*) AS "NUMBER OF EMPLOYEES"
FROM department
GROUP BY department_id
HAVING COUNT(*) > 2;
    