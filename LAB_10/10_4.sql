SET SERVEROUTPUT ON;
SET VERIFY OFF;

DECLARE
   CURSOR emp_cursor IS
      SELECT e.LAST_NAME, e.FIRST_NAME, j.SALARY, e.HIRE_DATE
      FROM EMPLOYEE e
      JOIN EMPLOYEE_PAY ep ON e.ID = ep.EMPLOYEE_ID
      JOIN JOB j ON ep.JOB_ID = j.ID;

   emp_rec emp_cursor%ROWTYPE;

BEGIN
   OPEN emp_cursor;
   LOOP
      FETCH emp_cursor INTO emp_rec;
      EXIT WHEN emp_cursor%NOTFOUND;

      -- Apply salary and date filter
      IF emp_rec.SALARY > 50000 AND emp_rec.HIRE_DATE < TO_DATE('30-APR-2021', 'DD-MON-YYYY') THEN
         dbms_output.put_line('Employee: ' || emp_rec.FIRST_NAME || ' ' || emp_rec.LAST_NAME);
         dbms_output.put_line('Salary: ' || emp_rec.SALARY);
         dbms_output.put_line('Hire Date: ' || TO_CHAR(emp_rec.HIRE_DATE, 'DD-MON-YYYY'));
         dbms_output.put_line('-------------------------------');
      END IF;
   END LOOP;
   CLOSE emp_cursor;

EXCEPTION
   WHEN OTHERS THEN
      dbms_output.put_line('Error: ' || SQLERRM);
END;
/
