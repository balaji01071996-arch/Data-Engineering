create database Temp;
drop database Temp;
Drop table Employee;
use Temp;
CREATE TABLE Employee ( EmpID INT PRIMARY KEY AUTO_INCREMENT, 
Employee_Name VARCHAR(50), Email_ID VARCHAR(100), Department VARCHAR(50), Salary INT );
INSERT INTO Employee (Employee_Name, Email_ID, Department, Salary ) 
VALUES ('Ravi', 'ravi@gmail.com', 'IT',45000), ('Kumar', 'kumar@gmail.com', 'HR', 40000), 
('Suresh', 'suresh@gmail.com', 'Finance', 50000), ('Priya', 'priya@gmail.com', 'IT', 55000), 
('Anitha', 'anitha@gmail.com', 'HR', 42000), ('Ravi Kumar', 'ravi@gmail.com', 'IT', 46000),
('Vijay', 'vijay@gmail.com', 'Sales', 48000), ('Meena', 'meena@gmail.com', 'Finance', 52000), 
('Ravi K', 'ravi@gmail.com', 'IT', 47000), ('Arun', 'arun@gmail.com', 'Sales', 43000),
('Karthik', 'karthik@gmail.com', 'IT', 51000);

select * from employee;

Select Email_id, Count(*) from Employee
group by Email_id
Having count(*) >1;

Select * from employee e1 join employee as de on e1.email_id = de.email_id AND e1.EmpID > de.EmpID;