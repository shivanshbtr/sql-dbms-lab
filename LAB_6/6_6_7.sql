--6.6
SELECT first_name || ' ' || middle_name || ' ' || last_name AS employee_name
FROM employee
WHERE id IN
(
    SELECT employee_id 
    FROM employee_alignment 
    WHERE work_time > 
    (
        SELECT work_time 
        FROM employee_alignment 
        WHERE employee_id IN
        (
            SELECT id FROM employee 
            WHERE first_name = 'Larry' AND last_name = 'Houston'
        )
    )
);

--6.7
SELECT COUNT(*) AS num_employees
FROM employee_alignment
WHERE school_id IN
(
    SELECT id FROM school 
    WHERE name = 'Computer Engineering'
);

