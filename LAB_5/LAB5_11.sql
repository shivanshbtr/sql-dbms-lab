--5.11
select
    e.first_name||' '||e.last_name as "Names(same School)"
from
    employee e
left outer join employee_alignment ea
    on e.id = ea.employee_id
where ea.school_id = (select ea.school_id from employee e 
                    left outer join employee_alignment ea on e.id = ea.employee_id 
                    where e.first_name='John' and e.last_name='Smith')
and e.first_name != 'John' and e.last_name != 'Smith';