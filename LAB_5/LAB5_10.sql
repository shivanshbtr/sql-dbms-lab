--5.10
select
    s.name as "School Name",
    j.title as "Job Title",
    avg(j.salary) as "Average Salary",
    count(e.id) as "Number of Employees"
from
    employee e
left outer join employee_alignment ea
    on e.id = ea.employee_id
left outer join school s
    on ea.school_id=s.id
left outer join Employee_Pay ep
    on e.id = ep.employee_id
left outer join job j
    on ep.job_id = j.id
group by s.name, j.title
order by s.name;