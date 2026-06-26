/*
Common Table Expression CTE
*/


WITH CTE_Employee as
(SELECT FirstName, LastName, Gender,Salary, COUNT(gender) OVER (PARTITION BY GENDER) AS TotalGender
, AVG(Salary) OVER (PARTITION BY Gender) AS AvgSalary
FROM SQLTutorial..EmployeeDemographics emp
JOIN SQLTutorial..EmployeeSalary sal
	ON	emp.EmployeeID = sal.EmployeeID
WHERE Salary > '45000'
)
SELECT *
FROM CTE_Employee

SELECT *
FROM CTE_Employee

