--7.1....Tables from Lab 3 are referred...creating new user to check grant/access
--(Syntax to create new user --> CREATE USER new_user IDENTIFIED BY password;)
--(Syntax to connect to new user --> CONNECT new_user/password;)
--(GRANT CREATE SESSION TO trial; --> granting connection privelege to the trial user)
--(SELECT USER FROM DUAL; --> To see which user is currently connected)
create user trial identified by trial_pass;
grant create session to trial;

--7.2
create view view1 as 
select e.id as "Employee Id", e.first_name || ' ' || e.middle_name || ' ' || e.last_name as "Employee Name", s.name as "School Name"
from employee e
join employee_alignment ea on ea.employee_id = e.id
join school s on s.id = ea.school_id;

--7.3
create view view2 as 
select e.id as "Employee Id", e.first_name || ' ' || e.middle_name || ' ' || e.last_name as "Employee Name", j.title as "Job"
from employee e
join employee_pay ep on ep.employee_id = e.id
join job j on j.id = ep.job_id;

--7.4
create view view3 as 
select e.id as "Employee Id", e.first_name || ' ' || e.middle_name || ' ' || e.last_name as "Employee Name", (j.salary + coalesce(j.bonus, 0)) as "Pay"
from employee e
join employee_pay ep on ep.employee_id = e.id
join job j on j.id = ep.job_id;

--7.5(note-->While creating view, all aggregated functions must be aliased)
create view view4 as 
select s.name as "School Name", count(e.id) as "No. Of Employees", avg(j.salary) as "Avg Salary"
from employee e
join employee_pay ep on ep.employee_id = e.id
join job j on j.id = ep.job_id
join employee_alignment ea on ea.employee_id = e.id
join school s on s.id = ea.school_id
group by s.name;

--7.6
grant select on employee to trial;

--7.7
grant update on school to trial;

--7.8
grant delete on job to trial;

--7.9
CREATE SYNONYM synonym1 FOR view1;

--7.10
create view views1 as (select * from view1 natural join view2);
CREATE SYNONYM synonym2 For views1;

--7.11
create view views2 as (select * from view1 natural join view2 natural join view3);
CREATE SYNONYM synonym3 For views2;

--7.12
CREATE INDEX idx_employee_sex ON EMPLOYEE(SEX);







