create database casestudypractise2
use casestudypractise2

CREATE TABLE LOCATION (
  Location_ID INT PRIMARY KEY,
  City VARCHAR(50)
);

INSERT INTO LOCATION (Location_ID, City)
VALUES (122, 'New York'),
       (123, 'Dallas'),
       (124, 'Chicago'),
       (167, 'Boston');


  CREATE TABLE DEPARTMENT (
  Department_Id INT PRIMARY KEY,
  Name VARCHAR(50),
  Location_Id INT,
  FOREIGN KEY (Location_Id) REFERENCES LOCATION(Location_ID)
);


INSERT INTO DEPARTMENT (Department_Id, Name, Location_Id)
VALUES (10, 'Accounting', 122),
       (20, 'Sales', 124),
       (30, 'Research', 123),
       (40, 'Operations', 167);

	   CREATE TABLE JOB (
  Job_ID INT PRIMARY KEY,
  Designation VARCHAR(50)
);


INSERT  INTO JOB VALUES
(667, 'CLERK'),
(668,'STAFF'),
(669,'ANALYST'),
(670,'SALES_PERSON'),
(671,'MANAGER'),
(672, 'PRESIDENT')


CREATE TABLE EMPLOYEE
(EMPLOYEE_ID INT,
LAST_NAME VARCHAR(20),
FIRST_NAME VARCHAR(20),
MIDDLE_NAME CHAR(1),
JOB_ID INT FOREIGN KEY
REFERENCES JOB(JOB_ID),
HIRE_DATE DATE,
SALARY INT,
COMM INT,
DEPARTMENT_ID  INT FOREIGN KEY
REFERENCES DEPARTMENT(DEPARTMENT_ID))

INSERT INTO EMPLOYEE VALUES
(7369,'SMITH','JOHN','Q',667,'17-DEC-84',800,NULL,20),
(7499,'ALLEN','KEVIN','J',670,'20-FEB-84',1600,300,30),
(7505,'DOYLE','JEAN','K',671,'04-APR-85',2850,NULl,30),
(7506,'DENNIS','LYNN','S',671,'15-MAY-85',2750,NULL,30),
(7507,'BAKER','LESLIE','D',671,'10-JUN-85',2200,NULL,40),
(7521,'WARK','CYNTHIA','D',670,'22-FEB-85',1250,500,30)

Select * from DEPARTMENT;
Select * from EMPLOYEE;
Select * from JOB;
Select * from LOCATION;

--Simple Queries: 
---1. List all the employee details. 
Select * from EMPLOYEE;


---2. List all the department details.
Select * from DEPARTMENT;

---3. List all job details. 
Select * from JOB;

----4. List all the locations. 
Select * from LOCATION;

---5. List out the First Name, Last Name, Salary, Commission for all Employees. 
select FIRST_NAME, LAST_NAME, Salary, comm from employee


---6. List out the Employee ID, Last Name, Department ID for all employees and alias Employee ID as "ID of the Employee", Last Name as "Name of the 
--Employee", Department ID as "Dep_id".

Select Employee_ID as [ID of the Employee], Last_Name as [Name of the  Employee], Department_ID as [Dep_id]
from employee

---7. List out the annual salary of the employees with their names only. 

Select concat(First_Name, ' ', Middle_Name, ' ', Last_Name) as Full_Name, (Salary*12) as Anuual_Salary from Employee



---WHERE CONDITION

--1. List the details about "Smith". 
Select* from employee where last_name = 'smith'

--2. List out the employees who are working in department 20. 
Select * from employee where DEPARTMENT_ID = 20

--3. List out the employees who are earning salary between 2000 and 3000. 
Select * from employee where salary between 2000 and 3000

--4. List out the employees who are working in department 10 or 20. 
Select * from employee where employee_id = 10 or department_id = 20
Select * from employee where department_id in (10,20)

--5. Find out the employees who are not working in department 10 or 30. 

Select * from employee where department_id <> 10 and department_id <>30

Select * from employee where department_id not in(10,30)

--6. List out the employees whose name starts with 'L'. 
Select * from employee  where first_name like 'l%'

--7. List out the employees whose name starts with 'L' and ends with 'E'. 
Select * from employee  where first_name like 'l%e'

