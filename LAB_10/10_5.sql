SET SERVEROUTPUT ON;
SET VERIFY OFF;

DECLARE
   CURSOR emp_cursor IS
      SELECT e.ID, e.FIRST_NAME, e.MIDDLE_NAME, e.LAST_NAME, j.SALARY, j.title
      FROM EMPLOYEE e
      JOIN EMPLOYEE_PAY ep ON e.ID = ep.EMPLOYEE_ID
      JOIN JOB j ON ep.JOB_ID = j.ID;

   emp_rec emp_cursor%ROWTYPE;
   avg_prof_salary NUMBER;

BEGIN
   -- Calculate average salary of professors
   SELECT AVG(SALARY) INTO avg_prof_salary
   FROM JOB
   WHERE title = 'Professor';

   dbms_output.put_line('Average Salary of Professors: ' || avg_prof_salary);
   dbms_output.put_line('Employees earning more than this average:');
   dbms_output.put_line('------------------------------------------------');

   -- Iterate through all employees
   OPEN emp_cursor;
   LOOP
      FETCH emp_cursor INTO emp_rec;
      EXIT WHEN emp_cursor%NOTFOUND;

      IF emp_rec.SALARY > avg_prof_salary THEN
         dbms_output.put_line('ID: ' || emp_rec.ID);
         dbms_output.put_line('Name: ' || emp_rec.FIRST_NAME || ' ' || emp_rec.MIDDLE_NAME || ' ' || emp_rec.LAST_NAME);
         dbms_output.put_line('title: ' || emp_rec.title);
         dbms_output.put_line('Salary: ' || emp_rec.SALARY);
         dbms_output.put_line('------------------------------------------------');
      END IF;
   END LOOP;
   CLOSE emp_cursor;

EXCEPTION
   WHEN NO_DATA_FOUND THEN
      dbms_output.put_line('No professors found.');
   WHEN OTHERS THEN
      dbms_output.put_line('Unexpected error: ' || SQLERRM);
END;
/
