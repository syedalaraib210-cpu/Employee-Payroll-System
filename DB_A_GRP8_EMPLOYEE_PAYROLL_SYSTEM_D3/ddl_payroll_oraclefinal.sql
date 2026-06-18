-----------------------------------------------------
-- DROP TABLES SAFELY (IGNORES if table doesn't exist)
-----------------------------------------------------
-----------------------------------------------------
-- DROP TABLES SAFELY (IGNORES if table doesn't exist)
-----------------------------------------------------

BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE LeaveRecord CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Attendance CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Payroll CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Employee_Deduction CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Deduction CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Employee_Allowance CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Allowance CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Employee CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Job CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE != -942 THEN RAISE; END IF;
END;
/
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Salary_History CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Department CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

-----------------------------------------------------
-- TABLE CREATION WITH NAMED CONSTRAINTS
-----------------------------------------------------

-- Job Table
CREATE TABLE Job (
    Job_ID NUMBER 
        CONSTRAINT JOB_ID_PK PRIMARY KEY,
    Job_Title VARCHAR2(100) 
        CONSTRAINT JOB_TITLE_NN NOT NULL,
    Basic_Salary NUMBER(10,2)
        CONSTRAINT JOB_BASIC_SALARY_NN NOT NULL
        CONSTRAINT JOB_BASIC_SALARY_CHK CHECK (Basic_Salary >= 0)
);

-- Department Table
CREATE TABLE Department (
    Dept_ID NUMBER 
        CONSTRAINT DEPT_ID_PK PRIMARY KEY,
    Dept_Name VARCHAR2(100) 
        CONSTRAINT DEPT_NAME_NN NOT NULL
        CONSTRAINT DEPT_NAME_UQ UNIQUE,
    Manager_ID NUMBER
);

-- Employee Table
CREATE TABLE Employee (
    Emp_ID NUMBER 
        CONSTRAINT EMP_ID_PK PRIMARY KEY,
    Emp_Name VARCHAR2(100) 
        CONSTRAINT EMP_NAME_NN NOT NULL,
    Email VARCHAR2(100) 
        CONSTRAINT EMP_EMAIL_NN NOT NULL
        CONSTRAINT EMP_EMAIL_UQ UNIQUE
        CONSTRAINT EMP_EMAIL_CHK CHECK (Email LIKE '%@%'),
    Hire_Date DATE 
        CONSTRAINT EMP_HIRE_NN NOT NULL,
    Dept_ID NUMBER 
        CONSTRAINT EMP_DEPT_NN NOT NULL,
    Job_ID NUMBER 
        CONSTRAINT EMP_JOB_NN NOT NULL,
    CONSTRAINT EMP_DEPT_FK FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID),
    CONSTRAINT EMP_JOB_FK FOREIGN KEY (Job_ID) REFERENCES Job(Job_ID)
);


-- Allowance Table
CREATE TABLE Allowance (
    Allow_ID NUMBER 
        CONSTRAINT ALLOW_ID_PK PRIMARY KEY,
    Allow_Type VARCHAR2(50) 
        CONSTRAINT ALLOW_TYPE_NN NOT NULL,
    Description VARCHAR2(200)
);

--  Deduction Table
CREATE TABLE Deduction (
    Deduct_ID NUMBER PRIMARY KEY,
    Deduct_Type VARCHAR2(50) NOT NULL,
    Description VARCHAR2(200)
);
-- Employee_Allowance (M:M)

CREATE TABLE Employee_Allowance (
    EA_ID NUMBER PRIMARY KEY,
    Emp_ID NUMBER NOT NULL,
    Allow_ID NUMBER NOT NULL,
    Amount NUMBER(10,2) CHECK (Amount >= 0),
    Date_Assigned DATE DEFAULT SYSDATE NOT NULL,
    CONSTRAINT EA_EMP_FK FOREIGN KEY (Emp_ID) REFERENCES Employee(Emp_ID) ON DELETE CASCADE,
    CONSTRAINT EA_ALLOW_FK FOREIGN KEY (Allow_ID) REFERENCES Allowance(Allow_ID)
);
--Employee_Deduction (M:M)

CREATE TABLE Employee_Deduction (
    ED_ID NUMBER PRIMARY KEY,
    Emp_ID NUMBER NOT NULL,
    Deduct_ID NUMBER NOT NULL,
    Amount NUMBER(10,2) CHECK (Amount >= 0),
    Date_Applicable DATE DEFAULT SYSDATE NOT NULL,
    CONSTRAINT ED_EMP_FK FOREIGN KEY (Emp_ID) REFERENCES Employee(Emp_ID) ON DELETE CASCADE,
    CONSTRAINT ED_DEDUCT_FK FOREIGN KEY (Deduct_ID) REFERENCES Deduction(Deduct_ID)
);




-- Payroll Table
CREATE TABLE Payroll (
    Payroll_ID       NUMBER PRIMARY KEY,
    Emp_ID           NUMBER NOT NULL,
    Job_ID           NUMBER NOT NULL,
    
    Basic_Salary     NUMBER(10,2) NOT NULL,
    
    Allowance_Count  NUMBER DEFAULT 0 CHECK (Allowance_Count >= 0),
    Total_Allowance  NUMBER(10,2) DEFAULT 0 CHECK (Total_Allowance >= 0),
    
    Deduction_Count  NUMBER DEFAULT 0 CHECK (Deduction_Count >= 0),
    Total_Deduction  NUMBER(10,2) DEFAULT 0 CHECK (Total_Deduction >= 0),
    
    Net_Salary       NUMBER(10,2) NOT NULL CHECK (Net_Salary >= 0),
    Pay_Date         DATE DEFAULT SYSDATE NOT NULL,
    
    CONSTRAINT PAY_EMP_FK FOREIGN KEY (Emp_ID) REFERENCES Employee(Emp_ID),
    CONSTRAINT PAY_JOB_FK FOREIGN KEY (Job_ID) REFERENCES Job(Job_ID)
);


-----------------------------------------------------
            --table salary history
-----------------------------------------------------   

CREATE TABLE Salary_History (
    SH_ID NUMBER PRIMARY KEY,
    Job_ID NUMBER NOT NULL,
    Salary_Date DATE NOT NULL,
    Basic_Salary NUMBER(10,2) NOT NULL,
   
    
    CONSTRAINT fk_sh_job 
        FOREIGN KEY (Job_ID) REFERENCES Job(Job_ID)
);


-- Attendance Table
CREATE TABLE Attendance (
    Att_ID NUMBER 
        CONSTRAINT ATT_ID_PK PRIMARY KEY,
    Emp_ID NUMBER 
        CONSTRAINT ATT_EMP_ID_NN NOT NULL,
    Att_Date DATE 
        CONSTRAINT ATT_DATE_NN NOT NULL,
    Status VARCHAR2(20) 
        CONSTRAINT ATT_STATUS_NN NOT NULL
        CONSTRAINT ATT_STATUS_CHK CHECK (Status IN ('Present','Absent','Leave')),
    CONSTRAINT ATT_EMP_FK FOREIGN KEY (Emp_ID) REFERENCES Employee(Emp_ID)
);
--LeaveRecord Table
CREATE TABLE LeaveRecord (
    Leave_ID NUMBER PRIMARY KEY,
    Emp_ID NUMBER NOT NULL,
    Type VARCHAR2(50) NOT NULL CHECK (Type IN ('Medical','Annual','Casual','Unpaid','Maternity')),
    Start_Date DATE NOT NULL,
    End_Date DATE NOT NULL,
    Status VARCHAR2(20) CHECK (Status IN ('Approved','Pending','Rejected')),
    CONSTRAINT LEAVE_EMP_FK FOREIGN KEY (Emp_ID) REFERENCES Employee(Emp_ID),
    CONSTRAINT LEAVE_DATES_CHK CHECK (End_Date >= Start_Date)
);


-- SEQUENCES
-----------------------------------------------------
DROP SEQUENCE seq_job; 
      CREATE SEQUENCE seq_job START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
DROP SEQUENCE seq_department;
CREATE SEQUENCE seq_department START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
DROP SEQUENCE seq_employee; 
 CREATE SEQUENCE seq_employee START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
DROP SEQUENCE seq_allowance;
 CREATE SEQUENCE seq_allowance START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
DROP SEQUENCE seq_deduction;
CREATE SEQUENCE seq_deduction START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
DROP SEQUENCE seq_emp_allow;
CREATE SEQUENCE seq_emp_allow START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
DROP SEQUENCE seq_emp_deduct;
CREATE SEQUENCE seq_emp_deduct START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
DROP SEQUENCE seq_payroll; 
 CREATE SEQUENCE seq_payroll START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
DROP SEQUENCE seq_attendance;
CREATE SEQUENCE seq_attendance START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
DROP SEQUENCE seq_leave;   
 CREATE SEQUENCE seq_leave START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
 DROP SEQUENCE seq_salary_history;
 CREATE SEQUENCE seq_salary_history
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;