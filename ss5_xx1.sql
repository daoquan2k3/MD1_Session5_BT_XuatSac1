CREATE TABLE ss5_xx1.students (
    student_id SERIAL PRIMARY KEY ,
    full_name VARCHAR(100),
    major VARCHAR(50)
);

CREATE TABLE ss5_xx1.courses (
    course_id SERIAL PRIMARY KEY ,
    course_name VARCHAR(100),
    credit INT
);

CREATE TABLE ss5_xx1.enrollments (
    student_id INT REFERENCES ss5_xx1.students(student_id),
    course_id INT REFERENCES  ss5_xx1.courses(course_id),
    score NUMERIC(5,2)
);


--1
SELECT
    s.full_name AS "Tên sinh viên",
    c.course_name AS "Môn học",
    e.score AS "Điểm"
FROM ss5_xx1.students s
JOIN ss5_xx1.enrollments e on s.student_id = e.student_id
JOIN ss5_xx1.courses c on c.course_id = e.course_id;

--2
SELECT
    s.full_name,
    AVG(e.score) AS "Điểm trung bình",
    MAX(e.score) AS "Điểm cao nhất",
    MIN(e.score) AS "Điểm thấp nhất"
FROM ss5_xx1.enrollments e
JOIN ss5_xx1.students s on e.student_id = s.student_id
GROUP BY s.full_name;

--3
SELECT
    s.major,
    AVG(e.score) AS "Điểm trung bình"
FROM ss5_xx1.enrollments e
JOIN ss5_xx1.students s on s.student_id = e.student_id
GROUP BY s.major
HAVING AVG(e.score) > 7.5;

--4
SELECT
    s.full_name AS "Tên sinh viên",
    c.course_name AS "Môn học",
    c.credit AS "Số tín chỉ",
    e.score AS "Điểm"
FROM ss5_xx1.enrollments e
JOIN ss5_xx1.courses c on c.course_id = e.course_id
JOIN ss5_xx1.students s on s.student_id = e.student_id;

--5
SELECT
    s.full_name,
    AVG(e.score) AS "Điểm trung bình"
FROM ss5_xx1.enrollments e
JOIN ss5_xx1.students s on s.student_id = e.student_id
GROUP BY s.full_name
HAVING AVG(e.score) >= ALL (SELECT AVG(e.score) FROM ss5_xx1.enrollments e);

--6
SELECT s.full_name FROM ss5_xx1.students s
JOIN ss5_xx1.enrollments e on s.student_id = e.student_id
WHERE e.score >=9
UNION
SELECT s.full_name FROM ss5_xx1.students s
JOIN ss5_xx1.enrollments e2 on s.student_id = e2.student_id;

--7
SELECT s.full_name FROM ss5_xx1.students s
JOIN ss5_xx1.enrollments e on s.student_id = e.student_id
WHERE e.score >=9
INTERSECT
SELECT s.full_name FROM ss5_xx1.students s
JOIN ss5_xx1.enrollments e2 on s.student_id = e2.student_id;