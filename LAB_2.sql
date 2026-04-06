-- 1. Tạo bảng LOCATIONS
CREATE TABLE LOCATIONS (
    location_id    NUMBER(4) PRIMARY KEY,
    street_address VARCHAR2(40),
    postal_code    VARCHAR2(12),
    city           VARCHAR2(30) NOT NULL,
    state_province VARCHAR2(25)
);

-- 2. Tạo bảng DEPARTMENTS
CREATE TABLE DEPARTMENTS (
    department_id   NUMBER(4) PRIMARY KEY,
    department_name VARCHAR2(30) NOT NULL,
    manager_id      NUMBER(6),
    location_id     NUMBER(4),
    CONSTRAINT dept_loc_fk FOREIGN KEY (location_id) REFERENCES LOCATIONS (location_id)
);

-- 3. Tạo bảng JOBS
CREATE TABLE JOBS (
    job_id     VARCHAR2(10) PRIMARY KEY,
    job_title  VARCHAR2(35) NOT NULL,
    min_salary NUMBER(6),
    max_salary NUMBER(6)
);

-- 4. Tạo bảng EMPLOYEES
CREATE TABLE EMPLOYEES (
    employee_id    NUMBER(6) PRIMARY KEY,
    first_name     VARCHAR2(20),
    last_name      VARCHAR2(25) NOT NULL,
    email          VARCHAR2(25) NOT NULL,
    phone_number   VARCHAR2(20),
    hire_date      DATE NOT NULL,
    job_id         VARCHAR2(10) NOT NULL,
    salary         NUMBER(8,2),
    commission_pct NUMBER(2,2),
    manager_id     NUMBER(6),
    department_id  NUMBER(4),
    CONSTRAINT emp_dept_fk FOREIGN KEY (department_id) REFERENCES DEPARTMENTS (department_id),
    CONSTRAINT emp_job_fk  FOREIGN KEY (job_id) REFERENCES JOBS (job_id),
    CONSTRAINT emp_manager_fk FOREIGN KEY (manager_id) REFERENCES EMPLOYEES (employee_id)
);



DELETE FROM EMPLOYEES;
DELETE FROM DEPARTMENTS;
DELETE FROM JOBS;
DELETE FROM LOCATIONS;
COMMIT;
-- Chèn dữ liệu
-- 1. Chèn LOCATIONS 
INSERT INTO LOCATIONS (location_id, city) VALUES (1700, 'Seattle');
INSERT INTO LOCATIONS (location_id, city) VALUES (1800, 'Toronto');
INSERT INTO LOCATIONS (location_id, city, state_province) VALUES (1500, 'South San Francisco', 'California');

-- 2. Chèn JOBS 
INSERT INTO JOBS (job_id, job_title) VALUES ('AD_PRES', 'President');
INSERT INTO JOBS (job_id, job_title) VALUES ('IT_PROG', 'Programmer');
INSERT INTO JOBS (job_id, job_title) VALUES ('SA_REP', 'Sales Representative');
INSERT INTO JOBS (job_id, job_title) VALUES ('ST_CLERK', 'Stock Clerk');
INSERT INTO JOBS (job_id, job_title) VALUES ('FI_ACCOUNT', 'Accountant');

-- 2. Chèn DEPARTMENTS 
INSERT INTO DEPARTMENTS (department_id, department_name, location_id) VALUES (10, 'Administration', 1700);
INSERT INTO DEPARTMENTS (department_id, department_name, location_id) VALUES (20, 'Marketing', 1800);
INSERT INTO DEPARTMENTS (department_id, department_name, location_id) VALUES (30, 'Purchasing', 1700);
INSERT INTO DEPARTMENTS (department_id, department_name, location_id) VALUES (50, 'Shipping', 1700);
INSERT INTO DEPARTMENTS (department_id, department_name, location_id) VALUES (60, 'IT', 1700);
INSERT INTO DEPARTMENTS (department_id, department_name, location_id) VALUES (80, 'Sales', 1700);
INSERT INTO DEPARTMENTS (department_id, department_name, location_id) VALUES (90, 'Executive', 1700);
INSERT INTO DEPARTMENTS (department_id, department_name, location_id) VALUES (100, 'Finance', 1700);
INSERT INTO DEPARTMENTS (department_id, department_name, location_id) VALUES (110, 'Accounting', 1700);

