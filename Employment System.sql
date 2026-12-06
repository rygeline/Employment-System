USE employee_management;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL,
    location VARCHAR(50)
);

CREATE TABLE positions (
    position_id INT PRIMARY KEY,
    position_title VARCHAR(50) NOT NULL,
    base_salary DECIMAL(10,2)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    hire_date DATE,
    department_id INT,
    position_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (position_id) REFERENCES positions(position_id)
);


CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY,
    employee_id INT,
    work_date DATE,
    time_in TIME,
    time_out TIME,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);


CREATE TABLE leave_types (
    leave_type_id INT PRIMARY KEY,
    leave_name VARCHAR(50) NOT NULL,
    days_allowed INT
);


CREATE TABLE leave_requests (
    leave_id INT PRIMARY KEY,
    employee_id INT,
    leave_type_id INT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (leave_type_id) REFERENCES leave_types(leave_type_id)
);


CREATE TABLE salaries (
    salary_id INT PRIMARY KEY,
    employee_id INT,
    amount DECIMAL(10,2),
    effective_date DATE,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);


CREATE TABLE payroll (
    payroll_id INT PRIMARY KEY,
    employee_id INT,
    pay_date DATE,
    gross_pay DECIMAL(10,2),
    deductions DECIMAL(10,2),
    net_pay DECIMAL(10,2),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);


CREATE TABLE benefits (
    benefit_id INT PRIMARY KEY,
    benefit_name VARCHAR(50) NOT NULL
);


CREATE TABLE employee_benefits (
    employee_benefit_id INT PRIMARY KEY,
    employee_id INT,
    benefit_id INT,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (benefit_id) REFERENCES benefits(benefit_id)
);


CREATE TABLE trainings (
    training_id INT PRIMARY KEY,
    training_name VARCHAR(100) NOT NULL,
    training_date DATE
);


CREATE TABLE employee_trainings (
    employee_training_id INT PRIMARY KEY,
    employee_id INT,
    training_id INT,
    status VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (training_id) REFERENCES trainings(training_id)
);


CREATE TABLE performance_reviews (
    review_id INT PRIMARY KEY,
    employee_id INT,
    review_date DATE,
    rating INT,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);


CREATE TABLE holidays (
    holiday_id INT PRIMARY KEY,
    holiday_name VARCHAR(50) NOT NULL,
    holiday_date DATE
);


CREATE TABLE emergency_contacts (
    contact_id INT PRIMARY KEY,
    employee_id INT,
    contact_name VARCHAR(100),
    phone VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);




INSERT INTO departments VALUES
(1, 'Human Resources', 'Cebu City'),
(2, 'Information Technology', 'Cebu City'),
(3, 'Finance', 'Mandaue City'),
(4, 'Marketing', 'Lapu-Lapu City'),
(5, 'Operations', 'Talisay City');

INSERT INTO positions VALUES
(1, 'HR Manager', 45000.00),
(2, 'Software Developer', 55000.00),
(3, 'Accountant', 40000.00),
(4, 'Marketing Specialist', 35000.00),
(5, 'Operations Supervisor', 38000.00);

INSERT INTO employees VALUES
(1, 'Maria', 'Santos', 'maria.santos@company.com', '2022-01-10', 1, 1),
(2, 'John', 'Reyes', 'john.reyes@company.com', '2021-06-15', 2, 2),
(3, 'Ana', 'Cruz', 'ana.cruz@company.com', '2023-03-01', 3, 3),
(4, 'Mark', 'Lopez', 'mark.lopez@company.com', '2022-09-20', 4, 4),
(5, 'Liza', 'Garcia', 'liza.garcia@company.com', '2020-11-05', 5, 5);

INSERT INTO attendance VALUES
(1, 1, '2026-11-27', '08:00:00', '17:00:00'),
(2, 2, '2026-11-27', '08:15:00', '17:10:00'),
(3, 3, '2026-11-27', '07:55:00', '17:00:00'),
(4, 4, '2026-11-27', '08:05:00', '17:05:00'),
(5, 5, '2026-11-27', '08:00:00', '17:30:00');

INSERT INTO leave_types VALUES
(1, 'Vacation Leave', 15),
(2, 'Sick Leave', 10),
(3, 'Maternity Leave', 105),
(4, 'Paternity Leave', 7),
(5, 'Emergency Leave', 3);

INSERT INTO leave_requests VALUES
(1, 1, 1, '2026-12-20', '2026-12-24', 'Approved'),
(2, 2, 2, '2026-11-10', '2026-11-11', 'Approved'),
(3, 3, 1, '2026-12-28', '2026-12-30', 'Pending'),
(4, 4, 5, '2026-11-18', '2026-11-18', 'Approved'),
(5, 5, 2, '2026-11-25', '2026-11-26', 'Rejected');

INSERT INTO salaries VALUES
(1, 1, 45000.00, '2022-01-10'),
(2, 2, 55000.00, '2021-06-15'),
(3, 3, 40000.00, '2023-03-01'),
(4, 4, 35000.00, '2022-09-20'),
(5, 5, 38000.00, '2020-11-05');

INSERT INTO payroll VALUES
(1, 1, '2026-11-30', 45000.00, 4500.00, 40500.00),
(2, 2, '2026-11-30', 55000.00, 5500.00, 49500.00),
(3, 3, '2026-11-30', 40000.00, 4000.00, 36000.00),
(4, 4, '2026-11-30', 35000.00, 3500.00, 31500.00),
(5, 5, '2026-11-30', 38000.00, 3800.00, 34200.00);

INSERT INTO benefits VALUES
(1, 'SSS'),
(2, 'PhilHealth'),
(3, 'Pag-IBIG'),
(4, 'Health Insurance'),
(5, '13th Month Pay');

INSERT INTO employee_benefits VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5);

INSERT INTO trainings VALUES
(1, 'Workplace Safety', '2026-02-10'),
(2, 'Leadership Skills', '2026-04-15'),
(3, 'Cybersecurity Basics', '2026-06-20'),
(4, 'Customer Service', '2026-08-05'),
(5, 'Time Management', '2026-10-12');

INSERT INTO employee_trainings VALUES
(1, 1, 2, 'Completed'),
(2, 2, 3, 'Completed'),
(3, 3, 1, 'Completed'),
(4, 4, 4, 'In Progress'),
(5, 5, 5, 'Enrolled');

INSERT INTO performance_reviews VALUES
(1, 1, '2026-06-30', 5),
(2, 2, '2026-06-30', 4),
(3, 3, '2026-06-30', 4),
(4, 4, '2026-06-30', 3),
(5, 5, '2026-06-30', 5);

INSERT INTO holidays VALUES
(1, 'New Year''s Day', '2027-01-01'),
(2, 'Independence Day', '2026-06-12'),
(3, 'Bonifacio Day', '2026-11-30'),
(4, 'Christmas Day', '2026-12-25'),
(5, 'Rizal Day', '2026-12-30');

INSERT INTO emergency_contacts VALUES
(1, 1, 'Pedro Santos', '09171234567'),
(2, 2, 'Rosa Reyes', '09181234567'),
(3, 3, 'Luis Cruz', '09191234567'),
(4, 4, 'Elena Lopez', '09201234567'),
(5, 5, 'Carlos Garcia', '09211234567');



