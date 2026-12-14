SET SQL_SAFE_UPDATES = 0;

Create Database Test_1;
Use Test_1;

Create Table Employees(
Empid Int,
EmpName Varchar(50),
Department varchar(30),
Salary Decimal(10,2)
);
Insert into Employees(Empid,EmpName,Department,Salary)
Values
(101,'John','IT',45000),
(102,'Mary','HR',35000),
(103,'David','Finance',55000),
(104,'Sam','IT',40000),
(105,'Priya','HR',38000)
;

Create table Student(
Student_ID int,
Student_Name Varchar(50),
Course Varchar(50)
);

Insert into student (Student_Id, Student_Name,Course)
values 
(1, 'Rahul', 'S.Q.L'),
(2, 'Priya', 'Python'),
(3, 'Arun', 'Power_BI'),
(4, 'Sneha', 'Java'),
(5, 'Karthik', 'S.Q.L');

Create table Product(
Product_ID int,
Product_Name Varchar(50),
Price INT
);

Insert into Product(Product_ID, Product_Name, Price)
Values 
(101,'Laptop',60000),
(102,'Mouse',800),
(103,'Keyboard',1200),
(104,'Monitor',15000),
(105,'Printer',9000);

Create Table Patient(
Patient_ID INT,
Patient_Name Varchar(50),
Disease Varchar(50)
);

Insert into Patient(Patient_ID, Patient_Name,Disease)
Values 
(1,'Ramesh','Fever'),
(2,'Suresh','Cold'),
(3,'Anitha','Diabetes'),
(4,'Meena','Asthma'),
(5,'Kumar','Typhoid');

Create Table School_Management_System(
StudentID int,
StudentName Varchar(50),
EventName Varchar(15)
);

Insert into School_Management_System(StudentID, StudentName, EventName)
Values
(1,'Rahul','Dance'),
(2,'Priya','Singing'),
(3,'Arun','Drawing'),
(4,'Sneha','Quiz'),
(5,'Karthik','Drama');

Create Table Company_Database(
Emp_id INT,
Emp_name varchar(30),
salary INT
);

Insert into Company_database(Emp_id,Emp_name, Salary)
values 
(101,'John',45000),
(102,'Mary',35000),
(103,'David',50000),
(104,'Sam',42000),
(105,'Priya',39000);

Create Table Banking_system(
Account_No INT,
Customer_name varchar(50),
Balance int
);

Insert into Banking_system(Account_No, Customer_name, Balance)
Values
(1001,'John',50000),
(1002,'Mary',30000),
(1003,'David',70000),
(1004,'Sam',45000),
(1005,'Priya',60000);

Create Table Library_management_system(
Book_ID INT,
Book_Name Varchar(50),
Author Varchar(50)
);

Insert into Library_management_system(Book_id, Book_Name, Author)
Values 
(1,'SQL Basics','James'),
(2,'Python Guide','Robert'),
(3,'Java Programming','John'),
(4,'Power BI','David'),
(5,'Data Science','Peter');

Create Table Company_Security(
Emp_id INT,
Emp_Name Varchar(50),
Department varchar(50),
Salary int);

Insert into Company_Security(Emp_id, Emp_Name, Department,Salary)
Values
(101,'John','IT',45000),
(102,'Mary','HR',35000),
(103,'David','Finance',50000),
(104,'Sam','IT',42000),
(105,'Priya','HR',38000);

Create Table Customer_Details_2026(
Customer_id INT,
Customer_Name Varchar(50),
City varchar(20));

Insert into Customer_Details_2026(Customer_id, Customer_Name, City)
Values
(1,'John','Chennai'),
(2,'Mary','Bangalore'),
(3,'David','Hyderabad'),
(4,'Sam','Coimbatore'),
(5,'Priya','Madurai');


/*Practicing Query Practicing Query Practicing Query Practicing Query Practicing Query 
Practicing Query Practicing Query Practicing Query Practicing Query Practicing Query 
Practicing Query Practicing Query Practicing Query Practicing Query Practicing Query 
Practicing Query Practicing Query Practicing Query Practicing Query Practicing Query */

Select * from Employees;

Alter Table Student
Add EMail Varchar(50);

update Product
set Price = 1500
where Product_ID = 103;

delete from patient
where patient_id = 2;

truncate table school_management_system;

Rename Table company_database to staff_details;

update Banking_system 
Set Balance = 35000
where Account_No = 1002;

select * from library_management_system;

Delete from library_management_system
where book_id = 3;

rollback;

Drop table customer_details_2026;
