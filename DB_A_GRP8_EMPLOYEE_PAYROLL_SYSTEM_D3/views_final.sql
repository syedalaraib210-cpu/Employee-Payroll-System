------------------------------------------------------------
--  VIEW #1: Employee Contact Directory (HR Email View)
-- Complete directory for HR, IT, Payroll communication
------------------------------------------------------------
CREATE OR REPLACE VIEW vw_employee_contact_directory AS
SELECT 
    e.Emp_ID,
    e.Emp_Name,
    e.Email,
    d.Dept_Name,
    j.Job_Title,
    d.Manager_ID AS Department_Manager
FROM Employee e
JOIN Department d ON e.Dept_ID = d.Dept_ID
JOIN Job j ON e.Job_ID = j.Job_ID
ORDER BY d.Dept_Name, e.Emp_Name;



------------------------------------------------------------
--  VIEW #2: Payroll Full Breakdown View
-- Used by Finance and Payroll Departments
------------------------------------------------------------
CREATE OR REPLACE VIEW vw_payroll_full AS
SELECT 
    p.Payroll_ID,
    e.Emp_ID,
    e.Emp_Name,
    d.Dept_Name,
    j.Job_Title,
    p.Basic_Salary,
    p.Allowance_Count,
    p.Total_Allowance,
    p.Deduction_Count,
    p.Total_Deduction,
    p.Net_Salary,
    p.Pay_Date,
    (
        SELECT MAX(Basic_Salary)
        FROM Salary_History sh
        WHERE sh.Job_ID = j.Job_ID
    ) AS Last_Updated_Salary
FROM Payroll p
JOIN Employee e ON p.Emp_ID = e.Emp_ID
JOIN Department d ON e.Dept_ID = d.Dept_ID
JOIN Job j ON e.Job_ID = j.Job_ID;



