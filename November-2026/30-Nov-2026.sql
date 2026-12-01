CREATE OR REPLACE TABLE Wipro_Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    designation VARCHAR(50),
    salary DECIMAL(10,2),
    experience INT,
    location VARCHAR(50),
    joining_date DATE
);

INSERT INTO Wipro_Employees
(employee_id, employee_name, department, designation, salary, experience, location, joining_date)
VALUES
(101, 'Arun Kumar', 'IT', 'Software Engineer', 45000, 2, 'Bangalore', '2024-01-15'),
(102, 'Priya Sharma', 'HR', 'HR Analyst', 38000, 3, 'Chennai', '2023-06-10'),
(103, 'Rahul Raj', 'Data Engineering', 'Data Engineer', 65000, 4, 'Hyderabad', '2022-03-20'),
(104, 'Sneha Reddy', 'Testing', 'QA Engineer', 42000, 2, 'Bangalore', '2024-05-12'),
(105, 'Karthik S', 'Finance', 'Financial Analyst', 50000, 3, 'Chennai', '2023-08-18'),
(106, 'Divya M', 'IT', 'Senior Developer', 75000, 5, 'Pune', '2021-02-11'),
(107, 'Vijay Kumar', 'Data Engineering', 'SQL Developer', 55000, 3, 'Coimbatore', '2023-11-05'),
(108, 'Meena R', 'Testing', 'Test Analyst', 40000, 2, 'Hyderabad', '2024-02-22'),
(109, 'Suresh B', 'IT', 'Technical Lead', 95000, 7, 'Bangalore', '2019-07-15'),
(110, 'Nithya K', 'HR', 'HR Manager', 80000, 6, 'Chennai', '2020-09-01');

SELECT * FROM Wipro_Employees;
