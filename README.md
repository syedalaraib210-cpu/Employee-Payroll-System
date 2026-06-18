# 🏢 Employee Payroll Management System

A comprehensive **Oracle Database** project implementing a fully functional 
Employee Payroll System with advanced PL/SQL programming.

## 👥 Team
- Syeda Laraib 
- Ayesha Arif
- Javeria Akram
- Ushna Ahsen

## 📌 Project Overview
This system manages organizational HR and financial operations including 
employee management, payroll automation, attendance tracking, and financial auditing.

## ✨ Core Features
- **Employee Management** — Track employee info, job roles, departments
- **Payroll Automation** — Auto-calculate monthly net pay dynamically
- **Salary History Auditing** — Historical record of all salary changes
- **Attendance & Leave Tracking** — Monitor presence and leave requests
- **Data Integrity** — Business rules enforced via triggers and constraints
- **Advanced Reporting** — Complex analytical queries with window functions & CTEs

## 🛠️ Tech Stack
- **Database:** Oracle Database
- **Language:** PL/SQL
- **Concepts:** DDL/DML, Stored Procedures, Triggers, Views, Indexes, Normalization (3NF)

## 📂 File Structure
| File | Description |
|------|-------------|
| `ddl_payroll_oraclefinal.sql` | Table creation and constraints |
| `dml_payroll_oracle.sql` | Data insertion and manipulation |
| `procedures.sql` | Stored procedures for payroll automation |
| `triggers.sql` | Database triggers for real-time integrity |
| `views_final.sql` | Reporting views |
| `indexes_final.sql` | Performance optimization indexes |
| `ComplexQueries_FinalVer.docx` | Advanced analytical queries |
| `Report.docx` | Complete technical report |
| `Testing_FinalV.docx` | Testing and validation documentation |

## 🗃️ Database Schema
- **JOB & DEPARTMENT** — Organizational structure lookup tables
- **EMPLOYEE** — Central entity linking jobs and departments
- **ALLOWANCE & DEDUCTION** — Monetary adjustment types
- **ATTENDANCE & LEAVE_RECORD** — Operational tracking tables
- **PAYROLL & SALARY_HISTORY** — Core financial and auditing tables

## 📊 Advanced Components
- Stored Procedures for automated payroll generation
- Triggers for real-time data integrity enforcement
- Complex queries using Window Functions and CTEs
- Full normalization proof up to 3NF
- ERD and Physical Data Model documentation

## 🚀 How to Run
1. Install Oracle Database or use Oracle Live SQL
2. Run `ddl_payroll_oraclefinal.sql` first to create tables
3. Run `dml_payroll_oracle.sql` to insert sample data
4. Run `procedures.sql`, `triggers.sql`, `views_final.sql`, `indexes_final.sql`
5. Use `ComplexQueries_FinalVer.docx` to test analytical queries
