CREATE DATABASE ss05_tsu;
USE ss05_tsu;

CREATE TABLE students(
student_id VARCHAR(10) NOT NULL,
full_name VARCHAR(150) NOT NULL,
birth_date DATETIME DEFAULT current_timestamp,
gender VARCHAR(10),
score INT,
PRIMARY KEY AUTO_INCREMENT (student_id)  
);
INSERT INTO students (student_id, full_name, birth_date, gender, score) VALUES
('SV001', 'Nguyễn Văn Anh', '2005-03-15', 'Nam', 8),
('SV002', 'Trần Thị Bình', '2005-08-22', 'Nữ', 6),
('SV003', 'Lê Hoàng Cường', '2004-11-05', 'Nam', 9),
('SV004', 'Phạm Minh Đức', '2005-01-30', 'Nam', 6.7),
('SV005', 'Vũ Hoàng Yến', '2006-05-12', 'Nữ', 7.3);

-- họ tên viết hoa toàn bộ 
SELECT student_id, UPPER(full_name) AS full_name_uppercase
FROM students;

-- số tuổi của sinh viên chua chay
SELECT full_name, (YEAR(NOW()) - YEAR(birth_date)) AS age
FROM students;




SELECT student_id, full_name, ROUND(CAST(score AS DECIMAL(4,2)), 1) AS rounded_score
FROM students;



-- Hiển thị tổng số sinh viên, điểm cao nhất, và điểm thấp nhất 
SELECT 
    COUNT(student_id) AS total_students,
    MAX(score) AS highest_score,
    MIN(score) AS lowest_score
FROM students;



SELECT * FROM students;

drop table students;