--8. List out the employees whose name length is 4 and start with 'J'. 
Select * from employee  where first_name like 'j___'
Select * from employee where first_name like'j%' and len(first_name) = 4


--9. List out the employees who are working in department 30 and draw the salaries more than 2500. 
Select* from employee where department_id = 30 and salary>2500


---10. List out the employees who are not receiving commission. 
Select * from employee where comm is null

--ORDER BY Clause: 
---1. List out the Employee ID and Last Name in ascending order based on the Employee ID. 

Select Employee_ID, Last_name from employee order by Employee_ID

---2. List out the Employee ID and Name in descending order based on salary. 

Select employee_id, concat (First_Name,' ', Middle_Name,' ',Last_Name) As Fullname, Salary from employee order by salary desc

---3. List out the employee details according to their Last Name in ascending-order. 
Select* from employee order by last_name 


---4.List out the employee details according to their Last Name in ascending order and then Department ID in descending order. 
Select * from employee order by last_name asc,  department_id desc


--GROUP BY and HAVING Clause: 


---1. List out the department wise maximum salary, minimum salary and average salary of the employees. 
Select DEPARTMENT_id, min(salary) as min_sal, max(salary) as max_sal, avg(salary) as avg_sal
from employee 
group by DEPARTMENT_id
order by DEPARTMENT_id 

--2. List out the job wise maximum salary, minimum salary and average salary of the employees. 

Select job_id, min(salary)as min_sal, max(salary) as max_sal, avg(salary) as avg_sal
 from employee 
 group by job_id


--3. List out the number of employees who joined each month in ascending order. 
Select count(employee_id) as emp_count, datename(month,hire_date) as month_count 
from employee 
group by datename(month, hire_date) 

Select count(employee_id) as emp_count, month(hire_date) as month_count 
from employee 
group by month(hire_date) 

--4. List out the number of employees for each month and year in ascending order based on the year and month. 

Select count(employee_id) as emp_count, month(hire_date) as count_month, year(hire_date) as year_count
from employee 
group by month(hire_date), year(hire_date) 
order by month(hire_date), year(hire_date)


--5. List out the Department ID having at least four employees. 
Select department_id from employee group by department_id having count(DEPARTMENT_id)>=4

Select count(department_id) as dep_id from employee group by department_id having count(*)>=4

--6. How many employees joined in February month. 
select count(*) as count_emp, month(hire_date) as month_count
from employee 
group by month(hire_date)
having month(hire_date) = 2

Select datename(month,hire_date) as month, count(*) as number_of_employees
from employee 
group by datename(month, hire_date) 
having datename(month, hire_date) = 'february'

--7. How many employees joined in May or June month. 
Select count(*) as count_emp, month(hire_date) as month_count from employee 
group by month(hire_date)
having month(hire_date) in (5,6)


--8. How many employees joined in 1985? 
Select year(hire_date) as yeaer_count, count(employee_id) as count_emp from employee
group by year(hire_date)
having year(hire_date)=1985


---9. How many employees joined each month in 1985? 

Select count(*) as count_emp, month(hire_date) as count_month, year(hire_date) as year_count
from EMPLOYEE
group by month(hire_date), year(hire_date)
having year(hire_date)=1985

select datename(month,hire_date) as month, count(*) as number_of_employees from employee
where year(hire_date) = 1985
group by  hire_date 
order by hire_date

---10. How many employees were joined in April 1985? 
Select count(*) as count_emp, month(hire_date) as count_month, year(hire_date) as year_count
from EMPLOYEE
group by month(hire_date), year(hire_date)
having year(hire_date)=1985 and month(hire_date) = 4

--11. Which is the Department ID having greater than or equal to 3 employees joining in April 1985?

Select count(*) as count_emp, month(hire_date) as count_month, year(hire_date) as year_count
from EMPLOYEE
group by month(hire_date), year(hire_date)
having year(hire_date)=1985 and month(hire_date)=4


Select * from DEPARTMENT;
Select * from EMPLOYEE;
Select * from JOB;
Select * from LOCATION;

--Joins:
--1. List out employees with their department names.
Select emp.*, dep.Name as Dept_Names From Employee as emp
inner join department as dep on emp.department_id = dep.department_id

--2. Display employees with their designations.
select employee.*, job.Designation from employee
inner join job on employee.job_id=job.job_id

