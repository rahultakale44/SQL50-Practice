
CREATE DATABASE IF NOT EXISTS sql50_practice;
USE sql50_practice;

DROP TABLE IF EXISTS Confirmations;
DROP TABLE IF EXISTS Signups;

CREATE TABLE Signups (
    user_id INT PRIMARY KEY,
    time_stamp DATETIME
);

CREATE TABLE Confirmations (
    user_id INT,
    time_stamp DATETIME,
    action ENUM('confirmed', 'timeout')
);

INSERT INTO Signups (user_id, time_stamp)
VALUES
    (3, '2020-03-21 10:16:13'),
    (7, '2020-01-04 13:57:59'),
    (2, '2020-07-29 23:09:44'),
    (6, '2020-12-09 10:39:37');

INSERT INTO Confirmations (user_id, time_stamp, action)
VALUES
    (3, '2021-01-06 03:30:46', 'timeout'),
    (3, '2021-07-14 14:00:00', 'timeout'),
    (7, '2021-06-11 11:00:00', 'confirmed'),
    (7, '2021-06-12 11:00:00', 'timeout'),
    (6, '2021-06-13 11:00:00', 'confirmed');

-- Solution
SELECT
    s.user_id,
    ROUND(
        AVG(
            CASE
                WHEN c.action = 'confirmed' THEN 1.0
                ELSE 0.0
            END
        ),
        2
    ) AS confirmation_rate
FROM Signups s
LEFT JOIN Confirmations c
    ON s.user_id = c.user_id
GROUP BY s.user_id
ORDER BY s.user_id;
