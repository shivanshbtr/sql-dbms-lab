--5.6
select 
    E1.first_name||' '||E1.middle_name||' '||E1.last_name as "Name",
    E1.id as "ID",
    count(E2.id) as "Number of Supervisee" 
from 
    employee E1, employee E2 where E1.id = E2.emp_supervisor_id
GROUP BY 
    E1.first_name, E1.middle_name, E1.last_name, E1.id;

--5.7
select
    School.name AS "School Name", 
    E1.first_name || ' ' || E1.middle_name || ' ' || E1.last_name AS "Supervisor Name", 
    E1.id AS "ID",
    count(E2.id) AS "Number of Supervisee"
FROM employee E1
left outer join employee E2 
    ON E1.id = E2.emp_supervisor_id
left OUTER join Employee_Alignment 
    ON Employee_Alignment.Employee_Id = E1.id
right outer join School 
    ON School.id = Employee_Alignment.School_id
where
    E1.emp_supervisor_id is NULL
GROUP BY 
    School.name, E1.first_name, E1.middle_name, E1.last_name, E1.id;


