-----------------------------------------------------------
-- 1️⃣ JOB (10 rows)
-----------------------------------------------------------
INSERT INTO Job (Job_ID, Job_Title, Basic_Salary) VALUES (seq_job.NEXTVAL, 'HR Manager', 85000);
INSERT INTO Job (Job_ID, Job_Title, Basic_Salary) VALUES (seq_job.NEXTVAL, 'Software Developer', 95000);
INSERT INTO Job (Job_ID, Job_Title, Basic_Salary) VALUES (seq_job.NEXTVAL, 'Accountant', 78000);
INSERT INTO Job (Job_ID, Job_Title, Basic_Salary) VALUES (seq_job.NEXTVAL, 'Team Lead', 90000);
INSERT INTO Job (Job_ID, Job_Title, Basic_Salary) VALUES (seq_job.NEXTVAL, 'Intern', 40000);
INSERT INTO Job (Job_ID, Job_Title, Basic_Salary) VALUES (seq_job.NEXTVAL, 'Operations Manager', 88000);
INSERT INTO Job (Job_ID, Job_Title, Basic_Salary) VALUES (seq_job.NEXTVAL, 'Support Staff', 45000);
INSERT INTO Job (Job_ID, Job_Title, Basic_Salary) VALUES (seq_job.NEXTVAL, 'Project Manager', 98000);
INSERT INTO Job (Job_ID, Job_Title, Basic_Salary) VALUES (seq_job.NEXTVAL, 'Business Analyst', 87000);
INSERT INTO Job (Job_ID, Job_Title, Basic_Salary) VALUES (seq_job.NEXTVAL, 'Trainer', 70000);
COMMIT;

-----------------------------------------------------------
-- 2️⃣ DEPARTMENT (10 rows)
-----------------------------------------------------------
INSERT INTO Department (Dept_ID, Dept_Name, Manager_ID) VALUES (seq_department.NEXTVAL, 'HR', NULL);
INSERT INTO Department (Dept_ID, Dept_Name, Manager_ID) VALUES (seq_department.NEXTVAL, 'Finance', NULL);
INSERT INTO Department (Dept_ID, Dept_Name, Manager_ID) VALUES (seq_department.NEXTVAL, 'IT', NULL);
INSERT INTO Department (Dept_ID, Dept_Name, Manager_ID) VALUES (seq_department.NEXTVAL, 'Operations', NULL);
INSERT INTO Department (Dept_ID, Dept_Name, Manager_ID) VALUES (seq_department.NEXTVAL, 'Support', NULL);
INSERT INTO Department (Dept_ID, Dept_Name, Manager_ID) VALUES (seq_department.NEXTVAL, 'Marketing', NULL);
INSERT INTO Department (Dept_ID, Dept_Name, Manager_ID) VALUES (seq_department.NEXTVAL, 'Sales', NULL);
INSERT INTO Department (Dept_ID, Dept_Name, Manager_ID) VALUES (seq_department.NEXTVAL, 'R&D', NULL);
INSERT INTO Department (Dept_ID, Dept_Name, Manager_ID) VALUES (seq_department.NEXTVAL, 'Admin', NULL);
INSERT INTO Department (Dept_ID, Dept_Name, Manager_ID) VALUES (seq_department.NEXTVAL, 'Training', NULL);
COMMIT;

-----------------------------------------------------------
-- 3️⃣ EMPLOYEE (10 rows)
-----------------------------------------------------------
INSERT INTO Employee (Emp_ID, Emp_Name, Email, Hire_Date, Dept_ID, Job_ID) 
VALUES (seq_employee.NEXTVAL, 'Ali Ahmed', 'ali.ahmed@gmail.com', TO_DATE('01-JAN-2022','DD-MON-YYYY'), (SELECT Dept_ID FROM Department WHERE Dept_Name='HR'), (SELECT Job_ID FROM Job WHERE Job_Title='HR Manager'));

INSERT INTO Employee (Emp_ID, Emp_Name, Email, Hire_Date, Dept_ID, Job_ID) 
VALUES (seq_employee.NEXTVAL, 'Sara Khan', 'sara.khan@gmail.com', TO_DATE('15-FEB-2021','DD-MON-YYYY'), (SELECT Dept_ID FROM Department WHERE Dept_Name='Finance'), (SELECT Job_ID FROM Job WHERE Job_Title='Software Developer'));

