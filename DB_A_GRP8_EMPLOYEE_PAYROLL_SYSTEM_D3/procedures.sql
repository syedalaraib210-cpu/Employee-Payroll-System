-----------------------------------------------------
-- PROCEDURE: Assign Manager to Department
-----------------------------------------------------
BEGIN
    EXECUTE IMMEDIATE 'DROP PROCEDURE Assign_Department_Manager';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4043 THEN RAISE; END IF; -- ignore if not exists
END;
/

CREATE OR REPLACE PROCEDURE Assign_Department_Manager(
    p_dept_id IN NUMBER,
    p_emp_id  IN NUMBER
) AS
    v_count_emp NUMBER;
    v_count_mgr NUMBER;
    v_emp_mgr NUMBER;
BEGIN
    -- Check if department exists
    SELECT COUNT(*) INTO v_count_mgr
    FROM Department
    WHERE Dept_ID = p_dept_id;

    IF v_count_mgr = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Department does not exist!');
    END IF;

    -- Check if employee exists
    SELECT COUNT(*) INTO v_count_emp
    FROM Employee
    WHERE Emp_ID = p_emp_id;

    IF v_count_emp = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Employee does not exist!');
    END IF;

    -- Check if department already has a manager
    SELECT COUNT(*) INTO v_count_mgr
    FROM Department
    WHERE Dept_ID = p_dept_id
      AND Manager_ID IS NOT NULL;

    IF v_count_mgr > 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Department already has a manager!');
    END IF;

    -- Check if employee is already manager of another department
    SELECT COUNT(*) INTO v_emp_mgr
    FROM Department
    WHERE Manager_ID = p_emp_id;

    IF v_emp_mgr > 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Employee is already managing another department!');
    END IF;

    -- Assign manager
    UPDATE Department
    SET Manager_ID = p_emp_id
    WHERE Dept_ID = p_dept_id;

    DBMS_OUTPUT.PUT_LINE('Manager assigned successfully.');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/



-----------------------------------------------------
-- PROCEDURE: Generate_Monthly_Payroll (new Payroll structure)
-----------------------------------------------------
BEGIN
    EXECUTE IMMEDIATE 'DROP PROCEDURE Generate_Monthly_Payroll';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4043 THEN RAISE; END IF;
END;
/ 

CREATE OR REPLACE PROCEDURE Generate_Monthly_Payroll AS
BEGIN
    -- Delete existing payrolls for current month
    DELETE FROM Payroll
    WHERE TRUNC(Pay_Date,'MM') = TRUNC(SYSDATE,'MM');

    -- Recalculate payroll using new Payroll structure
    INSERT INTO Payroll (
        Payroll_ID,
        Emp_ID,
        Job_ID,
        Basic_Salary,
        Allowance_Count,
        Total_Allowance,
        Deduction_Count,
        Total_Deduction,
        Net_Salary,
        Pay_Date
    )
    SELECT
        seq_payroll.NEXTVAL,
        e.Emp_ID,
        j.Job_ID,
        NVL(sh.Basic_Salary, j.Basic_Salary),
        NVL(ea.Allow_Count, 0),
        NVL(ea.Total_Allowance, 0),
        NVL(ed.Deduct_Count, 0),
        NVL(ed.Total_Deduction, 0),
        NVL(sh.Basic_Salary, j.Basic_Salary) + NVL(ea.Total_Allowance,0) - NVL(ed.Total_Deduction,0),
        TRUNC(SYSDATE,'MM')
    FROM Employee e
    JOIN Job j ON e.Job_ID = j.Job_ID
    LEFT JOIN (
        SELECT Job_ID, MAX(Basic_Salary) AS Basic_Salary
        FROM Salary_History
        GROUP BY Job_ID
    ) sh ON sh.Job_ID = j.Job_ID
    LEFT JOIN (
        SELECT Emp_ID, COUNT(*) AS Allow_Count, SUM(Amount) AS Total_Allowance
        FROM Employee_Allowance
        GROUP BY Emp_ID
    ) ea ON ea.Emp_ID = e.Emp_ID
    LEFT JOIN (
        SELECT Emp_ID, COUNT(*) AS Deduct_Count, SUM(Amount) AS Total_Deduction
        FROM Employee_Deduction
        GROUP BY Emp_ID
    ) ed ON ed.Emp_ID = e.Emp_ID;

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20020,'Error recalculating payroll!');
END;
/

-----------------------------------------------------
-- PROCEDURE: Add_Job_Role (unchanged logic)
-----------------------------------------------------
BEGIN
    EXECUTE IMMEDIATE 'DROP PROCEDURE Add_Job_Role';    
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4043 THEN RAISE; END IF;
END;
/ 

CREATE OR REPLACE PROCEDURE Add_Job_Role(
    p_emp_id IN NUMBER,
    p_job_id IN NUMBER
) AS
    v_count NUMBER;
BEGIN
    -- Check if employee already has a job assigned
    SELECT COUNT(*) INTO v_count
    FROM Employee
    WHERE Emp_ID = p_emp_id AND Job_ID IS NOT NULL;

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20030, 'Error: This employee already has a job assigned!');
    END IF;

    -- Assign the job
    UPDATE Employee
    SET Job_ID = p_job_id
    WHERE Emp_ID = p_emp_id;

    DBMS_OUTPUT.PUT_LINE('Job assigned successfully.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
