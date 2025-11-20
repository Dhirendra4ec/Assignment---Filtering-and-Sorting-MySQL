use pw;

## Create the dummy sample table in MySQL Workbench using CREATE FUNCTION-

Create table Employees (
EmpID int primary key,
EmpName char(50),
Department varchar(50),
City char(50),
Salary int,
HireDate date 
);

insert into Employees (EmpID, EmpName, Department, City, Salary, HireDate) values 
(101, "Rahul Mehta", "Sales", "Delhi", 55000, "2020-04-12"),
(102, "Priya Sharam", "HR", "Mumbai", 62000, "2019-09-25"),
(103, "Aman Singh", "IT", "Begaluru", 72000, "2021-03-10"),
(104, "Neha Patel", "Sales", "Delhi", 48000, "2022-01-14"),
(105, "Karan Jhosi", "Marketing", "Pune", 45000, "2018-07-22"),
(106, "Divya Nair", "IT", "Chennai", 81000, "2019-12-11"),
(107, "Raj Kumar", "HR", "Delhi", 60000, "2020-05-28"),
(108, "Simran Kaur", "Finance", "Mumbai", 58000, "2021-08-03"),
(109, "Arjun Reddy", "IT", "Hydrabad", 70000, "2022-02-18"),
(110, "Anjali Das", "Sales", "Kolkata", 51000, "2023-01-15");

select * from Employees;

## Question 1 : Show employees working in either the ‘IT’ or ‘HR’ departments?
## Answer :

select EmpName, Department from Employees where Department in ('IT','HR');

select EmpName, Department from Employees where Department ='IT' or Department = 'HR';

## Question 2 : Retrieve employees whose department is in ‘Sales’, ‘IT’, or ‘Finance’?
## Answer :

select EmpName, Department from Employees where Department in ('Sales','IT','Finance');

## Question 3 : Display employees whose salary is between ₹50,000 and ₹70,000.
## Answer : 

select EmpName, Salary from Employees where salary between 50000 and 70000 order by salary asc;

## Question 4 : List employees whose names start with the letter ‘A’.
## Answer : 

select EmpName from Employees where EmpName like 'A%';

## Question 5 : Find employees whose names contain the substring ‘an’.
## Answer :

select EmpName from Employees where EmpName like '%an%';

## Question 6 : Show employees who are from ‘Delhi’ or ‘Mumbai’ and earn more than ₹55,000.
## Answer : 

select EmpName, City, Salary from Employees where city in('Delhi','Mumbai') having salary > '55000' order by salary asc;

## Question 7 : Display all employees except those from the ‘HR’ department.
## Answer :

select EmpName, Department from Employees where Department not in ('HR') order by Department asc;

## Question 8 : Get all employees hired between 2019 and 2022, ordered by HireDate (oldest first). 	
## Answer : 

select EmpName, HireDate from Employees where year(HireDate) between '2019' and '2022' order by HireDate asc;


