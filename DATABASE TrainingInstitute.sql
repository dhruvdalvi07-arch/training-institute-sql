 -- 1. Create Database
CREATE DATABASE TrainingInstitute;
USE TrainingInstitute;

-- 2. Create Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    age INT,
    gender VARCHAR(10),
    course VARCHAR(30),
    city VARCHAR(30),
    fees INT,
    marks INT,
    attendance INT
);

INSERT INTO Students (student_id, student_name, age, gender, course, city, fees, marks, attendance) VALUES
(1, 'Aarav Sharma', 21, 'Male', 'SQL', 'Mumbai', 25000, 85, 92),
(2, 'Diya Patel', 20, 'Female', 'Python', 'Pune', 30000, 72, 88),
(3, 'Rohan Joshi', 23, 'Male', 'Power BI', 'Mumbai', 22000, 60, 70),
(4, 'Ananya Iyer', 22, 'Female', 'Tableau', 'Delhi', 25000, 95, 96),
(5, 'Kabir Verma', 19, 'Male', 'Data Analytics', 'Pune', 35000, 45, 65),
(6, 'Tanvi Kulkarni', 24, 'Female', 'SQL', 'Mumbai', 20000, 78, 84),
(7, 'Aditya Deshmukh', 22, 'Male', 'Python', 'Bangalore', 28000, 58, 74),
(8, 'Sneha Nair', 21, 'Female', 'Power BI', 'Pune', 24000, 88, 90),
(9, 'Kunal Shah', 25, 'Male', 'Tableau', 'Mumbai', 26000, 66, 80),
(10, 'Pooja Mehta', 20, 'Female', 'Data Analytics', 'Chennai', 32000, 91, 85),
(11, 'Rahul Shinde', 23, 'Male', 'SQL', 'Pune', 25000, 48, 60),
(12, 'Ishita Sen', 22, 'Female', 'Python', 'Mumbai', 27000, 82, 79),
(13, 'Vicky Salvi', 26, 'Male', 'Power BI', 'Delhi', 21000, 74, 72),
(14, 'Neha Gupta', 20, 'Female', 'SQL', 'Bangalore', 23000, 64, 86),
(15, 'Sameer Khan', 24, 'Male', 'Data Analytics', 'Mumbai', 34000, 52, 68);

SELECT * FROM Students;

SELECT student_name, course, marks FROM Students;

SELECT student_name, city, fees FROM Students;

SELECT student_name AS Name FROM Students;

SELECT fees AS Course_Fees FROM Students;

SELECT marks AS Final_Marks FROM Students;

SELECT * FROM Students WHERE marks > 70;

SELECT * FROM Students WHERE marks < 50;

SELECT * FROM Students WHERE age >= 21;

SELECT * FROM Students WHERE fees = 25000;

SELECT * FROM Students WHERE attendance < 75;

SELECT * FROM Students WHERE marks <> 60;

SELECT * FROM Students WHERE city = 'Mumbai' AND marks > 70;

SELECT * FROM Students WHERE course = 'SQL' OR course = 'Python';

SELECT * FROM Students WHERE marks > 60 AND attendance > 75;

SELECT * FROM Students WHERE city = 'Mumbai' OR city = 'Pune';

SELECT * FROM Students WHERE course = 'Power BI' AND marks > 65;

SELECT * FROM Students WHERE NOT city = 'Mumbai';

SELECT * FROM Students WHERE marks BETWEEN 50 AND 80;

SELECT * FROM Students WHERE age BETWEEN 20 AND 25;

SELECT * FROM Students WHERE fees BETWEEN 20000 AND 30000;

SELECT * FROM Students WHERE attendance BETWEEN 70 AND 90;

SELECT student_name, marks + 5 AS Updated_Marks FROM Students;

SELECT student_name, fees - 2000 AS Discounted_Fees FROM Students;

SELECT student_name, fees + (fees * 0.10) AS Total_Fees_With_Service_Charge FROM Students;

SELECT student_name, marks + attendance AS Total_Performance FROM Students;

SELECT student_name, fees / 2 AS Half_Fees FROM Students;

SELECT * FROM Students WHERE marks % 2 = 0;

SELECT * FROM Students ORDER BY marks ASC;

SELECT * FROM Students ORDER BY marks DESC;

SELECT * FROM Students ORDER BY fees ASC;

SELECT * FROM Students ORDER BY age DESC;

SELECT * FROM Students ORDER BY attendance DESC;

SELECT * FROM Students ORDER BY marks DESC LIMIT 5;

SELECT * FROM Students ORDER BY marks ASC LIMIT 3;

SELECT * FROM Students ORDER BY attendance DESC LIMIT 5;

SELECT * FROM Students LIMIT 10;

SELECT DISTINCT city FROM Students;

SELECT DISTINCT course FROM Students;

SELECT DISTINCT age FROM Students;

SELECT DISTINCT city, course FROM Students;

SELECT * FROM Students WHERE city = 'Mumbai' ORDER BY marks DESC LIMIT 3;

SELECT * FROM Students WHERE (city = 'Mumbai' OR city = 'Pune') AND marks > 70;

SELECT * FROM Students WHERE (marks BETWEEN 60 AND 90) AND attendance > 75;

SELECT * FROM Students ORDER BY fees DESC LIMIT 5;

SELECT * FROM Students WHERE course = 'SQL' AND marks > 60 AND attendance > 70;

SELECT * FROM Students WHERE city = 'Mumbai' AND (fees BETWEEN 20000 AND 30000);

SELECT DISTINCT city FROM Students WHERE marks > 70;

SELECT * FROM Students WHERE attendance BETWEEN 75 AND 100 ORDER BY attendance DESC LIMIT 5;

SELECT * FROM Students WHERE city <> 'Mumbai' AND marks > 60 ORDER BY marks DESC;

UPDATE Students SET fees = fees + 2000 WHERE course = 'SQL';

UPDATE Students SET marks = marks + 5 WHERE student_id = 1;

UPDATE Students SET city = 'Navi Mumbai' WHERE student_id = 3;

UPDATE Students SET course = 'Power BI' WHERE student_id = 7 AND course = 'Python';

DELETE FROM Students WHERE student_id = 15;

DELETE FROM Students WHERE attendance < 65;

CREATE TABLE Temp_Students (
    student_id INT,
    student_name VARCHAR(50)
);

INSERT INTO Temp_Students VALUES (101, 'Test User 1'), (102, 'Test User 2');

TRUNCATE TABLE Temp_Students;

SELECT 
    student_name, 
    course, 
    city, 
    marks, 
    attendance
FROM 
    Students
WHERE 
    (marks BETWEEN 70 AND 100)
    AND attendance > 75
    AND (city = 'Mumbai' OR city = 'Pune')
ORDER BY 
    marks DESC
LIMIT 5;