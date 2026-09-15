CREATE DATABASE IF NOT EXISTS sql50_practice;
USE sql50_practice;

CREATE TABLE Tweets (
    tweet_id INT PRIMARY KEY,
    content VARCHAR(255)
);

INSERT INTO Tweets (tweet_id, content) VALUES
(1, 'Let us Code'),
(2, 'More than fifteen characters');

SELECT tweet_id
FROM Tweets
WHERE LENGTH(content) > 15;