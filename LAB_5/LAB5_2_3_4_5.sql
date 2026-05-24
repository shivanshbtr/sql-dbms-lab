--5.2
select Employee.First_Name||' '||Employee.Middle_Name||' '||Employee.Last_Name as "FULL NAME", School.Name as "SCHOOL NAME" from Employee
Left Outer Join Employee_Alignment on Employee.id = employee_alignment.Employee_id
Left Outer Join School on employee_alignment.school_id = school.id;

--5.3
select Employee.First_Name||' '||Employee.Middle_Name||' '||Employee.Last_Name as "FULL NAME",Job.Title as "JOB TITLE",
Job.Salary as "JOB SALARY" from Employee
Left Outer Join Employee_Pay on Employee.Id=Employee_Pay.Employee_Id
Left Outer Join Job on Employee_Pay.Job_Id=Job.Id;

--5.4
select Employee.First_Name||' '||Employee.Middle_Name||' '||Employee.Last_Name as "FULL NAME", Job.Name as "JOB NAME",
Job.Title as "JOB TITLE", Job.Salary + Job.Bonus as "TOTAL JOB SALARY" from Employee
Left Outer Join Employee_Pay on Employee.Id=Employee_Pay.Employee_Id
Left Outer Join Job on Employee_Pay.Job_Id=Job.Id where Job.Bonus is not NULL;

--5.5
select E1.first_name||' '||E1.middle_name||' '||E1.last_name as "Employee name",
E2.first_name||' '||E2.middle_name||' '||E2.last_name as "Full Supervisor name"
from employee E1, employee E2 where E1.emp_supervisor_id=E2.id;



