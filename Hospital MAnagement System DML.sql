USE HospitalManagementDb;
GO

-------------------------------------------------------
-- ১. মাস্টার টেবিল ডাটা (মিনিমাম ২০টি)
-------------------------------------------------------

INSERT INTO Designations (DesignationName) VALUES 
('Medical Officer'), ('Senior Consultant'), ('Surgeon'), ('Head of Dept'), ('Nurse'), 
('Lab Technician'), ('Pathologist'), ('Radiologist'), ('Physiotherapist'), ('Pharmacist'), 
('Cardiologist'), ('Neurologist'), ('Pediatrician'), ('Gynecologist'), ('Dermatologist'), 
('Psychiatrist'), ('Anesthesiologist'), ('Orthopedic Surgeon'), ('Accountant'), ('IT Support');

-- Departments (১০টি - এগুলো ডুপ্লিকেট হয়ে ২০ জন এমপ্লয়িতে ভাগ হবে)
INSERT INTO Departments (DepartmentName) VALUES 
('Cardiology'), ('Neurology'), ('Orthopedics'), ('Pediatrics'), ('Gynecology'), 
('Radiology'), ('Pathology'), ('Pharmacy'), ('Emergency'), ('Outpatient');

-- BloodGroups
INSERT INTO BloodGroups (BloodGroup) VALUES ('A+'), ('A-'), ('B+'), ('B-'), ('O+'), ('O-'), ('AB+'), ('AB-');


INSERT INTO Employees (FullName, DepartmentID, DesignationId, Role, Phone, Email, Salary, JoiningDate) VALUES 
('Dr. Sakib', 1, 1, 'Doctor', '0171', 'sakib@h.com', 80000, '2023-01-01'),
('Dr. Rakib', 2, 2, 'Doctor', '0172', 'rakib@h.com', 85000, '2023-02-01'),
('Dr. Niloy', 3, 3, 'Doctor', '0173', 'niloy@h.com', 90000, '2023-03-01'),
('Dr. Sumon', 4, 4, 'Doctor', '0174', 'sumon@h.com', 95000, '2023-04-01'),
('Nurse Akter', 5, 5, 'Staff', '0175', 'akter@h.com', 30000, '2023-05-01'),
('Technician Joy', 6, 6, 'Staff', '0176', 'joy@h.com', 25000, '2023-06-01'),
('Dr. Mim', 7, 7, 'Doctor', '0177', 'mim@h.com', 82000, '2023-07-01'),
('Dr. Tanvir', 8, 8, 'Doctor', '0178', 'tanvir@h.com', 88000, '2023-08-01'),
('Dr. Sathi', 9, 11, 'Doctor', '0179', 'sathi@h.com', 92000, '2023-09-01'),
('Dr. Pavel', 10, 12, 'Doctor', '0181', 'pavel@h.com', 87000, '2023-10-01'),
('Nurse Lima', 5, 5, 'Staff', '0182', 'lima@h.com', 31000, '2023-11-01'),
('Dr. Arif', 1, 1, 'Doctor', '0183', 'arif@h.com', 83000, '2023-12-01'),
('Dr. Bappy', 2, 2, 'Doctor', '0184', 'bappy@h.com', 86000, '2024-01-01'),
('Dr. Farhana', 3, 3, 'Doctor', '0185', 'farhana@h.com', 91000, '2024-02-01'),
('Dr. Kabir', 4, 4, 'Doctor', '0186', 'kabir@h.com', 94000, '2024-03-01'),
('Nurse Keya', 5, 8, 'Staff', '0187', 'keya@h.com', 32000, '2024-04-01'),
('Technician Raj', 6, 6, 'Staff', '0188', 'raj@h.com', 26000, '2024-05-01'),
('Dr. Shohel', 7, 13, 'Doctor', '0189', 'shohel@h.com', 84000, '2024-06-01'),
('Dr. Laboni', 8, 14, 'Doctor', '0191', 'laboni@h.com', 89000, '2024-07-01'),
('IT Shuvo', 9, 20, 'Staff', '0192', 'shuvo@h.com', 40000, '2024-08-01');