INSERT INTO Employee (Emp_ID, Emp_Name, Email, Hire_Date, Dept_ID, Job_ID) 
VALUES (seq_employee.NEXTVAL, 'Hassan Raza', 'hassan.raza@gmail.com', TO_DATE('22-MAR-2023','DD-MON-YYYY'), (SELECT Dept_ID FROM Department WHERE Dept_Name='IT'), (SELECT Job_ID FROM Job WHERE Job_Title='Accountant'));

INSERT INTO Employee (Emp_ID, Emp_Name, Email, Hire_Date, Dept_ID, Job_ID) 
VALUES (seq_employee.NEXTVAL, 'Maryam Fatima', 'maryam.f@gmail.com', TO_DATE('17-APR-2020','DD-MON-YYYY'), (SELECT Dept_ID FROM Department WHERE Dept_Name='Operations'), (SELECT Job_ID FROM Job WHERE Job_Title='Team Lead'));

INSERT INTO Employee (Emp_ID, Emp_Name, Email, Hire_Date, Dept_ID, Job_ID) 
VALUES (seq_employee.NEXTVAL, 'Usman Tariq', 'usman.tariq@gmail.com', TO_DATE('11-MAY-2022','DD-MON-YYYY'), (SELECT Dept_ID FROM Department WHERE Dept_Name='Support'), (SELECT Job_ID FROM Job WHERE Job_Title='Operations Manager'));

INSERT INTO Employee (Emp_ID, Emp_Name, Email, Hire_Date, Dept_ID, Job_ID) 
VALUES (seq_employee.NEXTVAL, 'Ayesha Noor', 'ayesha.noor@gmail.com', TO_DATE('05-JUN-2023','DD-MON-YYYY'), (SELECT Dept_ID FROM Department WHERE Dept_Name='Marketing'), (SELECT Job_ID FROM Job WHERE Job_Title='Intern'));

INSERT INTO Employee (Emp_ID, Emp_Name, Email, Hire_Date, Dept_ID, Job_ID) 
VALUES (seq_employee.NEXTVAL, 'Bilal Aslam', 'bilal.aslam@gmail.com', TO_DATE('28-JUL-2021','DD-MON-YYYY'), (SELECT Dept_ID FROM Department WHERE Dept_Name='Sales'), (SELECT Job_ID FROM Job WHERE Job_Title='Support Staff'));

INSERT INTO Employee (Emp_ID, Emp_Name, Email, Hire_Date, Dept_ID, Job_ID) 
VALUES (seq_employee.NEXTVAL, 'Zara Iqbal', 'zara.iqbal@gmail.com', TO_DATE('09-AUG-2022','DD-MON-YYYY'), (SELECT Dept_ID FROM Department WHERE Dept_Name='Finance'), (SELECT Job_ID FROM Job WHERE Job_Title='Business Analyst'));

INSERT INTO Employee (Emp_ID, Emp_Name, Email, Hire_Date, Dept_ID, Job_ID) 
VALUES (seq_employee.NEXTVAL, 'Omar Farooq', 'omar.farooq@gmail.com', TO_DATE('16-SEP-2020','DD-MON-YYYY'), (SELECT Dept_ID FROM Department WHERE Dept_Name='HR'), (SELECT Job_ID FROM Job WHERE Job_Title='Project Manager'));

INSERT INTO Employee (Emp_ID, Emp_Name, Email, Hire_Date, Dept_ID, Job_ID) 
VALUES (seq_employee.NEXTVAL, 'Hina Shah', 'hina.shah@gmail.com', TO_DATE('19-OCT-2023','DD-MON-YYYY'), (SELECT Dept_ID FROM Department WHERE Dept_Name='Training'), (SELECT Job_ID FROM Job WHERE Job_Title='Trainer'));
COMMIT;

