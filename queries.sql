-- 1
-- Показывает всех студентов, поступивших в 2023 году
SELECT * FROM students
WHERE enrollment_year = 2023;

-- 2
-- Показывает все записи о пропусках занятий
SELECT * FROM attendance
WHERE status = 'Absent';

-- 3
-- Показывает студентов с высокими итоговыми оценками (выше 90)
SELECT * FROM grades
WHERE final_grade > 90;

-- 4
-- Показывает всех студентов из группы CS-101
SELECT * FROM students
WHERE group_name = 'CS-101';

-- 5
-- Показывает посещаемость после указанной даты
SELECT * FROM attendance
WHERE lesson_date > '2025-01-01';

-- 6
-- Подсчитывает количество студентов в каждой группе
SELECT group_name, COUNT(*) AS students_count
FROM students
GROUP BY group_name;

-- 7
-- Вычисляет средний балл по каждому предмету
SELECT subject_id, AVG(final_grade) AS avg_grade
FROM grades
GROUP BY subject_id;

-- 8
-- Показывает студентов, у которых больше 5 пропусков
SELECT student_id, COUNT(*) AS absences
FROM attendance
WHERE status = 'Absent'
GROUP BY student_id
HAVING COUNT(*) > 5;

-- 9
-- Показывает максимальную оценку по каждому предмету
SELECT subject_id, MAX(final_grade)
FROM grades
GROUP BY subject_id;

-- 10
-- Показывает количество студентов по годам поступления
SELECT enrollment_year, COUNT(*)
FROM students
GROUP BY enrollment_year;

-- 11
-- Объединяет студентов и их оценки
SELECT s.full_name, g.final_grade
FROM students s
JOIN grades g
ON s.student_id = g.student_id;

-- 12
-- Показывает посещаемость каждого студента
SELECT s.full_name, a.status
FROM students s
JOIN attendance a
ON s.student_id = a.student_id;

-- 13
-- Показывает имя студента, предмет и итоговую оценку
SELECT s.full_name, sub.subject_name, g.final_grade
FROM students s
JOIN grades g
ON s.student_id = g.student_id
JOIN subjects sub
ON g.subject_id = sub.subject_id;

-- 14
-- Подсчитывает количество пропусков у каждого студента
SELECT s.full_name, COUNT(*) AS absences
FROM students s
JOIN attendance a
ON s.student_id = a.student_id
WHERE a.status = 'Absent'
GROUP BY s.full_name;

-- 15
-- Вычисляет средний балл по каждому предмету
SELECT sub.subject_name, AVG(g.final_grade)
FROM subjects sub
JOIN grades g
ON sub.subject_id = g.subject_id
GROUP BY sub.subject_name;

-- 16
-- Показывает даты посещений студентов по предметам
SELECT s.full_name, sub.subject_name, a.lesson_date
FROM students s
JOIN attendance a
ON s.student_id = a.student_id
JOIN subjects sub
ON a.subject_id = sub.subject_id;

-- 17
-- Вычисляет средний балл каждой группы
SELECT s.group_name, AVG(g.final_grade)
FROM students s
JOIN grades g
ON s.student_id = g.student_id
GROUP BY s.group_name;

-- 18
-- Подсчитывает количество посещений по каждому предмету
SELECT sub.subject_name, COUNT(*) AS attendance_count
FROM attendance a
JOIN subjects sub
ON a.subject_id = sub.subject_id
GROUP BY sub.subject_name;

-- 19
-- Показывает оценки студентов, отсортированные от самой высокой
SELECT s.full_name, g.exam_date, g.final_grade
FROM students s
JOIN grades g
ON s.student_id = g.student_id
ORDER BY g.final_grade DESC;

-- 20
-- Показывает статус посещения студентов по каждому предмету
SELECT s.full_name, sub.subject_name, a.status
FROM students s
JOIN attendance a
ON s.student_id = a.student_id
JOIN subjects sub
ON a.subject_id = sub.subject_id;

-- 21
-- Ранжирует студентов внутри каждого предмета по оценке
SELECT
    student_id,
    final_grade,
    RANK() OVER(
        PARTITION BY subject_id
        ORDER BY final_grade DESC
    ) AS rank
FROM grades;

-- 22
-- Показывает оценку студента и общий средний балл по всем студентам
SELECT
    student_id,
    final_grade,
    AVG(final_grade) OVER() AS overall_avg
FROM grades;

-- 23
-- Вычисляет накопительную сумму оценок по датам экзаменов
SELECT
    student_id,
    final_grade,
    SUM(final_grade) OVER(
        ORDER BY exam_date
    ) AS cumulative_sum
FROM grades;

-- 24
-- Присваивает порядковый номер каждой записи внутри предмета
SELECT
    student_id,
    final_grade,
    ROW_NUMBER() OVER(
        PARTITION BY subject_id
    ) AS row_num
FROM grades;

-- 25
-- Показывает предыдущую оценку относительно текущей записи
SELECT
    student_id,
    final_grade,
    LAG(final_grade) OVER(
        ORDER BY exam_date
    ) AS previous_grade
FROM grades;

-- 26
-- Находит студентов со средним баллом выше 85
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
-- Показывает студентов, у которых есть хотя бы один пропуск
SELECT *
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM attendance
    WHERE status = 'Absent'
);

-- 28
-- Показывает количество пропусков каждого студента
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
-- Находит студента с самой высокой итоговой оценкой
SELECT full_name
FROM students
WHERE student_id = (
    SELECT student_id
    FROM grades
    ORDER BY final_grade DESC
    LIMIT 1
);

-- 30
-- Сортирует студентов по среднему баллу от лучшего к худшему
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