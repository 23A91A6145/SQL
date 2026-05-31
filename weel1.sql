        week-1

--Creation, altering and droping of tables and inserting rows into a table (use constraints while 
--creating tables) examples using SELECT command.

-- DDL COMMANDS

--    1. CREATE

CREATE TABLE week1(
    id INT,
    name VARCHAR(50),
    age INT,
    address VARCHAR(50)
);

--    2. ALTER

--  adding columns

ALTER TABLE week1 ADD city VARCHAR(50);

-- modify columns

ALTER TABLE week1 MODIFY address INT;

-- Rename columns

ALTER TABLE week1 RENAME COLUMN address TO experience;

-- DROP column

ALTER TABLE week1 DROP COLUMN name;

--3. RENAME

RENAME week1 to week;

--4. Truncate

TRUNCATE TABLE week;

--5. DROP

DROP TABLE week;

DESCRIBE week1;

--    DML COMMANDS

--1. INSERT

INSERT INTO week1 VALUES(2,'cherry',3,'rtmd');
INSERT INTO week1 VALUES(3,'ram',4,'gefv');

--2. UPDATE

UPDATE week1 SET address='velore' WHERE id=2;

--3. DELETE

DELETE FROM week1 WHERE id=3;

    --SELECT

SELECT *FROM week1 WHERE id=2;

        -- CONSTRAINTS
    
--1. NOT NULL 2. UNIQUE 3. PRIMARY KEY 4.CHECK 5.DEFAULT

CREATE TABLE week1_c (
    roll INT PRIMARY KEY ,
    name VARCHAR(59),
    marks INT UNIQUE NOT NULL,
    gender VARCHAR(60) DEFAULT 'f',
    CHECK (marks>30)
);
INSERT INTO week1_c VALUES(2,'Cherry',54,'male');
INSERT INTO week1_c VALUES(4,'ram',43,'fe');

SELECT *FROM week1_c;

DROP TABLE week1_c;

-- FOREIGN KEY

CREATE TABLE forei (
    roll INT,
    exp INT,
    fee INT,
    FOREIGN KEY(roll) REFERENCES week1_c(roll)
);
INSERT INTO forei VALUES(2,5,40000);
DROP TABLE forei;
SELECT *FROM forei;


--   111.

-- 1. Table Creation with Constraints:
CREATE TABLE employees (
    employee_id NUMBER PRIMARY KEY,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    hire_date DATE DEFAULT SYSDATE,
    salary NUMBER CHECK (salary > 0),
    department_id NUMBER,
    CONSTRAINT unique_employee_name UNIQUE (first_name, last_name)
);

INSERT INTO employees (employee_id, first_name, last_name, salary, department_id)
VALUES (1, 'John', 'Doe', 60000, 10);

INSERT INTO employees (employee_id, first_name, last_name, salary, department_id)
VALUES (3, 'Alice', 'Johnson', 55000, 10);

INSERT INTO employees (employee_id, first_name, last_name, salary, department_id)
VALUES (4, 'Bob', 'Williams', 80000, 20);

ALTER TABLE employees ADD email VARCHAR2(100);

-- Modifying a column's data type:
ALTER TABLE employees MODIFY salary NUMBER(10, 2);

-- Adding a foreign key constraint:
CREATE TABLE departments (
    department_id NUMBER PRIMARY KEY,
    department_name VARCHAR2(100)
);

INSERT into departments values (10, 'Sales');
INSERT into departments values (20, 'Marketing');

ALTER TABLE employees ADD CONSTRAINT fk_department FOREIGN KEY (department_id) REFERENCES departments(department_id);

-- 4. SELECT Commands:

-- Selecting all columns and rows:
SELECT * FROM employees;

-- Selecting specific columns:
SELECT first_name, last_name, salary FROM employees;

-- Selecting with a WHERE clause:
SELECT * FROM employees WHERE department_id = 10;

-- Selecting with ORDER BY:
SELECT * FROM employees ORDER BY salary DESC;