-----------------------------------------------------------
-- 4️⃣ ALLOWANCE (10 rows)
-----------------------------------------------------------
INSERT INTO Allowance (Allow_ID, Allow_Type, Description) VALUES (seq_allowance.NEXTVAL, 'House Rent', 'Housing support');
INSERT INTO Allowance (Allow_ID, Allow_Type, Description) VALUES (seq_allowance.NEXTVAL, 'Medical', 'Health insurance');
INSERT INTO Allowance (Allow_ID, Allow_Type, Description) VALUES (seq_allowance.NEXTVAL, 'Travel', 'Travel allowance');
INSERT INTO Allowance (Allow_ID, Allow_Type, Description) VALUES (seq_allowance.NEXTVAL, 'Food', 'Meal allowance');
INSERT INTO Allowance (Allow_ID, Allow_Type, Description) VALUES (seq_allowance.NEXTVAL, 'Transport', 'Transport allowance');
INSERT INTO Allowance (Allow_ID, Allow_Type, Description) VALUES (seq_allowance.NEXTVAL, 'Internet', 'WFH Support');
INSERT INTO Allowance (Allow_ID, Allow_Type, Description) VALUES (seq_allowance.NEXTVAL, 'Phone', 'Mobile recharge');
INSERT INTO Allowance (Allow_ID, Allow_Type, Description) VALUES (seq_allowance.NEXTVAL, 'Bonus', 'Performance bonus');
INSERT INTO Allowance (Allow_ID, Allow_Type, Description) VALUES (seq_allowance.NEXTVAL, 'Education', 'Training support');
INSERT INTO Allowance (Allow_ID, Allow_Type, Description) VALUES (seq_allowance.NEXTVAL, 'Uniform', 'Work uniform');
COMMIT;

-----------------------------------------------------------
-- 5️⃣ DEDUCTION (10 rows)
-----------------------------------------------------------
INSERT INTO Deduction (Deduct_ID, Deduct_Type, Description) VALUES (seq_deduction.NEXTVAL, 'Tax', 'Income tax');
INSERT INTO Deduction (Deduct_ID, Deduct_Type, Description) VALUES (seq_deduction.NEXTVAL, 'Late Coming', 'Penalty');
INSERT INTO Deduction (Deduct_ID, Deduct_Type, Description) VALUES (seq_deduction.NEXTVAL, 'Social Security', 'SS contribution');
INSERT INTO Deduction (Deduct_ID, Deduct_Type, Description) VALUES (seq_deduction.NEXTVAL, 'Loan', 'Employee loan');
INSERT INTO Deduction (Deduct_ID, Deduct_Type, Description) VALUES (seq_deduction.NEXTVAL, 'Advance', 'Salary advance');
INSERT INTO Deduction (Deduct_ID, Deduct_Type, Description) VALUES (seq_deduction.NEXTVAL, 'Health Insurance', 'Health deduction');
INSERT INTO Deduction (Deduct_ID, Deduct_Type, Description) VALUES (seq_deduction.NEXTVAL, 'Provident Fund', 'PF deduction');
INSERT INTO Deduction (Deduct_ID, Deduct_Type, Description) VALUES (seq_deduction.NEXTVAL, 'Uniform', 'Uniform charges');
INSERT INTO Deduction (Deduct_ID, Deduct_Type, Description) VALUES (seq_deduction.NEXTVAL, 'Transport', 'Transport deduction');
INSERT INTO Deduction (Deduct_ID, Deduct_Type, Description) VALUES (seq_deduction.NEXTVAL, 'Misc', 'Miscellaneous');
COMMIT;

