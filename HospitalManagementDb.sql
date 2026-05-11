Create database HospitalManagementDb
GO 
Use  HospitalManagementDb
go

Create table Designations
(
	DesignationId Int primary key Identity(1,1),
	DesignationName Nvarchar(100) not null,

);

Insert Into Designations Values('Doctor of Osteopathic Medicine')

Create table Departments
(

	DepartmentiD Int primary key Identity(1,1),
	DepartmentName Nvarchar(50) not null
);

Insert Into Departments Values('Hr')
Insert Into Departments Values('Doctor')
Insert Into Departments Values('Marketing')
Insert Into Departments Values('Nursing')
Insert Into Departments Values('lab')

Go 
Create table  Employees
(	
	EmployeeId Int primary key identity(1,1),
	FullName NVarchar(100) not null,
	DepartmentID Int 
	Foreign Key References Departments(	DepartmentiD),
	DesignationId  Int 
	Foreign Key References Designations(DesignationId),
	Role Varchar(50),
	Phone Varchar(25) not null,
	Email Varchar(25),
	Salary Decimal(18,2),
	JoiningDate Date

);
Create table Patients
(
	PatientID Int primary key Identity(1,1),
	PatientName Nvarchar(100) not null,
	Age Int,
	Gender Varchar(25) ,
	BloodGroupId Int 
	Foreign Key References BloodGroups(BloodGroupId),
	Address TEXT,
	EmergencyContact Varchar(50)
);
Go
Create table BloodGroups
(
	BloodGroupId int primary key Identity(1,1),
	BloodGroup Varchar(10)

);
GO

CREATE TABLE Appointment (
    AppointmentID int primary key identity(1,1),
    PatientID int foreign key references Patients(PatientID),
    EmployeeID int foreign key references Employees(EmployeeId),
    AppointmentDate datetime,
    Status varchar(50) not null,
    ConsultationFee decimal(10,2) not null
);
go

Create table Categories
(
	CategoryId Int primary key Identity(1,1),
	CategoryName Varchar(100) not null
);
go

create table Products

	(
	ProductId Int primary key Identity(1,1),

	ProductName varchar(100) not null,
	CategoryId Int Foreign key  References Categories(CategoryId),
	Price Decimal(18,2),
	ProductImage Varchar(max),
	StockQuantity Int Default 0,
	ExpiryDate Date

);
Go 

Create table InventoryTransactions
(
	TransactionId Int primary key Identity(1,1),
	PatientId int Foreign key References Patients(PatientiD),
	TransactionType Varchar(30),
	Quentity int,
	TransactionDate Datetime Default Getdate(),
	HandleBy int Foreign key References Employees(EmployeeId)

);
Go
Create table DiagnosticTests
(	
  TestId Int primary key Identity(1,1),
  TestName Varchar(200) not null,
  TestType Varchar(100) not null,
  Cost Decimal(10,2)

);
Create table TestReports
(
	ReportID iNT PRIMARY KEY IDENTITY(1,1)	,
	
	PatientId int Foreign key References Patients(PatientiD),
	
	TestId  int Foreign key References DiagnosticTests(TestId ),
	RESULT TEXT,
	ReportStatus Varchar(50) ,
	DoctorId  int Foreign key References Employees(EmployeeId),
	ReportDatem Datetime Default GETDATE()
);
GO
Create table Invoices
(
	InvoiceId int primary key Identity(1,1),
	PatientId int Foreign key References Patients(PatientiD),
	TotalAmount Decimal(18,2),
	Discount Decimal(18,2),
	PaidAmount Decimal(18,2),
	PaymentStatus Varchar(30) ,
	PaymentMethod Varchar(50),
	InvoicesDate DATETIME DEFAULT GETDATE()


); 
go

DROP TABLE IF EXISTS Invoices;
DROP TABLE IF EXISTS TestReports; 
DROP TABLE IF EXISTS DiagnosticTests;
DROP TABLE IF EXISTS InventoryTransactions;
GO

