--6.8
SELECT COUNT(*) AS num_employees
FROM employee_alignment
WHERE school_id IN
(
    SELECT id FROM school 
    WHERE name = 'Civil Engineering'
)
AND employee_id IN
(
    SELECT employee_id 
    FROM employee_pay 
    WHERE job_id IN
    (
        SELECT id FROM job 
        WHERE title = 'Professor'
    )
);

--6.9
SELECT e.first_name || ' ' || e.middle_name || ' ' || e.last_name AS employee_name, 
       s.name AS school_name, 
       j.salary
FROM employee e
JOIN employee_alignment ea ON e.id = ea.employee_id
JOIN school s ON ea.school_id = s.id
JOIN employee_pay ep ON e.id = ep.employee_id
JOIN job j ON ep.job_id = j.id
WHERE j.title = 'Associate Professor'
AND j.salary = 
(
    SELECT MIN(j2.salary) 
    FROM employee_pay ep2
    JOIN job j2 ON ep2.job_id = j2.id
    JOIN employee_alignment ea2 ON ep2.employee_id = ea2.employee_id
    WHERE j2.title = 'Associate Professor'
    AND ea2.school_id = ea.school_id
);

