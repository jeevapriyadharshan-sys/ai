CREATE TABLE student (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    maths INT,
    science INT,
    avg DECIMAL(5,2),
    grade CHAR(1)
);
INSERT INTO student (id, name, maths, science, avg, grade) VALUES
(1, 'Alice', 85, 90, 87.50, 'A'),
(2, 'Bob', 70, 75, 72.50, 'B'),
(3, 'Charlie', 60, 65, 62.50, 'C'),
(4, 'Diana', 95, 92, 93.50, 'A'),
(5, 'Ethan', 50, 55, 52.50, 'D');

SELECT * FROM student;
SELECT *
FROM student
WHERE avg = (
    SELECT MAX(avg)
    FROM student
    WHERE avg < (SELECT MAX(avg) FROM student)
);