-- 2. Chèn EMPLOYEES
INSERT INTO EMPLOYEES VALUES (100, 'Steven', 'King', 'SKING', '515.123.4567', TO_DATE('17/06/1987', 'DD/MM/YYYY'), 'AD_PRES', 24000, NULL, NULL, 10);
INSERT INTO EMPLOYEES VALUES (101, 'Neena', 'Kochhar', 'NKOCHHAR', '515.123.4568', TO_DATE('21/09/1989', 'DD/MM/YYYY'), 'AD_PRES', 17000, NULL, 100, 10);
INSERT INTO EMPLOYEES VALUES (103, 'Alexander', 'Hunold', 'AHUNOLD', '590.423.4567', TO_DATE('03/01/1990', 'DD/MM/YYYY'), 'IT_PROG', 9000, NULL, 101, 60);
INSERT INTO EMPLOYEES VALUES (105, 'David', 'Austin', 'DAUSTIN', '590.423.4569', TO_DATE('25/06/1997', 'DD/MM/YYYY'), 'IT_PROG', 4800, NULL, 103, 60);
INSERT INTO EMPLOYEES VALUES (201, 'Michael', 'Hartstein', 'MHARTSTE', '515.123.5555', TO_DATE('17/02/1996', 'DD/MM/YYYY'), 'SA_REP', 13000, 0.2, 100, 20);
INSERT INTO EMPLOYEES VALUES (143, 'Randall', 'Matos', 'RMATOS', '650.121.2874', TO_DATE('15/03/1998', 'DD/MM/YYYY'), 'ST_CLERK', 2600, NULL, 101, 50);
INSERT INTO EMPLOYEES VALUES (3, 'Kevin', 'Feeney', 'KFEENEY', '650.507.9822', TO_DATE('23/05/1998', 'DD/MM/YYYY'), 'ST_CLERK', 3000, NULL, 101, 50);

COMMIT;

-- Câu 1: Lương > 12000
SELECT last_name, salary FROM employees WHERE salary > 12000;

-- Câu 2: Lương ngoài khoảng 5000 - 12000
SELECT last_name, salary FROM employees WHERE salary < 5000 OR salary > 12000;

-- Câu 3: Thuê từ 20/02/1998 đến 01/05/1998
SELECT last_name, job_id, hire_date 
FROM employees 
WHERE hire_date BETWEEN TO_DATE('20/02/1998', 'DD/MM/YYYY') AND TO_DATE('01/05/1998', 'DD/MM/YYYY')
ORDER BY hire_date ASC;

-- Câu 4: Phòng 20 và 50
SELECT last_name, department_id FROM employees WHERE department_id IN (20, 50) ORDER BY last_name;

-- Câu 5: Tuyển trong năm 1994
SELECT last_name, hire_date FROM employees WHERE TO_CHAR(hire_date, 'YYYY') = '1994';

-- Câu 6: Không có quản lý
SELECT last_name, job_id FROM employees WHERE manager_id IS NULL;

-- Câu 7: Có hoa hồng, sắp xếp giảm dần lương và hoa hồng
SELECT last_name, salary, commission_pct FROM employees WHERE commission_pct IS NOT NULL ORDER BY salary DESC, commission_pct DESC;

-- Câu 8: Ký tự thứ 3 là 'a'
SELECT last_name FROM employees WHERE last_name LIKE '__a%';

-- Câu 9: Chứa cả 'a' và 'e'
SELECT last_name FROM employees WHERE last_name LIKE '%a%' AND last_name LIKE '%e%';

-- Câu 10: Job đặc định và lương khác (2500, 3500, 7000)
SELECT last_name, job_id, salary 
FROM employees 
WHERE job_id IN ('SA_REP', 'ST_CLERK') 
AND salary NOT IN (2500, 3500, 7000);

-- Câu 11: Tăng lương 15%
SELECT employee_id, last_name, ROUND(salary * 1.15, 0) AS "New Salary" FROM employees;

-- Câu 12: Xử lý chuỗi tên
SELECT INITCAP(last_name) AS "Ten", LENGTH(last_name) AS "Chieu Dai"
FROM employees
WHERE SUBSTR(last_name, 1, 1) IN ('J', 'A', 'M')
ORDER BY last_name;

-- Câu 13: Số tháng làm việc
SELECT last_name, ROUND(MONTHS_BETWEEN(SYSDATE, hire_date), 0) AS "Months Working"
FROM employees
ORDER BY "Months Working" ASC;

-- Câu 14: Nối chuỗi Dream Salaries
SELECT last_name || ' earns ' || TO_CHAR(salary, '$99,999') || ' monthly but wants ' || TO_CHAR(salary * 3, '$99,999') AS "Dream Salaries"
FROM employees;


-- Câu 15: Xử lý NULL hoa hồng
SELECT last_name, NVL(TO_CHAR(commission_pct), 'No commission') AS "Comm" FROM employees;

-- Câu 16: Phân loại GRADE (DECODE)
SELECT last_name, job_id,
       DECODE(job_id, 'AD_PRES', 'A', 'ST_MAN', 'B', 'IT_PROG', 'C', 'SA_REP', 'D', 'ST_CLERK', 'E', '0') AS "GRADE"
FROM employees;

-- Câu 17: Nhân viên ở Toronto
SELECT e.last_name, d.department_id, d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN locations l ON d.location_id = l.location_id
WHERE l.city = 'Toronto';

-- Câu 18: Self Join (Nhân viên - Quản lý)
SELECT e.last_name AS "Employee", m.last_name AS "Manager"
FROM employees e
JOIN employees m ON e.manager_id = m.employee_id;

