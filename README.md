# 🏥 SQL Database Portfolio: Hospital Management & Job Vault

Welcome to my SQL database portfolio! This repository contains comprehensive database schemas designed for real-world scenarios, focusing on data integrity, relational mapping, and complex reporting.

## 📁 Projects Overview

### 1. Hospital Management System (HMS)
A complete relational database to manage hospital operations, including patient care, staff management, and diagnostics.
* **Key Tables:** Patients, Employees, Departments, Appointments, DiagnosticTests, TestReports, and Invoices.
* **Key Features:**
    * **Data Consistency:** Uses Primary and Foreign keys to link medical records with patients and doctors.
    * **Reporting:** Includes a custom SQL View (`vwPatientsDetails`) that combines diagnostic results with billing and doctor information.
    * **Automation:** Implements `IDENTITY` for auto-incrementing IDs and `DEFAULT GETDATE()` for transaction tracking.

### 2. Job Vault Database
A specialized schema designed to manage company information, professional contacts, and job-related metadata.
* **Key Tables:** Company, CompanyAddress, CompanyContact, and Jobs.
* **Key Features:**
    * **Normalization:** High-level normalization ensures data like company addresses and contacts are stored efficiently without redundancy.
    * **Professional Tracking:** Built to store social links (LinkedIn), registration numbers, and employee counts for corporate tracking.

---

## 🛠️ Tech Stack & Features
* **Language:** T-SQL (Microsoft SQL Server)
* **Architecture:** Relational Database Management System (RDBMS)
* **Integrity:** Constraints, Null/Not Null rules, and Unique indexes.
* **Scalability:** Designed to be easily integrated with backend frameworks like **Django**.

## 📊 Database Schema Highlights
 *(Optional: Add an image link here if you generate one later)*

### Example View: Patient Report
```sql
SELECT * FROM vwPatientsDetails;
