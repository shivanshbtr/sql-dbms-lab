SET SERVEROUTPUT ON;
SET VERIFY OFF;

DECLARE
   -- Define record and cursor for EMPLOYEE table
   CURSOR emp_cursor IS
      SELECT * FROM EMPLOYEE;

   emp_rec emp_cursor%ROWTYPE;
   search_id EMPLOYEE.ID%TYPE := &EMP_ID;
   found BOOLEAN := FALSE;

   ex_employee_not_found EXCEPTION;

BEGIN
   
   OPEN emp_cursor;
   LOOP
      FETCH emp_cursor INTO emp_rec;
      EXIT WHEN emp_cursor%NOTFOUND;

      IF emp_rec.ID = search_id THEN
         found := TRUE;
         dbms_output.put_line('Employee Found:');
         dbms_output.put_line('ID: ' || emp_rec.ID);
         dbms_output.put_line('First Name: ' || emp_rec.FIRST_NAME);
         dbms_output.put_line('Middle Name: ' || emp_rec.MIDDLE_NAME);
         dbms_output.put_line('Last Name: ' || emp_rec.LAST_NAME);
         EXIT;
      END IF;
   END LOOP;
   CLOSE emp_cursor;

   IF NOT found THEN
      RAISE ex_employee_not_found;
   END IF;

EXCEPTION
   WHEN ex_employee_not_found THEN
      dbms_output.put_line('Employee does not exist.');
   WHEN OTHERS THEN
      dbms_output.put_line('An unexpected error occurred: ' || SQLERRM);
END;
/

UNDEFINE EMP_ID;
