
------------------------------------------Workforce Demographics--------------------------------
-- How many Employees in company ?
select 
		COUNT(distinct Employee_ID) as [Employees Count]
from EmployeesSalaries.dbo.EmployeesSalaries
------------------------------------------------------------------------------------------------
-- How many Employees of each Department ?
select 
		Department,
		COUNT(distinct Employee_ID) as [Employees Count]
from EmployeesSalaries.dbo.EmployeesSalaries
group by Department
order by COUNT(distinct Employee_ID) desc;
------------------------------------------------------------------------------------------------
-- How many Employees of each Work Location ?
select 
		Work_Location as [Work Location],
		COUNT(distinct Employee_ID) as [Employees Count]
from EmployeesSalaries.dbo.EmployeesSalaries
group by Work_Location
order by COUNT(distinct Employee_ID) desc;
------------------------------------------------------------------------------------------------
-- What's the percentage of each gender in company ?
select
		Gender,
		COUNT(Employee_ID) as [Employees Count],
		ROUND(COUNT(Employee_ID) * 100 / SUM(COUNT(Employee_ID)) over(),2) as [Gender Percentage]
from EmployeesSalaries.dbo.EmployeesSalaries
group by Gender
------------------------------------------------------------------------------------------------
-- What's the percentage of each gender based on Department in company ?
select
		Department,
		COUNT(Employee_ID) as [Employees Count],
		ROUND(COUNT(Employee_ID) * 100 / SUM(COUNT(Employee_ID)) over(),2) as [Gender Percentage]
from EmployeesSalaries.dbo.EmployeesSalaries
group by Department
------------------------------------------------------------------------------------------------
------------------------------------Salary & Bonus Analysis-------------------------------------
-- What's the average of Salary & Bonus based on Department ?
select
		Department,
		ROUND(AVG(Salary),2) as [Average Salary],
		ROUND(AVG(Bonus),2) as [Average Bonus]
from EmployeesSalaries.dbo.EmployeesSalaries
group by Department
------------------------------------------------------------------------------------------------
-- What's the total Salaries & Bonuses that the company paid monthly ?
select
		DATENAME(MONTH,Joining_Date) as [Joining Month],
		CAST(SUM(Salary) as int) as [Total Salary],
		CAST(SUM(Bonus) as int) as [Total Bonus]
from EmployeesSalaries.dbo.EmployeesSalaries
group by DATENAME(MONTH,Joining_Date)
------------------------------------------------------------------------------------------------
-- What's the total Salaries & Bonuses that the company paid yearly ?
select
		YEAR(Joining_Date) as [Joining Year],
		CAST(SUM(Salary) as int) as [Total Salary],
		CAST(SUM(Bonus) as int) as [Total Bonus]
from EmployeesSalaries.dbo.EmployeesSalaries
group by YEAR(Joining_Date) 
------------------------------------------------------------------------------------------------
-- Who are the top 10 paid employees in the company ?
with topSalariesPaid as (
	select 
			top 10 CONCAT(First_Name,' ',Last_Name) as [EmployeeFull Name],Gender,Department,
			Work_Location as [Work Location],Salary
			from EmployeesSalaries.dbo.EmployeesSalaries
			order by Salary desc
)
select * from topSalariesPaid
------------------------------------------------------------------------------------------------
-- Is there a large disparity in salaries between different work locations ?
select
		CONCAT(First_Name,' ',Last_Name) as [EmployeeFull Name],
		Work_Location as [Work Location],
		Joining_Date as [Joining Date],Salary,
		LAG(Salary,1,0) over (partition by Work_Location order by Joining_Date asc)
		as [Previous Employee Salary],
		Salary - LAG(Salary,1,0) over (partition by Work_Location order by Joining_Date asc)
		as [Employee Salary Difference]
from EmployeesSalaries.dbo.EmployeesSalaries
------------------------------------------------------------------------------------------------
-------------------------------------Performance & Talent Management----------------------------
-- What's the average of Performance Score of each Department ?
select 
		Department,
		AVG(Performance_Score) as [Average Performance Score]
from EmployeesSalaries.dbo.EmployeesSalaries
group by Department
------------------------------------------------------------------------------------------------
-- How many employees are eligible for promotion ?
select
		Promotion_Eligibility as [Promotion Eligibility],
		COUNT(Employee_ID) as [Employees Count]
from EmployeesSalaries.dbo.EmployeesSalaries
group by Promotion_Eligibility
------------------------------------------------------------------------------------------------
-- Who are the employees with the highest Performance Score & What are their departments ?
with topPerformanceScore as (
	select
			top 100 CONCAT(First_Name,' ',Last_Name) as [EmployeeFull Name],
			Department,Work_Location,Performance_Score as [Performance Score]
			from EmployeesSalaries.dbo.EmployeesSalaries
			order by Performance_Score desc
)
select * from topPerformanceScore
------------------------------------------------------------------------------------------------
-- Is there a correlation between overtime hours and high performance score ?
select
		Overtime_Hours as [Overtime Hours],
		ROUND(AVG(Performance_Score),2) as [Average Performance Score]
from EmployeesSalaries.dbo.EmployeesSalaries
group by Overtime_Hours
order by Overtime_Hours desc;
------------------------------------------------------------------------------------------------
--------------------------------------Training & Development-------------------------------------
-- What's the total & average of Training Hours of each Department ?
select 
		Department,
		SUM(Training_Hours) as [Total Training Hours],
		AVG(Training_Hours) as [Average Training Hours]
from EmployeesSalaries.dbo.EmployeesSalaries
group by Department
------------------------------------------------------------------------------------------------
-- What's the average of Certification Count of each Department ?
select 
		Department,
		AVG(Certification_Count) as [Average Certification Count]
from EmployeesSalaries.dbo.EmployeesSalaries
group by Department
------------------------------------------------------------------------------------------------
-- Do employees who get more Training Hours or more Certification Count get better Performance Score ?
select 
		CONCAT(First_Name,' ',Last_Name) as [EmployeeFull Name],
		Training_Hours as [Training Hours],
		Certification_Count as [Certification Count],
		Performance_Score as [Performance Score]
from EmployeesSalaries.dbo.EmployeesSalaries
order by Training_Hours desc,Certification_Count desc;
------------------------------------------------------------------------------------------------
-------------------------------------Management & Operations------------------------------------
-- Who is the manager who manages the largest number of employees ?
select
		Manager_ID as [Manager ID],
		COUNT(Employee_ID) as [Employees Count]
from EmployeesSalaries.dbo.EmployeesSalaries
group by Manager_ID
order by COUNT(Employee_ID) desc;
------------------------------------------------------------------------------------------------
-- What's the most recorded Department for Overtime Hours ?
select 
		Department,SUM(Overtime_Hours) as [Total Overtime Hours]
from EmployeesSalaries.dbo.EmployeesSalaries
group by Department
order by SUM(Overtime_Hours) desc;
------------------------------------------------------------------------------------------------
