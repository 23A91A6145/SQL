-- select statement is used to print the table
CREATE TABLE students(
    id INT,
    name VARCHAR(50),
    age INT
);

INSERT INTO students VALUES(1, 'charan', 20);
INSERT INTO students VALUES(2, 'ram', 21);
-- while printing table in this way we must give space bw select and *
SELECT * FROM students;
