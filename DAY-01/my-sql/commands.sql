-- ddl statements (create)
-- creating a db and using it
CREATE DATABASE college;
USE college;

-- creating a table and entering data coluns with their types 
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    email VARCHAR(100)
);

-- dml statements (insert)
INSERT INTO students
(student_id, name, age, email)
VALUES
(1, 'Rahul', 20, 'rahul@gmail.com');

INSERT INTO students
(student_id, name, age, email)
VALUES
(2, 'Amit', 21, 'amit@gmail.com');

-- dql statement
-- displaying data
SELECT * FROM students;

-- ddl statements (alter)
-- (add)
ALTER TABLE students
ADD phone VARCHAR(15);
-- (modify)
ALTER TABLE students
MODIFY name VARCHAR(50);
-- (remove)
ALTER TABLE students
DROP column phone;

-- ddl statements (drop)
-- deleting a table
DROP TABLE students;
-- deleting a database
DROP DATABASE college;

-- ddl statements (truncate)
-- deleting all records of a table while keeping the structure
TRUNCATE TABLE students;


-- dml statements (update)
UPDATE students
SET age = 22
-- where clause is necessary, otherwise it would update age 22 for all records!!
WHERE student_id = 1;

-- dml statements (delete)
DELETE FROM students
WHERE student_id = 2;