--6.10
SELECT e.first_name || ' ' || e.middle_name || ' ' || e.last_name AS employee_name, 
       s.name AS school_name, 
       j.salary
FROM employee e
JOIN employee_alignment ea ON e.id = ea.employee_id
JOIN school s ON ea.school_id = s.id
JOIN employee_pay ep ON e.id = ep.employee_id
JOIN job j ON ep.job_id = j.id
WHERE j.title = 'Professor'
AND j.salary = 
(
    SELECT MAX(j2.salary) 
    FROM employee_pay ep2
    JOIN job j2 ON ep2.job_id = j2.id
    JOIN employee_alignment ea2 ON ep2.employee_id = ea2.employee_id
    WHERE j2.title = 'Professor'
    AND ea2.school_id = ea.school_id
);

--6.11
select s.name as school_name, avg(j.salary) as Average_Salary
from job j, school s
where j.id in
(
    select job_id from employee_pay
    where employee_id in
    (
        select employee_id from EMPLOYEE_ALIGNMENT
        where school_id = s.id
    )
)
group by s.name;

--different version for 6.11
/*SELECT s.name AS school_name, 
       (SELECT AVG(j.salary) 
        FROM employee_pay ep
        JOIN job j ON ep.job_id = j.id
        WHERE ep.employee_id IN 
              (SELECT ea.employee_id 
               FROM employee_alignment ea 
               WHERE ea.school_id = s.id)
       ) AS avg_salary
FROM school s;*/
