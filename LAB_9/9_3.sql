CREATE or Replace PROCEDURE GetEmployeeDetails(emp_id IN NUMBER) AS
   v_full_name VARCHAR2(100);
   v_school_name VARCHAR2(100);
BEGIN
   -- Retrieve Employee Full Name and School Name
   SELECT e.FIRST_NAME || ' ' || e.MIDDLE_NAME || ' ' || e.LAST_NAME, s.NAME 
   INTO v_full_name, v_school_name
   FROM EMPLOYEE e
   JOIN EMPLOYEE_ALIGNMENT ea ON e.ID = ea.EMPLOYEE_ID
   JOIN SCHOOL s ON ea.SCHOOL_ID = s.ID
   WHERE e.ID = emp_id;

   -- Display the result
   dbms_output.put_line('Employee Name: ' || v_full_name);
   dbms_output.put_line('School Name: ' || v_school_name);

EXCEPTION
   WHEN NO_DATA_FOUND THEN
      dbms_output.put_line('No employee found with ID: ' || emp_id);
   WHEN OTHERS THEN
      dbms_output.put_line('An error occurred: ' || SQLERRM);
END;
/
set serveroutput on;
set verify off;
DECLARE
   eid number;
BEGIN
   eid := &E_ID;
   GetEmployeeDetails(eid);
END;
/

undefine E_ID;