-- Câu 19: Làm cùng phòng
SELECT e1.last_name AS "NV1", e2.last_name AS "NV2", e1.department_id
FROM employees e1
JOIN employees e2 ON e1.department_id = e2.department_id
WHERE e1.employee_id < e2.employee_id;

-- Câu 20: Thuê sau Davies
SELECT last_name, hire_date FROM employees 
WHERE hire_date > (SELECT hire_date FROM employees WHERE last_name = 'Davies');

-- Câu 21: Thuê trước quản lý
SELECT e.last_name, e.hire_date, m.last_name AS "Mgr_Name", m.hire_date AS "Mgr_Hire"
FROM employees e
JOIN employees m ON e.manager_id = m.employee_id
WHERE e.hire_date < m.hire_date;

-- Câu 22: Thống kê lương theo Job
SELECT job_id, MIN(salary), MAX(salary), AVG(salary), SUM(salary) FROM employees GROUP BY job_id;

-- Câu 23: Thống kê tuyển dụng theo năm (Matrix)
SELECT d.department_name, 
       COUNT(e.employee_id) AS "Total",
       SUM(CASE WHEN TO_CHAR(hire_date,'YYYY')='1995' THEN 1 ELSE 0 END) AS "1995",
       SUM(CASE WHEN TO_CHAR(hire_date,'YYYY')='1996' THEN 1 ELSE 0 END) AS "1996",
       SUM(CASE WHEN TO_CHAR(hire_date,'YYYY')='1997' THEN 1 ELSE 0 END) AS "1997",
       SUM(CASE WHEN TO_CHAR(hire_date,'YYYY')='1998' THEN 1 ELSE 0 END) AS "1998"
FROM departments d 
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_name;

-- Câu 24: Phòng ban có trên 3 nhân viên
SELECT department_id, COUNT(*) FROM employees GROUP BY department_id HAVING COUNT(*) > 3;

-- Câu 25: Cùng phòng Zlotkey
SELECT last_name, hire_date FROM employees WHERE department_id = (SELECT department_id FROM employees WHERE last_name = 'Zlotkey') AND last_name <> 'Zlotkey';

-- Câu 26: Location 1700
SELECT last_name, department_id FROM employees WHERE department_id IN (SELECT department_id FROM departments WHERE location_id = 1700);

-- Câu 27: Quản lý là King
SELECT last_name FROM employees WHERE manager_id IN (SELECT employee_id FROM employees WHERE last_name = 'King');

-- Câu 28: Lương > AVG và cùng phòng với người tên kết thúc bằng 'n'
SELECT last_name, salary FROM employees 
WHERE salary > (SELECT AVG(salary) FROM employees)
AND department_id IN (SELECT department_id FROM employees WHERE last_name LIKE '%n');


-- Câu 29: Phòng < 3 nhân viên
SELECT department_name FROM departments d WHERE (SELECT COUNT(*) FROM employees e WHERE e.department_id = d.department_id) < 3;

-- Câu 30: Đông nhất & Ít nhất
SELECT * FROM (SELECT department_id, COUNT(*) FROM employees GROUP BY department_id ORDER BY 2 DESC) WHERE ROWNUM = 1;
SELECT * FROM (SELECT department_id, COUNT(*) FROM employees GROUP BY department_id ORDER BY 2 ASC) WHERE ROWNUM = 1;

-- Câu 31: Ngày tuyển đông nhất
SELECT 
    last_name, 
    hire_date, 
    TO_CHAR(hire_date, 'fmDay') AS "Thu trong tuan"
FROM employees
WHERE TO_CHAR(hire_date, 'fmDay') IN (
    SELECT TO_CHAR(hire_date, 'fmDay')
    FROM employees
    GROUP BY TO_CHAR(hire_date, 'fmDay')
    HAVING COUNT(*) = (
        SELECT MAX(COUNT(*)) 
        FROM employees 
        GROUP BY TO_CHAR(hire_date, 'fmDay')
    )
);


-- Câu 32: Top 3 lương cao
SELECT * FROM (SELECT last_name, salary FROM employees ORDER BY salary DESC) WHERE ROWNUM <= 3;

-- Câu 33: State California
SELECT e.last_name FROM employees e JOIN departments d ON e.department_id = d.department_id JOIN locations l ON d.location_id = l.location_id WHERE l.state_province = 'California';

-- Câu 34: Update tên NV mã 3
UPDATE employees SET last_name = 'Dreaxler' WHERE employee_id = 3;

-- Câu 35: Lương thấp hơn trung bình phòng
SELECT last_name, salary FROM employees e1 WHERE salary < (SELECT AVG(salary) FROM employees e2 WHERE e2.department_id = e1.department_id);

-- Câu 36: Tăng 100$ cho lương < 900
UPDATE employees SET salary = salary + 100 WHERE salary < 900;

-- Câu 37: Xóa phòng 500
DELETE FROM departments WHERE department_id = 500;

-- Câu 38: Xóa phòng trống
DELETE FROM departments WHERE department_id NOT IN (SELECT DISTINCT department_id FROM employees WHERE department_id IS NOT NULL);

COMMIT;