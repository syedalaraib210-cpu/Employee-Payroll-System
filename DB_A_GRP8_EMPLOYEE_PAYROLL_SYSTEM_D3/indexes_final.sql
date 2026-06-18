------------------------------------------------------------
-- FINAL OPTIMIZED INDEXES & VIEWS FOR PAYROLL SYSTEM
-- Prepared for Deliverable: Indexes
------------------------------------------------------------

------------------------------------------------------------
--  INDEX #1: Optimize Allowance Lookup & Duplicate Check
-- Functional + composite index for monthly allowance queries
------------------------------------------------------------
CREATE INDEX idx_emp_allowance_month
ON Employee_Allowance (Emp_ID, TRUNC(Date_Assigned, 'MM'));

------------------------------------------------------------
--  INDEX #2: Optimize Deduction Lookup & Duplicate Check
-- Speeds up payroll generation + deduction triggers
------------------------------------------------------------
CREATE INDEX idx_emp_deduction_month
ON Employee_Deduction (Emp_ID, TRUNC(Date_Applicable, 'MM'));

