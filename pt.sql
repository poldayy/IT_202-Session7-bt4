/*
1. Boolean Logic: NOT IN (1, 2, NULL) thực chất là id != 1 AND id != 2 AND id != NULL, mà id != NULL luôn cho kết quả UNKNOWN nên cả biểu thức thành UNKNOWN → WHERE loại hết → trả về rỗng.
2. Giải pháp: thêm điều kiện WHERE course_id IS NOT NULL vào subquery để loại NULL ngay từ trong trứng nước.

*/

CREATE DATABASE course_sale;
USE course_sale;

CREATE TABLE Courses (
    id INT PRIMARY KEY,
    title VARCHAR(100)
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT
);

-- Courses
INSERT INTO Courses VALUES
(1, 'SQL'),
(2, 'Java'),
(3, 'Python'),
(4, 'Web');

-- Enrollments (có NULL phá game)
INSERT INTO Enrollments (course_id) VALUES
(1),
(2),
(NULL);

SELECT *
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollments e
    WHERE e.course_id = c.id
);