--3. Display the employees with their department names and city.
select employee.*, department.Name, Location.City  from employee
inner join department on employee.department_id = department.department_id
inner join location on location.location_id = department.location_id


--4. How many employees are working in different departments? Display with department names.
select count(employee_id) as count_employees, department.Name from employee
inner join department on employee.department_id = department.department_id
group by department.name


--5. How many employees are working in the sales department?
select count(employee_id) as count_employees, department.name from employee
inner join department on employee.department_id = department.department_id
where department.name = 'Sales'
group by department.name


---6. Which is the department having greater than or equal to 3 employees and display the department names in ascending order.
Select Count(Employee_ID) as count_employees, department.name from employee 
inner join department on employee.department_id = department.department_id 
group by department.name
having count(employee_id)>=3
order by department.name asc

--7. How many employees are working in 'Dallas'?
Select count(employee_id) as count_employees, location.City from employee
inner join department on employee.department_id = department.department_id
inner join location on department.location_id = location.location_id
where location.City = 'Dallas'
group by location.City

--8. Display all employees in sales or operation departments.

Select emp.*, dept.Name as DeptName from employee as emp
inner join Department as dept on emp.department_id = dept.department_id
where dept.Name = 'Sales' or dept.name = 'Operations'


--CONDITIONAL STATEMENT
---1. Display the employee details with salary grades. Use conditional statement to create a grade column.

Select employee.*, 
       CASE 
           When Salary < 1000 Then 'Grade 1'
           When Salary BETWEEN 1000 AND 1999 Then 'Grade 2'
           When Salary BETWEEN 2000 AND 2999 Then 'Grade 3'
           Else 'Grade 4'
       End As Salary_Grade
From Employee;


--2. List out the number of employees grade wise. Use conditional statement to create a grade column.
Select COUNT(Employee_id) AS Number_Of_Emp, 
       CASE 
           When Salary < 1000 Then 'Grade 1'
           When Salary BETWEEN 1000 AND 1999 Then 'Grade 2'
           When Salary BETWEEN 2000 AND 2999 Then 'Grade 3'
           Else 'Grade 4'
       End As Salary_Grade
From Employee

--3. Display the employee salary grades and the number of employees between 2000 to 5000 range of salary.
Select 
       CASE 
           When Salary < 1000 Then 'Grade 1'
           When Salary BETWEEN 1000 AND 1999 Then 'Grade 2'
           When Salary BETWEEN 2000 AND 2999 Then 'Grade 3'
           Else 'Grade 4'
       End As Salary_Grade,
       COUNT(*) AS Number_of_Employees
From Employee
Where Salary BETWEEN 2000 AND 5000


---Subqueries:
--1. Display the employees list who got the maximum salary.
Select * From Employee
where Salary = (Select Max(Salary) from employee)

--2. Display the employees who are working in the sales department.
Select * From Employee
where department_ID = (Select Department_ID from Department where Name = 'Sales')


--3. Display the employees who are working as 'Clerk'.
Select *From Employee
where Job_ID = (Select Job_ID from Job where Designation = 'Clerk')

--4. Display the list of employees who are living in 'Boston'.
Select * From Employee
where Department_ID = (Select Department_ID from Department
where Location_ID = (Select Location_ID from Location Where City = 'Boston'))

--5. Find out the number of employees working in the sales department.
Select Count(Employee_ID) as employee_count From Employee
where department_ID = (Select Department_ID from Department Where Name = 'Sales')

--6. Update the salaries of employees who are working as clerks on the basis of 10%.
Update Employee
Set Salary = Salary+(Salary*10/100)
where Job_ID = (Select Job_ID from Job where Designation = 'Clerk')
Select *From Employee

--7. Display the second highest salary drawing employee details.
Select top 1 * From Employee
Where Salary in (Select top 2 salary from employee order by salary desc)
order by Salary asc

--8. List out the employees who earn more than every employee in department 30.
Select *From Employee
Where Salary >= (Select max(Salary) from employee where department_ID = '30')

--9. Find out which department has no employees.
Select *From employee emp
Where not exists (Select Department_ID from Department D where D.Department_ID = emp.department_ID)

--10. Find out the employees who earn greater than the average salary for their department.
Select * From Employee emp
where Salary >= (Select AVG(Salary) from employee)

