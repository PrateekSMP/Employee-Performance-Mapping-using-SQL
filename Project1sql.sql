# Project 1- HR Department 

-- Q1 Create the database
CREATE DATABASE if not exists employee;
USE employee;
-- Q2 Create an ER diagram for the given employee database(ATTACHED SCREENSHOT)  

-- Q3 Fetch employee details
SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT 
FROM emp_record_table;

-- Q4 Fetch employees based on EMP_RATING
SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT, EMP_RATING 
FROM emp_record_table 
WHERE EMP_RATING < 2 
   OR EMP_RATING > 4 
   OR (EMP_RATING BETWEEN 2 AND 4);

-- Q5 Concatenate FIRST_NAME and LAST_NAME for Finance department employees
SELECT CONCAT(FIRST_NAME, ' ', LAST_NAME) AS NAME 
FROM emp_record_table 
WHERE DEPT = 'Finance';

-- Q6 List employees who have reporters
SELECT MANAGER_ID, COUNT(EMP_ID) AS Number_of_Reporters 
FROM emp_record_table 
GROUP BY MANAGER_ID 
HAVING COUNT(EMP_ID) > 0;

-- Q7 List employees from Healthcare and Finance departments using UNION
SELECT * FROM emp_record_table WHERE DEPT = 'Healthcare'
UNION 
SELECT * FROM emp_record_table WHERE DEPT = 'Finance';

-- Q8 Group employees by department and show ratings
SELECT DEPT, EMP_ID, FIRST_NAME, LAST_NAME, ROLE, EMP_RATING,
MAX(EMP_RATING) OVER (PARTITION BY DEPT) AS Max_Rating
FROM emp_record_table;

-- Q9 Calculate minimum and maximum salary for each role
SELECT ROLE, MIN(SALARY) AS Min_Salary, MAX(SALARY) AS Max_Salary 
FROM emp_record_table 
GROUP BY ROLE;

-- Q10 Rank employees based on experience
SELECT EMP_ID,FIRST_NAME,LAST_NAME,EXP, RANK() OVER (ORDER BY EXP DESC) AS `Rank` 
FROM emp_record_table;

-- Q11 Create a view for employees with salary above 6000
CREATE VIEW high_salary_employees AS 
SELECT * FROM emp_record_table WHERE SALARY > 6000;

-- Q12 Find employees with more than 10 years of experience using nested query
SELECT * FROM emp_record_table WHERE EXP > 10;

-- Q13 Create a stored procedure for employees with experience over 3 years
DELIMITER //
CREATE PROCEDURE GetExperiencedEmployees()
BEGIN
    SELECT * FROM emp_record_table WHERE EXP > 3;
END //
DELIMITER ;

-- Q14 Create stored function to assign job roles
DELIMITER //

CREATE FUNCTION AssignJobRole(exp INT) RETURNS VARCHAR(50)
DETERMINISTIC
BEGIN
    DECLARE role_name VARCHAR(50);

    IF exp <= 2 THEN 
        SET role_name = 'JUNIOR DATA SCIENTIST';
    ELSEIF exp > 2 AND exp <= 5 THEN 
        SET role_name = 'ASSOCIATE DATA SCIENTIST';
    ELSEIF exp > 5 AND exp <= 10 THEN 
        SET role_name = 'SENIOR DATA SCIENTIST';
    ELSEIF exp > 10 AND exp <= 12 THEN 
        SET role_name = 'LEAD DATA SCIENTIST';
    ELSEIF exp > 12 AND exp <= 16 THEN 
        SET role_name = 'MANAGER';
    ELSE 
        SET role_name = 'UNKNOWN ROLE';
    END IF;

    RETURN role_name;
END //

DELIMITER ;

-- Q15 Create an index for quick lookup of employees named 'Eric'

CREATE INDEX idx_first_name ON employee.emp_record_table(FIRST_NAME(50));
SHOW INDEX FROM employee.emp_record_table;



-- Q16 Calculate bonus for all employees
SELECT EMP_ID, FIRST_NAME, LAST_NAME, SALARY, EMP_RATING, 
       (SALARY * 0.05 * EMP_RATING) AS Bonus 
FROM emp_record_table;

-- Q17 Calculate average salary distribution by continent
SELECT CONTINENT, AVG(SALARY) AS Average_Salary 
FROM emp_record_table 
GROUP BY CONTINENT;