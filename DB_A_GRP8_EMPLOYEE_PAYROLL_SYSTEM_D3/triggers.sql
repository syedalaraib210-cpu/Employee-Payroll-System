

-----------------------------------------------------
-- Trigger: Salary Update -> Salary_History
-----------------------------------------------------
BEGIN
    EXECUTE IMMEDIATE 'DROP TRIGGER trg_update_salary_history';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4080 THEN RAISE; END IF; -- ignore if doesn't exist
END;
/ 

CREATE OR REPLACE TRIGGER trg_update_salary_history
AFTER UPDATE OF Basic_Salary ON Job
FOR EACH ROW
DECLARE
    v_last_salary NUMBER;
BEGIN
    -- Get the last salary for this job from Salary_History
    SELECT MAX(Basic_Salary)
    INTO v_last_salary
    FROM Salary_History
    WHERE Job_ID = :NEW.Job_ID;

    -- Check if the new salary is the same as the last one
    IF v_last_salary IS NOT NULL AND v_last_salary = :NEW.Basic_Salary THEN
        RAISE_APPLICATION_ERROR(-20020, 'Salary is the same as previous entry. No update needed.');
    END IF;

    -- Insert new salary history
    INSERT INTO Salary_History (
        SH_ID,
        Job_ID,
        Salary_Date,
        Basic_Salary
    )
    VALUES (
        seq_salary_history.NEXTVAL,
        :NEW.Job_ID,
        SYSDATE,
        :NEW.Basic_Salary
    );

    -- Optional: Update payroll for all employees in this job
    UPDATE Payroll p
    SET p.Basic_Salary = :NEW.Basic_Salary,
        p.Net_Salary = :NEW.Basic_Salary + NVL(p.Total_Allowance,0) - NVL(p.Total_Deduction,0)
    WHERE p.Job_ID = :NEW.Job_ID;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20010, 'Error inserting Salary History or updating Payroll!');
END;
/

-----------------------------------------------------
-- Trigger: Leave Overlap
-----------------------------------------------------
BEGIN
    EXECUTE IMMEDIATE 'DROP TRIGGER trg_leave_overlap';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4080 THEN RAISE; END IF;
END;
/ 

CREATE OR REPLACE TRIGGER trg_leave_overlap
BEFORE INSERT OR UPDATE ON LeaveRecord
FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM LeaveRecord
    WHERE Emp_ID = :NEW.Emp_ID
      AND Leave_ID != NVL(:NEW.Leave_ID, 0)
      AND :NEW.Start_Date <= End_Date
      AND :NEW.End_Date >= Start_Date;

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20010, 'Employee already has overlapping leave.');
    END IF;
END;
/

-----------------------------------------------------
-- Trigger: Allowance Duplication
-----------------------------------------------------
BEGIN
    EXECUTE IMMEDIATE 'DROP TRIGGER trg_allowance_duplicate';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4080 THEN RAISE; END IF;
END;
/ 

CREATE OR REPLACE TRIGGER trg_allowance_duplicate
BEFORE INSERT ON Employee_Allowance
FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM Employee_Allowance ea
    JOIN Allowance a ON ea.Allow_ID = a.Allow_ID
    WHERE ea.Emp_ID = :NEW.Emp_ID
      AND a.Allow_Type = (SELECT Allow_Type FROM Allowance WHERE Allow_ID = :NEW.Allow_ID)
      AND TRUNC(ea.Date_Assigned, 'MM') = TRUNC(:NEW.Date_Assigned, 'MM');

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20020, 'Allowance of this type already assigned this month.');
    END IF;

    -- Optional: Update payroll totals
    UPDATE Payroll p
    SET p.Allowance_Count = NVL(p.Allowance_Count,0) + 1,
        p.Total_Allowance = NVL(p.Total_Allowance,0) + :NEW.Amount,
        p.Net_Salary = NVL(p.Basic_Salary,0) + NVL(p.Total_Allowance,0) - NVL(p.Total_Deduction,0)
    WHERE p.Emp_ID = :NEW.Emp_ID
      AND TRUNC(p.Pay_Date,'MM') = TRUNC(:NEW.Date_Assigned,'MM');

END;
/

-----------------------------------------------------
-- Trigger: Deduction Duplication
-----------------------------------------------------
BEGIN
    EXECUTE IMMEDIATE 'DROP TRIGGER trg_deduction_duplicate';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4080 THEN RAISE; END IF;
END;
/ 

CREATE OR REPLACE TRIGGER trg_deduction_duplicate
BEFORE INSERT ON Employee_Deduction
FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM Employee_Deduction ed
    JOIN Deduction d ON ed.Deduct_ID = d.Deduct_ID
    WHERE ed.Emp_ID = :NEW.Emp_ID
      AND d.Deduct_Type = (SELECT Deduct_Type FROM Deduction WHERE Deduct_ID = :NEW.Deduct_ID)
      AND TRUNC(ed.Date_Applicable, 'MM') = TRUNC(:NEW.Date_Applicable, 'MM');

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20030, 'Deduction of this type already assigned this month.');
    END IF;

    -- Optional: Update payroll totals
    UPDATE Payroll p
    SET p.Deduction_Count = NVL(p.Deduction_Count,0) + 1,
        p.Total_Deduction = NVL(p.Total_Deduction,0) + :NEW.Amount,
        p.Net_Salary = NVL(p.Basic_Salary,0) + NVL(p.Total_Allowance,0) - NVL(p.Total_Deduction,0)
    WHERE p.Emp_ID = :NEW.Emp_ID
      AND TRUNC(p.Pay_Date,'MM') = TRUNC(:NEW.Date_Applicable,'MM');

END;
/
