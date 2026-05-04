-- All students
SELECT * FROM students;

-- Average marks per student
SELECT s.name, AVG(m.marks) AS avg_marks
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.name;

-- Top student
SELECT s.name, SUM(m.marks) AS total_marks
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.name
ORDER BY total_marks DESC
LIMIT 1;

-- Subject-wise highest marks
SELECT subject, MAX(marks) AS highest_marks
FROM marks
GROUP BY subject;
