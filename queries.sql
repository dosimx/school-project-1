-- 1
SELECT * FROM students
WHERE enrollment_year = 2023;

-- 2
SELECT * FROM attendance
WHERE status = 'Absent';

-- 3
SELECT * FROM grades
WHERE final_grade > 90;

-- 4
SELECT * FROM students
WHERE group_name = 'CS-101';

-- 5
SELECT * FROM attendance
WHERE lesson_date > '2025-01-01';

-- 6
SELECT group_name, COUNT(*) AS students_count
FROM students
GROUP BY group_name;

-- 7
SELECT subject_id, AVG(final_grade) AS avg_grade
FROM grades
GROUP BY subject_id;

-- 8
SELECT student_id, COUNT(*) AS absences
FROM attendance
WHERE status = 'Absent'
GROUP BY student_id
HAVING COUNT(*) > 5;

-- 9
SELECT subject_id, MAX(final_grade)
FROM grades
GROUP BY subject_id;

-- 10
SELECT enrollment_year, COUNT(*)
FROM students
GROUP BY enrollment_year;

-- 11
SELECT s.full_name, g.final_grade
FROM students s
JOIN grades g
ON s.student_id = g.student_id;

-- 12
SELECT s.full_name, a.status
FROM students s
JOIN attendance a
ON s.student_id = a.student_id;

-- 13
SELECT s.full_name, sub.subject_name, g.final_grade
FROM students s
JOIN grades g
ON s.student_id = g.student_id
JOIN subjects sub
ON g.subject_id = sub.subject_id;

-- 14
SELECT s.full_name, COUNT(*) AS absences
FROM students s
JOIN attendance a
ON s.student_id = a.student_id
WHERE a.status = 'Absent'
GROUP BY s.full_name;

-- 15
SELECT sub.subject_name, AVG(g.final_grade)
FROM subjects sub
JOIN grades g
ON sub.subject_id = g.subject_id
GROUP BY sub.subject_name;

-- 16
SELECT s.full_name, sub.subject_name, a.lesson_date
FROM students s
JOIN attendance a
ON s.student_id = a.student_id
JOIN subjects sub
ON a.subject_id = sub.subject_id;

-- 17
SELECT s.group_name, AVG(g.final_grade)
FROM students s
JOIN grades g
ON s.student_id = g.student_id
GROUP BY s.group_name;

-- 18
SELECT sub.subject_name, COUNT(*) AS attendance_count
FROM attendance a
JOIN subjects sub
ON a.subject_id = sub.subject_id
GROUP BY sub.subject_name;

-- 19
SELECT s.full_name, g.exam_date, g.final_grade
FROM students s
JOIN grades g
ON s.student_id = g.student_id
ORDER BY g.final_grade DESC;

-- 20
SELECT s.full_name, sub.subject_name, a.status
FROM students s
JOIN attendance a
ON s.student_id = a.student_id
JOIN subjects sub
ON a.subject_id = sub.subject_id;

-- 21
SELECT
    student_id,
    final_grade,
    RANK() OVER(
        PARTITION BY subject_id
        ORDER BY final_grade DESC
    ) AS rank
FROM grades;

-- 22
SELECT
    student_id,
    final_grade,
    AVG(final_grade) OVER() AS overall_avg
FROM grades;

-- 23
SELECT
    student_id,
    final_grade,
    SUM(final_grade) OVER(
        ORDER BY exam_date
    ) AS cumulative_sum
FROM grades;

-- 24
SELECT
    student_id,
    final_grade,
    ROW_NUMBER() OVER(
        PARTITION BY subject_id
    ) AS row_num
FROM grades;

-- 25
SELECT
    student_id,
    final_grade,
    LAG(final_grade) OVER(
        ORDER BY exam_date
    ) AS previous_grade
FROM grades;

-- 26
WITH avg_grades AS (
    SELECT
        student_id,
        AVG(final_grade) AS avg_grade
    FROM grades
    GROUP BY student_id
)
SELECT *
FROM avg_grades
WHERE avg_grade > 85;

-- 27
SELECT *
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM attendance
    WHERE status = 'Absent'
);

-- 28
WITH absences AS (
    SELECT
        student_id,
        COUNT(*) AS absence_count
    FROM attendance
    WHERE status = 'Absent'
    GROUP BY student_id
)
SELECT *
FROM absences
ORDER BY absence_count DESC;

-- 29
SELECT full_name
FROM students
WHERE student_id = (
    SELECT student_id
    FROM grades
    ORDER BY final_grade DESC
    LIMIT 1
);

-- 30
WITH ranked_students AS (
    SELECT
        student_id,
        AVG(final_grade) AS avg_grade
    FROM grades
    GROUP BY student_id
)
SELECT *
FROM ranked_students
ORDER BY avg_grade DESC;