-----------------------------------------------------------
-- 6️⃣ EMPLOYEE_ALLOWANCE (10 rows)
-----------------------------------------------------------
INSERT INTO Employee_Allowance (EA_ID, Emp_ID, Allow_ID, Amount, Date_Assigned) 
VALUES (seq_emp_allow.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Ali Ahmed'), (SELECT Allow_ID FROM Allowance WHERE Allow_Type='House Rent'), 15000, SYSDATE);

INSERT INTO Employee_Allowance (EA_ID, Emp_ID, Allow_ID, Amount, Date_Assigned) 
VALUES (seq_emp_allow.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Sara Khan'), (SELECT Allow_ID FROM Allowance WHERE Allow_Type='Medical'), 5000, SYSDATE);

INSERT INTO Employee_Allowance (EA_ID, Emp_ID, Allow_ID, Amount, Date_Assigned) 
VALUES (seq_emp_allow.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Hassan Raza'), (SELECT Allow_ID FROM Allowance WHERE Allow_Type='Travel'), 3000, SYSDATE);

INSERT INTO Employee_Allowance (EA_ID, Emp_ID, Allow_ID, Amount, Date_Assigned) 
VALUES (seq_emp_allow.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Maryam Fatima'), (SELECT Allow_ID FROM Allowance WHERE Allow_Type='Food'), 2500, SYSDATE);

INSERT INTO Employee_Allowance (EA_ID, Emp_ID, Allow_ID, Amount, Date_Assigned) 
VALUES (seq_emp_allow.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Usman Tariq'), (SELECT Allow_ID FROM Allowance WHERE Allow_Type='Transport'), 4000, SYSDATE);

INSERT INTO Employee_Allowance (EA_ID, Emp_ID, Allow_ID, Amount, Date_Assigned) 
VALUES (seq_emp_allow.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Ayesha Noor'), (SELECT Allow_ID FROM Allowance WHERE Allow_Type='Internet'), 1500, SYSDATE);

INSERT INTO Employee_Allowance (EA_ID, Emp_ID, Allow_ID, Amount, Date_Assigned) 
VALUES (seq_emp_allow.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Bilal Aslam'), (SELECT Allow_ID FROM Allowance WHERE Allow_Type='Phone'), 3000, SYSDATE);

INSERT INTO Employee_Allowance (EA_ID, Emp_ID, Allow_ID, Amount, Date_Assigned) 
VALUES (seq_emp_allow.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Zara Iqbal'), (SELECT Allow_ID FROM Allowance WHERE Allow_Type='Bonus'), 5000, SYSDATE);

INSERT INTO Employee_Allowance (EA_ID, Emp_ID, Allow_ID, Amount, Date_Assigned) 
VALUES (seq_emp_allow.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Omar Farooq'), (SELECT Allow_ID FROM Allowance WHERE Allow_Type='Education'), 2500, SYSDATE);

INSERT INTO Employee_Allowance (EA_ID, Emp_ID, Allow_ID, Amount, Date_Assigned) 
VALUES (seq_emp_allow.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Hina Shah'), (SELECT Allow_ID FROM Allowance WHERE Allow_Type='Uniform'), 2000, SYSDATE);
COMMIT;

-----------------------------------------------------------
-- 7️⃣ EMPLOYEE_DEDUCTION (10 rows)
-----------------------------------------------------------
INSERT INTO Employee_Deduction (ED_ID, Emp_ID, Deduct_ID, Amount, Date_Applicable) 
VALUES (seq_emp_deduct.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Ali Ahmed'), (SELECT Deduct_ID FROM Deduction WHERE Deduct_Type='Tax'), 8000, SYSDATE);

INSERT INTO Employee_Deduction (ED_ID, Emp_ID, Deduct_ID, Amount, Date_Applicable) 
VALUES (seq_emp_deduct.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Sara Khan'), (SELECT Deduct_ID FROM Deduction WHERE Deduct_Type='Late Coming'), 2000, SYSDATE);

INSERT INTO Employee_Deduction (ED_ID, Emp_ID, Deduct_ID, Amount, Date_Applicable) 
VALUES (seq_emp_deduct.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Hassan Raza'), (SELECT Deduct_ID FROM Deduction WHERE Deduct_Type='Social Security'), 7500, SYSDATE);

INSERT INTO Employee_Deduction (ED_ID, Emp_ID, Deduct_ID, Amount, Date_Applicable) 
VALUES (seq_emp_deduct.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Maryam Fatima'), (SELECT Deduct_ID FROM Deduction WHERE Deduct_Type='Loan'), 1500, SYSDATE);

INSERT INTO Employee_Deduction (ED_ID, Emp_ID, Deduct_ID, Amount, Date_Applicable) 
VALUES (seq_emp_deduct.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Usman Tariq'), (SELECT Deduct_ID FROM Deduction WHERE Deduct_Type='Advance'), 7000, SYSDATE);

INSERT INTO Employee_Deduction (ED_ID, Emp_ID, Deduct_ID, Amount, Date_Applicable) 
VALUES (seq_emp_deduct.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Ayesha Noor'), (SELECT Deduct_ID FROM Deduction WHERE Deduct_Type='Health Insurance'), 1800, SYSDATE);

INSERT INTO Employee_Deduction (ED_ID, Emp_ID, Deduct_ID, Amount, Date_Applicable) 
VALUES (seq_emp_deduct.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Bilal Aslam'), (SELECT Deduct_ID FROM Deduction WHERE Deduct_Type='Provident Fund'), 8200, SYSDATE);

INSERT INTO Employee_Deduction (ED_ID, Emp_ID, Deduct_ID, Amount, Date_Applicable) 
VALUES (seq_emp_deduct.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Zara Iqbal'), (SELECT Deduct_ID FROM Deduction WHERE Deduct_Type='Uniform'), 1300, SYSDATE);

INSERT INTO Employee_Deduction (ED_ID, Emp_ID, Deduct_ID, Amount, Date_Applicable) 
VALUES (seq_emp_deduct.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Omar Farooq'), (SELECT Deduct_ID FROM Deduction WHERE Deduct_Type='Transport'), 2500, SYSDATE);

INSERT INTO Employee_Deduction (ED_ID, Emp_ID, Deduct_ID, Amount, Date_Applicable) 
VALUES (seq_emp_deduct.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Hina Shah'), (SELECT Deduct_ID FROM Deduction WHERE Deduct_Type='Misc'), 7900, SYSDATE);
COMMIT;

-----------------------------------------------------------
-- 8️⃣ PAYROLL (10 rows)
-----------------------------------------------------------
-- Insert payroll for all employees for the current month
--payroll will be calculated based on basic salary, allowances and deductions by procedure later


-----------------------------------------------------------
-- 9️⃣ ATTENDANCE (10 rows)
-----------------------------------------------------------
INSERT INTO Attendance (Att_ID, Emp_ID, Att_Date, Status) 
VALUES (seq_attendance.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Ali Ahmed'), SYSDATE, 'Present');

INSERT INTO Attendance (Att_ID, Emp_ID, Att_Date, Status) 
VALUES (seq_attendance.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Sara Khan'), TO_DATE('2023-04-11', 'YYYY-MM-DD'), 'Absent');

INSERT INTO Attendance (Att_ID, Emp_ID, Att_Date, Status) 
VALUES (seq_attendance.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Hassan Raza'), TO_DATE('2023-04-12', 'YYYY-MM-DD'), 'Present');

INSERT INTO Attendance (Att_ID, Emp_ID, Att_Date, Status) 
VALUES (seq_attendance.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Maryam Fatima'), TO_DATE('2023-04-13', 'YYYY-MM-DD'), 'Leave');

INSERT INTO Attendance (Att_ID, Emp_ID, Att_Date, Status) 
VALUES (seq_attendance.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Usman Tariq'), TO_DATE('2023-04-14', 'YYYY-MM-DD'), 'Present');

INSERT INTO Attendance (Att_ID, Emp_ID, Att_Date, Status) 
VALUES (seq_attendance.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Ayesha Noor'), TO_DATE('2023-04-15', 'YYYY-MM-DD'), 'Absent');

INSERT INTO Attendance (Att_ID, Emp_ID, Att_Date, Status) 
VALUES (seq_attendance.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Bilal Aslam'), TO_DATE('2023-04-16', 'YYYY-MM-DD'), 'Present');

INSERT INTO Attendance (Att_ID, Emp_ID, Att_Date, Status) 
VALUES (seq_attendance.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Zara Iqbal'), TO_DATE('2023-04-17', 'YYYY-MM-DD'), 'Present');

INSERT INTO Attendance (Att_ID, Emp_ID, Att_Date, Status) 
VALUES (seq_attendance.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Omar Farooq'), TO_DATE('2023-04-18', 'YYYY-MM-DD'), 'Absent');

INSERT INTO Attendance (Att_ID, Emp_ID, Att_Date, Status) 
VALUES (seq_attendance.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Hina Shah'), TO_DATE('2023-04-19', 'YYYY-MM-DD'), 'Present');
COMMIT;

-----------------------------------------------------------
-- 🔟 LEAVERECORD (10 rows)
-----------------------------------------------------------
INSERT INTO LeaveRecord (Leave_ID, Emp_ID, Type, Start_Date, End_Date, Status) 
VALUES (seq_leave.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Ali Ahmed'), 'Medical', TO_DATE('2023-04-01','YYYY-MM-DD'), TO_DATE('2023-04-04','YYYY-MM-DD'), 'Approved');

INSERT INTO LeaveRecord (Leave_ID, Emp_ID, Type, Start_Date, End_Date, Status) 
VALUES (seq_leave.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Sara Khan'), 'Annual', TO_DATE('2023-04-05','YYYY-MM-DD'), TO_DATE('2023-04-10','YYYY-MM-DD'), 'Pending');

INSERT INTO LeaveRecord (Leave_ID, Emp_ID, Type, Start_Date, End_Date, Status) 
VALUES (seq_leave.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Hassan Raza'), 'Casual', TO_DATE('2023-05-01','YYYY-MM-DD'), TO_DATE('2023-05-03','YYYY-MM-DD'), 'Approved');

INSERT INTO LeaveRecord (Leave_ID, Emp_ID, Type, Start_Date, End_Date, Status) 
VALUES (seq_leave.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Maryam Fatima'), 'Medical', TO_DATE('2023-03-15','YYYY-MM-DD'), TO_DATE('2023-03-17','YYYY-MM-DD'), 'Approved');

INSERT INTO LeaveRecord (Leave_ID, Emp_ID, Type, Start_Date, End_Date, Status) 
VALUES (seq_leave.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Usman Tariq'), 'Annual', TO_DATE('2023-06-01','YYYY-MM-DD'), TO_DATE('2023-06-05','YYYY-MM-DD'), 'Pending');

INSERT INTO LeaveRecord (Leave_ID, Emp_ID, Type, Start_Date, End_Date, Status) 
VALUES (seq_leave.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Ayesha Noor'), 'Casual', TO_DATE('2023-02-10','YYYY-MM-DD'), TO_DATE('2023-02-12','YYYY-MM-DD'), 'Approved');

INSERT INTO LeaveRecord (Leave_ID, Emp_ID, Type, Start_Date, End_Date, Status) 
VALUES (seq_leave.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Bilal Aslam'), 'Medical', TO_DATE('2023-01-20','YYYY-MM-DD'), TO_DATE('2023-01-22','YYYY-MM-DD'), 'Rejected');

INSERT INTO LeaveRecord (Leave_ID, Emp_ID, Type, Start_Date, End_Date, Status) 
VALUES (seq_leave.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Zara Iqbal'), 'Annual', TO_DATE('2023-03-01','YYYY-MM-DD'), TO_DATE('2023-03-05','YYYY-MM-DD'), 'Approved');

INSERT INTO LeaveRecord (Leave_ID, Emp_ID, Type, Start_Date, End_Date, Status) 
VALUES (seq_leave.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Omar Farooq'), 'Casual', TO_DATE('2023-04-10','YYYY-MM-DD'), TO_DATE('2023-04-12','YYYY-MM-DD'), 'Pending');

INSERT INTO LeaveRecord (Leave_ID, Emp_ID, Type, Start_Date, End_Date, Status) 
VALUES (seq_leave.NEXTVAL, (SELECT Emp_ID FROM Employee WHERE Emp_Name='Hina Shah'), 'Medical', TO_DATE('2023-05-15','YYYY-MM-DD'), TO_DATE('2023-05-18','YYYY-MM-DD'), 'Approved');
COMMIT;


-- Insert initial salary history for all employees
INSERT INTO Salary_History (
    SH_ID,
    Job_ID,
    Salary_Date,
    Basic_Salary
)
SELECT 
    seq_salary_history.NEXTVAL,
    j.Job_ID,
    SYSDATE,
    j.Basic_Salary
FROM Job j;

COMMIT;


-----------------------------------------------------------
-- 🔄 UPDATE DEPARTMENT MANAGER_ID DYNAMICALLY
-----------------------------------------------------------
MERGE INTO Department d
USING (
    SELECT Dept_ID, MIN(Emp_ID) AS Manager_ID
    FROM Employee
    GROUP BY Dept_ID
) e
ON (d.Dept_ID = e.Dept_ID)
WHEN MATCHED THEN UPDATE
SET d.Manager_ID = e.Manager_ID;
COMMIT;