INSERT INTO Patients (PatientName, Age, Gender, BloodGroupId, Address, EmergencyContact) VALUES 
('Kamal', 40, 'Male', 1, 'Dhaka', '011'), ('Jamal', 35, 'Male', 2, 'Barishal', '012'),
('Sonia', 25, 'Female', 3, 'Khulna', '013'), ('Rina', 30, 'Female', 4, 'Sylhet', '014'),
('Rahim', 50, 'Male', 5, 'Rajshahi', '015'), ('Karim', 22, 'Male', 6, 'Bogura', '016'),
('Mita', 28, 'Female', 7, 'Comilla', '017'), ('Pita', 45, 'Female', 8, 'Noakhali', '018'),
('Hasan', 60, 'Male', 1, 'Gazipur', '019'), ('Abir', 18, 'Male', 2, 'Savar', '020'),
('Nasrin', 32, 'Female', 3, 'Badda', '021'), ('Tania', 27, 'Female', 4, 'Uttara', '022'),
('Sujon', 38, 'Male', 5, 'Gulshan', '023'), ('Bijoy', 42, 'Male', 6, 'Banani', '024'),
('Lipa', 20, 'Female', 7, 'Mirpur', '025'), ('Rupa', 23, 'Female', 8, 'Mohammadpur', '026'),
('Zakir', 55, 'Male', 1, 'Tongi', '027'), ('Bakir', 48, 'Male', 2, 'Feni', '028'),
('Joya', 33, 'Female', 3, 'Chattogram', '029'), ('Maya', 29, 'Female', 4, 'Rangpur', '030');


INSERT INTO DiagnosticTests (TestName, TestType, Cost) VALUES 
('CBC', 'Blood', 400), ('X-Ray Chest', 'Radiology', 1000), ('Urine RE', 'Urine', 300),
('Blood Sugar', 'Blood', 200), ('ECG', 'Cardiac', 500), ('MRI Brain', 'Radiology', 8000),
('CT Scan', 'Radiology', 5000), ('Lipid Profile', 'Blood', 1200), ('Liver Function', 'Blood', 1500),
('Kidney Function', 'Blood', 1400), ('Ultrasonography', 'Imaging', 2000), ('Endoscopy', 'Imaging', 3500),
('Thyroid Test', 'Hormone', 1100), ('Vitamin D', 'Blood', 2500), ('HBsAg', 'Serology', 600),
('Blood Grouping', 'Blood', 150), ('Dengue NS1', 'Serology', 800), ('Troponin I', 'Cardiac', 1800),
('HbA1c', 'Blood', 900), ('Biopsy', 'Pathology', 4500);


INSERT INTO TestReports (PatientId, TestId, Result, ReportStatus, DoctorId, ReportDatem) VALUES 
(1, 1, 'Normal', 'Final', 1, GETDATE()), (2, 2, 'Normal', 'Final', 2, GETDATE()),
(3, 3, 'Normal', 'Final', 3, GETDATE()), (4, 4, 'High', 'Final', 4, GETDATE()),
(5, 5, 'Normal', 'Final', 7, GETDATE()), (6, 6, 'Clear', 'Final', 8, GETDATE()),
(7, 7, 'Normal', 'Final', 9, GETDATE()), (8, 8, 'Abnormal', 'Final', 10, GETDATE()),
(9, 9, 'Normal', 'Final', 12, GETDATE()), (10, 10, 'Normal', 'Final', 13, GETDATE()),
(11, 11, 'Normal', 'Final', 14, GETDATE()), (12, 12, 'Clear', 'Final', 15, GETDATE()),
(13, 13, 'Normal', 'Final', 18, GETDATE()), (14, 14, 'Low', 'Final', 19, GETDATE()),
(15, 15, 'Negative', 'Final', 1, GETDATE()), (16, 16, 'A Positive', 'Final', 2, GETDATE()),
(17, 17, 'Positive', 'Final', 3, GETDATE()), (18, 18, 'Normal', 'Final', 4, GETDATE()),
(19, 19, 'Controlled', 'Final', 7, GETDATE()), (20, 20, 'Pending', 'Draft', 8, GETDATE());
GO

-------------------------------------------------------

-------------------------------------------------------
SELECT * FROM vwPatientsDetails;