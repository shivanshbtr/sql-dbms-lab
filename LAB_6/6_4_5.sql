--6.4
SELECT first_name || ' ' || middle_name || ' ' || last_name AS employee_name
FROM employee
WHERE id IN
(
    SELECT employee_id 
    FROM employee_alignment 
    WHERE school_id IN
    (
        SELECT school_id 
        FROM employee_alignment 
        WHERE employee_id IN 
        (
            SELECT id FROM employee 
            WHERE first_name = 'Rod' AND last_name = 'Marsh'
        )
    )
)
minus
SELECT first_name || ' ' || middle_name || ' ' || last_name AS employee_name
FROM employee
WHERE first_name = 'Rod' AND last_name = 'Marsh';


--6.5
SELECT first_name || ' ' || middle_name || ' ' || last_name AS employee_name
FROM employee 
WHERE id IN 
(
    SELECT employee_id 
    FROM employee_pay 
    WHERE job_id in 
    (
        SELECT id 
        FROM job 
        WHERE title = 
        (
            SELECT title 
            FROM job 
            WHERE id = 
            (
                SELECT job_id 
                FROM employee_pay 
                WHERE employee_id = 
                (
                    SELECT id FROM employee 
                    WHERE first_name = 'Stanely' 
                    AND last_name = 'Garner'
                )
            )
        )
    )
)
AND NOT (first_name = 'Stanely' AND last_name = 'Garner');






