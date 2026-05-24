CREATE OR REPLACE FUNCTION ReviseSalaryForJohnsSchool RETURN BOOLEAN AS
   v_school_id SCHOOL.ID%TYPE;
   v_updated_count NUMBER := 0;
BEGIN
   --Find the school ID where John Smith works
   SELECT ea.SCHOOL_ID INTO v_school_id
   FROM EMPLOYEE e
   JOIN EMPLOYEE_ALIGNMENT ea ON e.ID = ea.EMPLOYEE_ID
   WHERE e.FIRST_NAME = 'John' AND e.LAST_NAME = 'Smith';

   --Update salary by 20% for all employees in that school
   UPDATE job j
   SET SALARY = SALARY * 1.2
   WHERE j.id IN (
      SELECT ep.JOB_ID
      FROM EMPLOYEE_PAY ep
      WHERE ep.EMPLOYEE_ID in(
        select ea.employee_ID
        from EMPLOYEE_ALIGNMENT ea
        where ea.school_ID = v_school_id
      )
   );

   -- Count how many rows were updated
   v_updated_count := SQL%ROWCOUNT;

   -- If no rows updated, return FALSE
   IF v_updated_count = 0 THEN
      RETURN FALSE;
   END IF;

   RETURN TRUE;

EXCEPTION
   WHEN NO_DATA_FOUND THEN
      dbms_output.put_line('John Smith was not found or is not assigned to a school.');
      RETURN FALSE;
   WHEN OTHERS THEN
      dbms_output.put_line('Error: ' || SQLERRM);
      RETURN FALSE;
END;
/
SET SERVEROUTPUT ON;
SET verify off;
DECLARE
   success BOOLEAN;
BEGIN
   success := ReviseSalaryForJohnsSchool;

   IF success THEN
      dbms_output.put_line('Salaries were successfully revised by 20%.');
   ELSE
      dbms_output.put_line('No salaries were revised. Check if John Smith exists or is assigned.');
   END IF;
END;
/
