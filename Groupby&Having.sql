CREATE DATABASE ss05_tsu;
USE ss05_tsu;
CREATE TABLE employees (
    emp_id VARCHAR(10) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    birth_year INT,
    department VARCHAR(50),
    salary DECIMAL(15, 2),
    phone VARCHAR(15) NULL,
    PRIMARY KEY AUTO_INCREMENT (emp_id)
);

-- Thêm dữ liệu 
INSERT INTO employees (emp_id, full_name, birth_year, department, salary, phone) VALUES
('NV001', 'Nguyễn Văn Anh', 1995, 'IT', 15000000.00, '0912345678'),
('NV002', 'Trần Thị Bình', 1998, 'HR', 12000000.00, NULL),
('NV003', 'Lê Hoàng Cường', 1993, 'IT', 25000000.00, '0934567890'),
('NV004', 'Phạm Minh Đức', 2000, 'Marketing', 9000000.00, '0945678901'),
('NV005', 'Vũ Hoàng Yến', 1997, 'Sales', 4500000.00, NULL),
('NV006', 'Đặng Tuấn Anh', 1996, 'IT', 18000000.00, '0956789012'),
('NV007', 'Hoàng Ngọc Diệp', 1999, 'HR', 11000000.00, '0967890123'),
('NV008', 'Nguyễn Anh Tuấn', 1994, 'Finance', 22000000.00, NULL),
('NV009', 'Bùi Tuyết Mai', 2001, 'HR', 8500000.00, '0978901234'),
('NV010', 'Đỗ Hùng Anh', 1992, 'IT', 4800000.00, '0989012345');

-- Thống kê số nhân viên và lương trung bình của từng phòng ban 
SELECT department, COUNT(emp_id) AS total_employees, AVG(salary) AS average_salary
FROM employees
GROUP BY department;

-- Chỉ hiển thị các phòng ban có trên 3 nhân viên 
SELECT department, COUNT(emp_id) AS total_employees
FROM employees
GROUP BY department
HAVING COUNT(emp_id) > 3;

--  Chỉ hiển thị các phòng ban có lương trung bình lớn hơn 12.000.000 
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 12000000;


select * from employees;