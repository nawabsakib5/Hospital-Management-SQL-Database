# 🏥 Hospital Management System (HMS) - Database Schema

A robust, relational database architecture designed to manage core hospital operations, including patient registration, staff management, diagnostic reporting, and billing processes.

## 🚀 Key Features

* **Comprehensive Data Model**: Includes 10+ interconnected tables managing everything from employee designations to patient blood groups.
* **Data Integrity**: Uses primary and foreign key constraints to ensure consistent relationships between patients, doctors, and medical records.
* **Operational Tracking**: Implements `IDENTITY` for automated ID generation and `DEFAULT GETDATE()` to track transaction times for reports and invoices.
* **Advanced Reporting**: Features a pre-configured View (`vwPatientsDetails`) that joins multiple tables to provide a "one-stop" diagnostic report.

## 📊 Database Schema

The system is organized into several functional areas:
* **HR Management**: `Departments`, `Designations`, and `Employees`.
* **Patient Records**: `Patients` and `BloodGroups`.
* **Clinical Operations**: `Appointments`, `DiagnosticTests`, and `TestReports`.
* **Inventory & Finance**: `Categories`, `Products`, `InventoryTransactions`, and `Invoices`.

## 🛠️ Technical Details

* **Language**: T-SQL (Microsoft SQL Server).
* **Optimization**: Tables are normalized to reduce redundancy and ensure efficient querying.
* **Sample Data**: Includes a DML script with 20+ records for each table to simulate a live hospital environment.

## 🚀 Getting Started

1.  **Environment**: Ensure you have SQL Server and SSMS (SQL Server Management Studio) installed.
2.  **Schema Setup**: Execute `HospitalManagementDb.sql` to create the database and its structures.
3.  **Data Population**: Execute `Hospital Management System DML.sql` to insert sample patients, doctors, and reports.
4.  **Verification**: Run the following command to view consolidated patient reports:
    ```sql
    SELECT * FROM vwPatientsDetails;
    ```

---
*Developed by Md. Sakib Howlader (Nawab Sakib)*
