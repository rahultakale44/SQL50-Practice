
CREATE DATABASE IF NOT EXISTS sql50_practice;
USE sql50_practice;

DROP TABLE IF EXISTS Employee;

CREATE TABLE Employee (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(10),
    managerId INT
);

INSERT INTO Employee (id, name, department, managerId)
VALUES
    (101, 'John', 'A', NULL),
    (102, 'Dan', 'A', 101),
    (103, 'James', 'A', 101),
    (104, 'Amy', 'A', 101),
    (105, 'Anne', 'A', 101),
    (106, 'Ron', 'B', 101),
    (107, 'Michael', 'A', NULL),
    (108, 'Sarah', 'B', 107),
    (109, 'Bob', 'B', 107),
    (110, 'Tom', 'B', 107),
    (111, 'Lily', 'B', 107);

-- Solution
SELECT
    m.name
FROM Employee e
JOIN Employee m
    ON e.managerId = m.id
GROUP BY
    m.id,
    m.name
HAVING COUNT(e.id) >= 5;