-- Selecting with aggregate functions:
SELECT AVG(salary) FROM employees;

-- Selecting with GROUP BY:
SELECT department_id, AVG(salary) FROM employees GROUP BY department_id;

-- Selecting with JOIN:
SELECT employees.first_name, departments.department_name
FROM employees
JOIN departments ON employees.department_id = departments.department_id;

-- Drop the department table, then employee table.
ALTER TABLE employees DROP CONSTRAINT fk_department;
DROP TABLE departments;
DROP TABLE employees;


    -- 222
    
-- Create a sample 'students' table with sample data.
CREATE TABLE students (
    student_id NUMBER PRIMARY KEY,
    student_name VARCHAR2(100) NOT NULL,
    marks NUMBER,
    department VARCHAR2(50)
); 
DROP TABLE students;

INSERT INTO students (student_id, student_name, marks, department) VALUES (1, 'Alice', 85, 'Math');
INSERT INTO students (student_id, student_name, marks, department) VALUES (2, 'Bob', 92, 'Science');
INSERT INTO students (student_id, student_name, marks, department) VALUES (3, 'Charlie', 78, 'Math');
INSERT INTO students (student_id, student_name, marks, department) VALUES (4, 'David', 95, 'Science');


-- 1. Subquery with ANY (Find students with marks greater than ANY student in the 'Math' department)
SELECT student_id, student_name
FROM students
WHERE marks > ANY (SELECT marks FROM students WHERE department = 'Math');

-- 2. Subquery with ALL (Find students whose marks are greater than ALL students in the 'Math' department)
SELECT student_id, student_name
FROM students
WHERE marks > ALL (SELECT marks FROM students WHERE department = 'Math');

