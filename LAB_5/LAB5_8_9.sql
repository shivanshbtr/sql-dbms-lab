--5.8
select
    e.first_name||' '||e.middle_name||' '||e.last_name as "Required Employees' Names"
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
where
    s.name in ('Computer Engineering', 'Electronic Engineering') and j.title = 'Associate Professor';

--5.9
select
    e.first_name||' '||e.middle_name||' '||e.last_name as "Required Employees' Names"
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
where
    s.name in ('Computer Engineering', 'Mechanical Engineering') and j.title = 'Professor' and j.bonus is null;
