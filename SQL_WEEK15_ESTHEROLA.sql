/*

Subqueries (in the select, From, and where statement)

*/


SELECT *
FROM EmployeeSalary

--Subquery in select

Select EmployeeID, Salary, (Select AVG(Salary) FROM EmployeeSalary) AS AllAvgSalary
FROM EmployeeSalary

--How to do it with Partition BY

Select EmployeeID, Salary, AVG(Salary) OVER () AS AllAvgSalary
FROM EmployeeSalary


--Why Group By Doesn't work

Select EmployeeID, Salary, AVG(Salary) AS AllAvgSalary
FROM EmployeeSalary
Group BY EmployeeID, Salary
Order By 1,2


--Subquery in From

SELECT*
FROM (Select EmployeeID, Salary, AVG(Salary) OVER () AS AllAvgSalary
	FROM EmployeeSalary)

	SELECT a.EmployeeID, AllAvgSalary
FROM (Select EmployeeID, Salary, AVG(Salary) OVER () AS AllAvgSalary
	FROM EmployeeSalary) a


	--Subquery in Where

	Select EmployeeID, JobTitle, Salary
	FROM EmployeeSalary
	WHERE EmployeeID in (
		SELECT *
		FROM EmployeeDemographics)

	Select EmployeeID, JobTitle, Salary
	FROM EmployeeSalary
	WHERE EmployeeID in (
		SELECT EmployeeID
		FROM EmployeeDemographics
		WHERE Age > 30)