-- Create a sample 'courses' table for IN, EXISTS, NOT EXISTS examples.
CREATE TABLE courses (
    course_id NUMBER PRIMARY KEY,
    course_name VARCHAR2(100),
    student_id NUMBER,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO courses (course_id, course_name, student_id) VALUES (101, 'Calculus', 1);
INSERT INTO courses (course_id, course_name, student_id) VALUES (102, 'Physics', 2);


-- 3. Subquery with IN (Find students enrolled in courses 101 or 104)
SELECT student_id, student_name
FROM students
WHERE student_id IN (SELECT student_id FROM courses WHERE course_id IN (101, 104));

-- 4. Subquery with EXISTS (Find students who have enrolled in at least one course)
SELECT student_id, student_name
FROM students s
WHERE EXISTS (SELECT 1 FROM courses c WHERE c.student_id = s.student_id);

-- 5. Subquery with NOT EXISTS (Find students who have not enrolled in any course)
SELECT student_id, student_name
FROM students s
WHERE NOT EXISTS (SELECT 1 FROM courses c WHERE c.student_id = s.student_id);

-- 6. UNION (Combine students from the 'Math' department and students with marks > 90)
SELECT student_id, student_name FROM students WHERE department = 'Math'
UNION
SELECT student_id, student_name FROM students WHERE marks > 90;

-- 7. INTERSECT (Find students who are in the 'Math' department and have marks > 80 - Oracle specific)
SELECT student_id, student_name FROM students WHERE department = 'Math'
INTERSECT
SELECT student_id, student_name FROM students WHERE marks > 80;

-- 8. Constraints (Example: Finding the 4th rank student)
-- Create a ranked view.
CREATE VIEW ranked_students AS
SELECT student_id, student_name, marks, DENSE_RANK() OVER (ORDER BY marks DESC) as rank
FROM students;

-- Get the 4th ranked student.
SELECT student_id, student_name
FROM ranked_students
WHERE rank = 4;

-- Constraints example during table creation, already shown in the table creation portion.



    --333

-- Create a sample 'sales' table.
CREATE TABLE sales (
    sale_id NUMBER PRIMARY KEY,
    product_name VARCHAR2(100),
    quantity NUMBER,
    price NUMBER,
    sale_date DATE,
    region VARCHAR2(50)
);

-- Insert sample data into the 'sales' table.
INSERT INTO sales (sale_id, product_name, quantity, price, sale_date, region) VALUES (1, 'Laptop', 2, 1200, TO_DATE('2023-10-26', 'YYYY-MM-DD'), 'North');
INSERT INTO sales (sale_id, product_name, quantity, price, sale_date, region) VALUES (2, 'Mouse', 10, 25, TO_DATE('2023-10-26', 'YYYY-MM-DD'), 'South');
INSERT INTO sales (sale_id, product_name, quantity, price, sale_date, region) VALUES (7, 'Laptop', 1, 1250, TO_DATE('2023-10-29', 'YYYY-MM-DD'), 'East');
INSERT INTO sales (sale_id, product_name, quantity, price, sale_date, region) VALUES (8, 'Mouse', 8, 30, TO_DATE('2023-10-29', 'YYYY-MM-DD'), 'South');
INSERT INTO sales (sale_id, product_name, quantity, price, sale_date, region) VALUES (9, 'Monitor', 2, 320, TO_DATE('2023-10-30', 'YYYY-MM-DD'), 'West');

-- 1. COUNT: Count the total number of sales.
SELECT COUNT(*) FROM sales;

-- 2. SUM: Calculate the total revenue.
SELECT SUM(quantity * price) AS total_revenue FROM sales;

-- 3. AVG: Calculate the average price of each product.
SELECT product_name, AVG(price) AS average_price FROM sales GROUP BY product_name;

-- 4. MAX: Find the highest sale price.
SELECT MAX(price) AS max_price FROM sales;

-- 5. MIN: Find the lowest sale price.
SELECT MIN(price) AS min_price FROM sales;

-- 6. GROUP BY: Group sales by region and calculate the total quantity sold in each region.
SELECT region, SUM(quantity) AS total_quantity FROM sales GROUP BY region;

-- 7. HAVING: Group sales by product and find products with total sales greater than 5.
SELECT product_name, SUM(quantity) AS total_sales
FROM sales
GROUP BY product_name
HAVING SUM(quantity) > 5;

-- 8. Creation of a View: Create a view for sales in the 'North' region.
CREATE VIEW north_sales AS
SELECT * FROM sales WHERE region = 'North';

-- Select from the view.
SELECT * FROM north_sales;

-- 9. Dropping a View: Drop the 'north_sales' view.
DROP VIEW north_sales;


     -- '444'
    
-- Create a sample 'employees' table.
CREATE TABLE employees (
    employee_id NUMBER PRIMARY KEY,
    first_name VARCHAR2(50),
    last_name VARCHAR2(50),
    hire_date DATE,
    salary NUMBER
);

-- Insert sample data.
INSERT INTO employees (employee_id, first_name, last_name, hire_date, salary) VALUES (1, 'john', 'doe', TO_DATE('2023-01-15', 'YYYY-MM-DD'), 60000);
INSERT INTO employees (employee_id, first_name, last_name, hire_date, salary) VALUES (2, 'jane', 'smith', TO_DATE('2023-03-20', 'YYYY-MM-DD'), 75000);
INSERT INTO employees (employee_id, first_name, last_name, hire_date, salary) VALUES (3, 'alice', 'johnson', TO_DATE('2023-05-10', 'YYYY-MM-DD'), 55000);
INSERT INTO employees (employee_id, first_name, last_name, hire_date, salary) VALUES (4, 'bob', 'williams', TO_DATE('2023-07-05', 'YYYY-MM-DD'), 80000);

-- 1. Conversion Functions:

-- to_char: Convert date to string.
SELECT employee_id, TO_CHAR(hire_date, 'YYYY-MM-DD') AS hire_date_str FROM employees;

-- to_number: Convert string to number.
SELECT employee_id, TO_NUMBER('123.45') + salary AS new_salary FROM employees;

-- to_date: Convert string to date.
SELECT employee_id, TO_DATE('2023-11-20', 'YYYY-MM-DD') FROM employees;

-- 2. String Functions:

-- Concatenation: Combine first and last names.
SELECT employee_id, first_name || ' ' || last_name AS full_name FROM employees;

-- lpad: Left pad the first name.
SELECT employee_id, LPAD(first_name, 10, '*') FROM employees;

-- rpad: Right pad the last name.
SELECT employee_id, RPAD(last_name, 10, '-') FROM employees;

-- ltrim: Left trim spaces.
SELECT employee_id, LTRIM('   ' || first_name) FROM employees;

-- rtrim: Right trim spaces.
SELECT employee_id, RTRIM(last_name || '   ') FROM employees;

-- lower: Convert first name to lowercase.
SELECT employee_id, LOWER(first_name) FROM employees;

-- upper: Convert last name to uppercase.
SELECT employee_id, UPPER(last_name) FROM employees;

-- initcap: Convert first name to initial capital.
SELECT employee_id, INITCAP(first_name) FROM employees;

-- length: Get the length of the last name.
SELECT employee_id, LENGTH(last_name) FROM employees;

-- substr: Get the first three characters of the first name.
SELECT employee_id, SUBSTR(first_name, 1, 3) FROM employees;

-- instr: Find the position of 'o' in the last name.
SELECT employee_id, INSTR(last_name, 'o') FROM employees;

-- 3. Date Functions:

-- Sysdate: Current date and time.
SELECT SYSDATE FROM DUAL;

-- next_day: Next Monday from hire date.
SELECT employee_id, NEXT_DAY(hire_date, 'MONDAY') FROM employees;

-- add_months: Add 6 months to hire date.
SELECT employee_id, ADD_MONTHS(hire_date, 6) FROM employees;

-- last_day: Last day of the hire month.
SELECT employee_id, LAST_DAY(hire_date) FROM employees;

-- months_between: Months between hire date and today.
SELECT employee_id, MONTHS_BETWEEN(SYSDATE, hire_date) FROM employees;

-- least: Get the least hire date.
SELECT LEAST(hire_date, TO_DATE('2023-02-01','YYYY-MM-DD'), TO_DATE('2023-04-01','YYYY-MM-DD')) FROM employees;


     -- 555-A
     
     
SET SERVEROUTPUT ON;
-- Create a sample 'student_marks' table.
CREATE TABLE student_marks (
    student_id NUMBER PRIMARY KEY,
    student_name VARCHAR2(50),
    total_marks NUMBER(5),
    percentage NUMBER(5, 2)
);

-- Insert sample data.
INSERT INTO student_marks VALUES (101, 'Ravi', 560, 70.00);
INSERT INTO student_marks VALUES (102, 'Anil', 450, 56.25);
INSERT INTO student_marks VALUES (103, 'Balu', 620, 77.50);
INSERT INTO student_marks VALUES (104, 'Charan', 580, 72.50);
INSERT INTO student_marks VALUES (105, 'David', 390, 48.75);
INSERT INTO student_marks VALUES(106,'Eswar',200,25.00);

-- PL/SQL Program to select and print students with first class and handle exceptions.
DECLARE
    scount NUMBER;
    no_records_found EXCEPTION;
BEGIN
    SELECT COUNT(*) INTO scount FROM student_marks WHERE percentage >= 60;

    IF scount = 0 THEN
        RAISE no_records_found;
    END IF;

    DBMS_OUTPUT.PUT_LINE('First class students are:');

    FOR records IN (SELECT * FROM student_marks WHERE percentage >= 60) LOOP
        DBMS_OUTPUT.PUT_LINE(records.student_id);
    END LOOP;

EXCEPTION
    WHEN no_records_found THEN
        DBMS_OUTPUT.PUT_LINE('No students secured first class.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('An unexpected error occurred: ' || SQLERRM);
END;
/


     -- 555-B
     
-- Create a sample 'students' table.
CREATE TABLE students_1 (
    student_id NUMBER PRIMARY KEY,
    student_name VARCHAR2(100),
    marks NUMBER
);
DROP TABLE students_1;

-- PL/SQL block demonstrating COMMIT, ROLLBACK, and SAVEPOINT.
DECLARE
    v_student_id NUMBER := 1;
    v_student_name VARCHAR2(100) := 'Alice';
    v_marks NUMBER := 85;
BEGIN
    -- Insert the first student.
    INSERT INTO students_1 (student_id, student_name, marks)
    VALUES (v_student_id, v_student_name, v_marks);

    DBMS_OUTPUT.PUT_LINE('First student inserted.');

    SAVEPOINT sp1; -- Create savepoint sp1.

    v_student_id := 2;
    v_student_name := 'Bob';
    v_marks := 92;

    -- Insert the second student.
    INSERT INTO students_1 (student_id, student_name, marks)
    VALUES (v_student_id, v_student_name, v_marks);

    DBMS_OUTPUT.PUT_LINE('Second student inserted.');

    v_student_id := 3;
    v_student_name := 'Charlie';
    v_marks := 78;


    -- Insert the fourth student.
    INSERT INTO students_1 (student_id, student_name, marks)
    VALUES (v_student_id, v_student_name, v_marks);

    DBMS_OUTPUT.PUT_LINE('Fourth student inserted after rollback.');

    COMMIT; -- Commit the transaction.

    DBMS_OUTPUT.PUT_LINE('Transaction committed.');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('An error occurred: ' || SQLERRM);
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Transaction rolled back due to error.');
END;
/

-- Verify the data in the 'students' table.
SELECT * FROM students;



    -- 666
    
-- Create a sample 'employees' table.
CREATE TABLE employees (
    employee_id NUMBER PRIMARY KEY,
    employee_name VARCHAR2(100),
    department VARCHAR2(50),
    salary NUMBER,
    commission NUMBER
);

DROP TABLE employees;

-- Insert sample data.
INSERT INTO employees (employee_id, employee_name, department, salary, commission) VALUES (1, 'Alice', 'Sales', 60000, 5000);
INSERT INTO employees (employee_id, employee_name, department, salary, commission) VALUES (2, 'Bob', 'Marketing', 75000, NULL);
INSERT INTO employees (employee_id, employee_name, department, salary, commission) VALUES (3, 'Charlie', 'Sales', 80000, 10000);
-- PL/SQL Program:

DECLARE
    v_employee_name employees.employee_name%TYPE;
    v_department employees.department%TYPE;
    v_salary employees.salary%TYPE;
    v_commission employees.commission%TYPE;
    v_bonus NUMBER;
    v_total_compensation NUMBER;
BEGIN
    FOR emp_rec IN (SELECT employee_name, department, salary, commission FROM employees) LOOP
        v_employee_name := emp_rec.employee_name;
        v_department := emp_rec.department;
        v_salary := emp_rec.salary;
        v_commission := emp_rec.commission;

        -- Nested IF: Calculate bonus based on department and salary.
        IF v_department = 'Sales' THEN
            IF v_salary > 70000 THEN
                v_bonus := 5000;
            ELSE
                v_bonus := 3000;
            END IF;
        ELSIF v_department = 'Marketing' THEN
            v_bonus := 2000;
        ELSE
            v_bonus := 1000;
        END IF;

        -- CASE Statement: Calculate total compensation.
        CASE
            WHEN v_commission IS NOT NULL THEN
                v_total_compensation := v_salary + v_commission + v_bonus;
            ELSE
                v_total_compensation := v_salary + v_bonus;
        END CASE;

        -- CASE Expression: Display department description.
        DBMS_OUTPUT.PUT_LINE(v_employee_name || ' (' || v_department || '):');
        DBMS_OUTPUT.PUT_LINE('  Salary: ' || v_salary);
        DBMS_OUTPUT.PUT_LINE('  Bonus: ' || v_bonus);
        DBMS_OUTPUT.PUT_LINE('  Total Compensation: ' || v_total_compensation);
        DBMS_OUTPUT.PUT_LINE('  Department Description: ' ||
            CASE v_department
                WHEN 'Sales' THEN 'Handles sales activities.'
                WHEN 'Marketing' THEN 'Manages marketing campaigns.'
                WHEN 'HR' THEN 'Manages human resources.'
                WHEN 'Finance' THEN 'Manages financial operations.'
                ELSE 'Other department.'
            END
        );

         -- NULLIF and COALESCE functions:
         DBMS_OUTPUT.PUT_LINE('  Commission (if available, else 0): ' || COALESCE(v_commission,0));
         DBMS_OUTPUT.PUT_LINE('  Salary and commission are same? : ' || NULLIF(v_salary,v_commission));
         DBMS_OUTPUT.PUT_LINE('------------------------------------');

    END LOOP;
END;
/


    --'777'
    
    
-- Create a sample 'numbers' table.
CREATE TABLE numbers (
    num NUMBER PRIMARY KEY
);

-- Insert sample data.
INSERT INTO numbers VALUES (1);
INSERT INTO numbers VALUES (2);
INSERT INTO numbers VALUES (3);
INSERT INTO numbers VALUES (4);
INSERT INTO numbers VALUES (5);

-- PL/SQL Program:

DECLARE
    v_counter NUMBER := 1;
    v_max_num NUMBER := 5;
    v_sum NUMBER := 0;
    v_num_from_table NUMBER;
    num_not_found EXCEPTION;

BEGIN
    -- WHILE LOOP: Calculate sum of numbers from 1 to 5.
    WHILE v_counter <= v_max_num LOOP
        v_sum := v_sum + v_counter;
        v_counter := v_counter + 1;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Sum from 1 to 5: ' || v_sum);

    -- Numeric FOR LOOP: Print numbers from 1 to 5 in reverse order.
    DBMS_OUTPUT.PUT_LINE('Numbers from 5 to 1:');
    FOR i IN REVERSE 1..5 LOOP
        DBMS_OUTPUT.PUT_LINE(i);
    END LOOP;

    -- Nested Loops: Print multiplication table (3x3).
    DBMS_OUTPUT.PUT_LINE('Multiplication Table (3x3):');
    FOR i IN 1..3 LOOP
        FOR j IN 1..3 LOOP
            DBMS_OUTPUT.PUT_LINE(i || ' * ' || j || ' = ' || (i * j));
        END LOOP;
    END LOOP;

    -- Error Handling and Built-in Exception:
    SELECT num INTO v_num_from_table FROM numbers WHERE num = 6; -- Will raise NO_DATA_FOUND.
    DBMS_OUTPUT.PUT_LINE('Number from table: ' || v_num_from_table); -- Will not be executed.

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Number not found in the table.');

    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('An unexpected error occurred: ' || SQLERRM);

END;
/


-- not required
-- PL/SQL block demonstrating user-defined exception and RAISE_APPLICATION_ERROR.

DECLARE
    v_marks NUMBER := 50;
    fail_exception EXCEPTION;

BEGIN
    IF v_marks < 40 THEN
        RAISE fail_exception;
    ELSIF v_marks < 60 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Second class marks.');
    ELSE
         DBMS_OUTPUT.PUT_LINE('First class marks.');
    END IF;

EXCEPTION
    WHEN fail_exception THEN
        DBMS_OUTPUT.PUT_LINE('Student failed.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('An error occurred: ' || SQLERRM);
END;

/



    '888'


-- Create a sample 'employees' table.
CREATE TABLE employees (
    employee_id NUMBER PRIMARY KEY,
    employee_name VARCHAR2(100),
    salary NUMBER
);
DROP TABLE employees;

-- Insert sample data.
INSERT INTO employees (employee_id, employee_name, salary) VALUES (1, 'Alice', 60000);
INSERT INTO employees (employee_id, employee_name, salary) VALUES (2, 'Bob', 75000);
INSERT INTO employees (employee_id, employee_name, salary) VALUES (3, 'Charlie', 80000);

-- Procedure with IN parameters:
CREATE OR REPLACE PROCEDURE increase_salary (p_employee_id IN NUMBER, p_increase_amount IN NUMBER) AS
BEGIN
    UPDATE employees
    SET salary = salary + p_increase_amount
    WHERE employee_id = p_employee_id;

    DBMS_OUTPUT.PUT_LINE('Salary increased for employee ID: ' || p_employee_id);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee ID not found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('An error occurred: ' || SQLERRM);
END;
/

-- Procedure with IN and OUT parameters:
CREATE OR REPLACE PROCEDURE get_employee_salary (p_employee_id IN NUMBER, p_salary OUT NUMBER) AS
BEGIN
    SELECT salary INTO p_salary
    FROM employees
    WHERE employee_id = p_employee_id;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        p_salary := -1; -- Indicate employee not found.
    WHEN OTHERS THEN
        p_salary := -2; -- Indicate error.
END;
/

-- PL/SQL block to call the procedures:
DECLARE
    v_employee_salary NUMBER;
BEGIN
    -- Call the increase_salary procedure.
    increase_salary(1, 5000);

    -- Call the get_employee_salary procedure.
    get_employee_salary(2, v_employee_salary);

    IF v_employee_salary = -1 THEN
        DBMS_OUTPUT.PUT_LINE('Employee not found.');
    ELSIF v_employee_salary = -2 THEN
        DBMS_OUTPUT.PUT_LINE('An error occurred.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Employee 2 salary: ' || v_employee_salary);
    END IF;

    -- Call with an employee ID that does not exist.
    increase_salary(4, 1000);

    -- Call with an employee ID that does exist.
    get_employee_salary(3, v_employee_salary);

    IF v_employee_salary = -1 THEN
        DBMS_OUTPUT.PUT_LINE('Employee not found.');
    ELSIF v_employee_salary = -2 THEN
        DBMS_OUTPUT.PUT_LINE('An error occurred.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Employee 3 salary: ' || v_employee_salary);
    END IF;

END;
/

-- Verify the changes in the 'employees' table.
SELECT * FROM employees;


    -- '999'
    
-- Create a sample 'employees' table.
CREATE TABLE employees (
    employee_id NUMBER PRIMARY KEY,
    employee_name VARCHAR2(100),
    salary NUMBER,
    hire_date DATE
);
DROP TABLE employees;

-- Insert sample data.
INSERT INTO employees (employee_id, employee_name, salary, hire_date) VALUES (1, 'Alice', 60000, TO_DATE('2022-01-15', 'YYYY-MM-DD'));
INSERT INTO employees (employee_id, employee_name, salary, hire_date) VALUES (2, 'Bob', 75000, TO_DATE('2021-03-20', 'YYYY-MM-DD'));
INSERT INTO employees (employee_id, employee_name, salary, hire_date) VALUES (3, 'Charlie', 80000, TO_DATE('2023-05-10', 'YYYY-MM-DD'));

-- 1. Simple Stored Function: Calculate annual salary.
CREATE OR REPLACE FUNCTION calculate_annual_salary (p_employee_id NUMBER) RETURN NUMBER AS
    v_annual_salary NUMBER;
BEGIN
    SELECT salary * 12 INTO v_annual_salary
    FROM employees
    WHERE employee_id = p_employee_id;

    RETURN v_annual_salary;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN -1; -- Indicate employee not found.
    WHEN OTHERS THEN
        RETURN -2; -- Indicate error.
END;
/

-- 2. Invoke Function in SQL Statement: Select employee name and annual salary.
SELECT employee_name, calculate_annual_salary(employee_id) AS annual_salary
FROM employees;

-- 3. Complex Stored Function: Calculate years of service.
CREATE OR REPLACE FUNCTION calculate_years_of_service (p_employee_id NUMBER) RETURN NUMBER AS
    v_years_of_service NUMBER;
BEGIN
    SELECT FLOOR(MONTHS_BETWEEN(SYSDATE, hire_date) / 12) INTO v_years_of_service
    FROM employees
    WHERE employee_id = p_employee_id;

    RETURN v_years_of_service;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN -1; -- Indicate employee not found.
    WHEN OTHERS THEN
        RETURN -2; -- Indicate error.
END;
/

-- 4. Invoke Complex Function in SQL Statement: Select employee name and years of service.
SELECT employee_name, calculate_years_of_service(employee_id) AS years_of_service
FROM employees;

-- 5. Complex Function: Calculate Bonus based on years of service and salary.
CREATE OR REPLACE FUNCTION calculate_bonus (p_employee_id NUMBER) RETURN NUMBER AS
    v_years_of_service NUMBER;
    v_salary NUMBER;
    v_bonus NUMBER;
BEGIN
    SELECT FLOOR(MONTHS_BETWEEN(SYSDATE, hire_date) / 12), salary
    INTO v_years_of_service, v_salary
    FROM employees
    WHERE employee_id = p_employee_id;

    IF v_years_of_service >= 5 THEN
        v_bonus := v_salary * 0.10; -- 10% bonus for 5+ years.
    ELSIF v_years_of_service >= 3 THEN
        v_bonus := v_salary * 0.05; -- 5% bonus for 3-4 years.
    ELSE
        v_bonus := 0; -- No bonus for less than 3 years.
    END IF;

    RETURN v_bonus;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN -1; -- Indicate employee not found.
    WHEN OTHERS THEN
        RETURN -2; -- Indicate error.
END;
/

-- 6. Invoke Complex Function in SQL: Select employee name, salary, and bonus.
SELECT employee_name, salary, calculate_bonus(employee_id) AS bonus
FROM employees;

-- 7. Function with input and out parameters, and error handling.
CREATE OR REPLACE FUNCTION get_employee_details (p_employee_id IN NUMBER, p_employee_name OUT VARCHAR2, p_salary OUT NUMBER) RETURN NUMBER AS
    v_years_of_service NUMBER;
BEGIN
    SELECT employee_name, salary, FLOOR(MONTHS_BETWEEN(SYSDATE, hire_date) / 12)
    INTO p_employee_name, p_salary, v_years_of_service
    FROM employees
    WHERE employee_id = p_employee_id;

    RETURN v_years_of_service;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN -1;
    WHEN OTHERS THEN
        RETURN -2;
END;
/

-- 8. Calling the function with out parameters.
DECLARE
    v_emp_name VARCHAR2(100);
    v_emp_salary NUMBER;
    v_years NUMBER;
BEGIN
    v_years := get_employee_details(2, v_emp_name, v_emp_salary);
    IF v_years > 0 THEN
        DBMS_OUTPUT.PUT_LINE('Employee name: '||v_emp_name||' salary: '||v_emp_salary||' years of service: '||v_years);
    ELSE
        DBMS_OUTPUT.PUT_LINE('error code: '|| v_years);
    END IF;
END;
/


    --11 11 11

-- Create Employee Audit Table
CREATE TABLE employees_audit (
    audit_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id NUMBER,
    operation_type VARCHAR2(10),
    old_salary NUMBER,
    new_salary NUMBER,
    change_date TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- BEFORE UPDATE Trigger (Row-Level)
CREATE OR REPLACE TRIGGER before_employee_update
BEFORE UPDATE OF salary ON employees
FOR EACH ROW
BEGIN
    INSERT INTO employees_audit (employee_id, operation_type, old_salary, new_salary)
    VALUES (:OLD.employee_id, 'BEFORE', :OLD.salary, :NEW.salary);
END;
/

-- AFTER UPDATE Trigger (Row-Level)
CREATE OR REPLACE TRIGGER after_employee_update
AFTER UPDATE OF salary ON employees
FOR EACH ROW
BEGIN
    INSERT INTO employees_audit (employee_id, operation_type, old_salary, new_salary)
    VALUES (:NEW.employee_id, 'AFTER', :OLD.salary, :NEW.salary);
END;
/



