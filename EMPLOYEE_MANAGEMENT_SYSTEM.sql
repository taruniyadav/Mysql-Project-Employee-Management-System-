#PROJECTTT

-- database employee management system
create database EMS;
use EMS;

-- table department
CREATE TABLE Department
(
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(30),
    Location VARCHAR(30)
);

INSERT INTO Department VALUES
(101,'IT','Hyderabad'),
(102,'HR','Bangalore'),
(103,'Sales','Chennai'),
(104,'Finance','Mumbai'),
(105,'Marketing','Pune');

-- table employee
CREATE TABLE Employee
(
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(30),
    Gender VARCHAR(10),
    Age INT,
    Salary DECIMAL(10,2),
    HireDate DATE,
    DeptID INT,
    ManagerID INT,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

INSERT INTO Employee VALUES
(1001,'Rahul','Male',25,45000,'2022-01-15',101,NULL),
(1002,'Priya','Female',28,55000,'2021-03-20',101,1001),
(1003,'Amit','Male',30,60000,'2020-06-10',102,1001),
(1004,'Sneha','Female',27,48000,'2023-02-05',103,1003),
(1005,'Kiran','Male',35,70000,'2019-11-18',104,1001),
(1006,'Anjali','Female',29,65000,'2021-08-12',105,1005),
(1007,'Vijay','Male',32,52000,'2022-07-25',103,1003),
(1008,'Meena','Female',26,47000,'2023-01-30',102,1003),
(1009,'Arun','Male',31,58000,'2020-09-17',101,1001),
(1010,'Divya','Female',24,43000,'2024-02-14',105,1006);


-- 1.	Display all employee details. 
select * from employee;
-- 2.	Display only employee name and salary. 
select empname,salary from employee;
-- 3.	Find employees whose salary is greater than 50,000. 
select * from employee where salary >50000;
-- 4.	Find employees whose salary is between 45,000 and 60,000. 
select * from employee where salary between 45000 and 60000;
-- 5.	Find employees whose names start with 'A'. 
select * from employee where empname like 'a%';
-- 6.	Find employees hired after 2022-01-01. 
select * from employee where HireDate > '2022-01-01';
-- 7.	Display employees in ascending order of salary. 
select * from employee order by salary asc;
-- 8.	Display employees in descending order of age. 
select * from employee order by Age desc;
-- 9.	Count the total number of employees. 
select count(*) as total_employees from employee;
-- 10.	Find the highest salary. 
select max(Salary) as highest_salary from employee;
-- 11.	Find the average salary. 
select avg(Salary) as avg_salary from employee;
-- 12.	Count the number of employees in each gender category. 
select gender,count(*) as count_gender from employee group by Gender;

select * from Department;
-- 13.	Display employee name with department name. 
select empname, deptname from employee e right join department d on d.deptid = e.deptid;
-- 14.	Display employees working in the IT department. 
select * from employee e left join department d on e.deptid = d.deptid where deptname = 'it';
-- 15.	Display employees who work in Hyderabad. 
select * from employee e left join department d on e.deptid = d.deptid where location ="hyderabad";
-- 16.	Count employees in each department. 
select deptname,count(*) as count_of_employee from employee e left join department d on e.deptid = d.deptid group by e.deptid;
-- 17.	Find the total salary paid by each department. 
select deptname,sum(salary) as total_salary from employee e left join department d on e.deptid = d.deptid group by e.deptid;

-- 18.	Find employees whose salary is above the company average. 
select avg(salary) from employee;
select * from employee where salary >(select avg(salary) as avg_salary from employee);
-- 19.	Find employees whose salary is greater than the average salary. 
select * from employee where salary >=(select avg(salary) as avg_salary from employee);
-- 20.	Find employees who earn the highest salary. 
select * from employee order by salary desc limit 1 offset 0;
-- 21.	Find employees who earn the lowest salary. 
select * from employee where salary = (select min(salary) as lowest_salary from employee);
-- 22.	Find the employee(s) with the second highest salary. 
select salary from employee;
select * from employee where salary = (select max(salary) as lowest_salary from employee where salary >(select max(salary) as lowest_salary from employee));
-- 23.	Find the employee(s) with the third highest salary. 
select * from employee order by salary asc limit 1 offset 2;

-- 24.	Create a view to display employee names, department IDs, and salaries. 
create view display_emp as(select empname,deptid,salary from employee);
select * from display_emp;
-- 25.	Display all records from the EmployeeDetails view. 
create view view_EmployeeDetails as(select * from employee);
select * from view_EmployeeDetails;
-- 26.	Create a view for employees earning more than ₹50,000. 
create view view_sal_50k as(select * from employee where salary>50000);
select * from view_sal_50k;

-- 27.	Create an index on the EmpName column. 
create index idx_name on employee(empname);
-- 28.	Create an index on the Salary column. 
create index idx_sal on employee(salary);
-- 29.	Display all indexes available on the Employee table. 
show index from employee;

-- 30.	Write a stored procedure to display all employee details. 
delimiter //
create procedure emp_details()
begin 
select * from employee;
end //
delimiter ;

call emp_details();
-- 31.	Write a stored procedure to display employees whose salary is greater than a given amount. 
delimiter //
create procedure procedure_sal()
begin
select * from employee where salary>60000;
end //
delimiter ;

call procedure_sal();

-- 32.	Rank employees department-wise based on their salary using the RANK() window function. 
select *,
rank() over(order by salary asc)  as asc_salary
from employee;
-- 33.	Assign a row number to employees within each department based on salary (highest to lowest). 
select *,
row_number()  over(partition by deptid order by salary desc) as rownumber
from employee;
-- 34.	Display each employee's previous salary using the LAG() function (based on salary order). 
select *,
lag(salary) over(order  by salary ) as prev_salary
from employee;
-- 35.	Display the running total of salaries using SUM() OVER(). 
select *,
sum(salary) over(order by salary asc) as  running_total
from employee;

-- 36.	Display employees whose salary is greater than the average salary using a CTE. 
select avg(salary) from employee; #54300 
with empsalary as(select * from employee where salary > (select avg(salary) from employee))
select * from empsalary;
-- 37.	Display employees whose age is greater than the average age using a CTE.
select avg(age) from employee;#28.70000
with avg_age as(select * from employee where age > (select avg(age) from employee))
select * from avg_age;

