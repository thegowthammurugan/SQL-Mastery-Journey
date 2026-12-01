CREATE OR REPLACE TABLE students (
    student_id INT,
    full_name VARCHAR(30),
    course VARCHAR(30),
    marks INT,
    attendance_pct DECIMAL(5,2),
    city VARCHAR(15)
);

SELECT * FROM  students;

INSERT INTO students
    VALUES(201, "Aarav", "SQL", 88, 92, "Coimbatore"),
    (202, "Kavya", "Python", 74, 85, "Chennai"),
    (203, "Pranav","SQL", 95, NULL, "Madurai"),
    (204, "Nisha",  "Excel", 62, 78, "Coimbatore"),
    (205, "Hari", "Python", 81, 90, NULL),
    (026, "Divya", "SQL", 74, 88, "Salem");

-- Update the value
UPDATE students
SET student_id = 206
WHERE student_id = 026;

-- Question 1: Select Specific Columns (SELECT)
-- Problem: Retrieve only full_name and course for all students from the students table.
SELECT full_name, course 
FROM students;

-- Question 2: Unique Courses (DISTINCT)
-- Problem: List all distinct courses offered in the students table.
SELECT DISTINCT course
FROM students;

-- Question 3: Filter by Numeric Score (WHERE)
-- Problem: Find all students who scored 80 or higher in marks.
SELECT full_name, marks
FROM students
WHERE marks >= 80;

-- Question 4: Sort Alphabetically (ORDER BY ASC)
-- Problem: Display all students sorted by full_name in alphabetical order (A to Z).
SELECT full_name, course, marks
FROM students
ORDER BY full_name ASC;

-- Question 5: Filter and Sort (WHERE + ORDER BY DESC)
-- Problem: List all SQL students sorted by marks from highest to lowest.
SELECT full_name, course, marks
FROM students
WHERE course = 'SQL'
ORDER BY marks DESC;

-- Question 6: Two Conditions Together (AND)
-- Problem: Find Coimbatore students who scored more than 70 marks.
SELECT full_name, course, marks, city
FROM students
WHERE city = 'Coimbatore' AND marks >70;

-- Question 7: Multiple Cities (OR)
-- Problem: Retrieve students living in either Chennai or Madurai.
SELECT full_name, city
FROM students
WHERE city = 'Chennai' OR city = 'Madurai';

-- Question 8: Exclude a Value (NOT)
-- Problem: Find all students who are not enrolled in Excel.
SELECT full_name, course
FROM students
WHERE NOT course = 'Excel';

-- Question 9: Top Scorers (ORDER BY + LIMIT)
-- Problem: Get the top 2 highest-scoring students.
SELECT full_name, course, marks
FROM students
ORDER BY marks DESC
LIMIT 2;

-- Question 10: Missing Attendance & Alias (IS NULL + AS)
-- Problem: Find students whose attendance_pct is NULL, and show full_name as student_name.
SELECT full_name AS student_name, attendance_pct
FROM students
WHERE attendance_pct IS NULL;
