-- Link: https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier

Select unique_id, name 
From Employees
Left Join EmployeeUNI
Using(id)     -- ON Employees.id = EmployeeUNI.id