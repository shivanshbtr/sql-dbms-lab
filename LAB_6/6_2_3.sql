--6.2
SELECT name AS school_name
FROM school
WHERE id in
(
    SELECT school_id 
    FROM employee_alignment 
    WHERE employee_id in 
    (
        SELECT id FROM employee 
        WHERE first_name = 'Andrew' AND last_name = 'Brown'
    )
);

--6.3
SELECT first_name || ' ' || middle_name || ' ' || last_name AS supervisor_name
FROM employee
WHERE id IN
(
    SELECT emp_supervisor_id 
    FROM employee 
    WHERE id = 128433
);




