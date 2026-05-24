SET SERVEROUTPUT ON;
SET VERIFY OFF;

DECLARE
   v_school_id SCHOOL.ID%TYPE;

BEGIN
   -- Fetching school ID for 'Computer Engineering'
   SELECT ID INTO v_school_id
   FROM SCHOOL
   WHERE NAME = 'Computer Engineering';

   -- Performing salary update
   UPDATE JOB j
   SET j.SALARY = CASE
                    WHEN j.SALARY < 100000 THEN j.SALARY * 1.15
                    ELSE j.SALARY * 1.10
                  END
   WHERE j.ID IN (
      SELECT ep.JOB_ID
      FROM EMPLOYEE_PAY ep
      JOIN EMPLOYEE_ALIGNMENT ea ON ep.EMPLOYEE_ID = ea.EMPLOYEE_ID
      WHERE ea.SCHOOL_ID = v_school_id
   );

   dbms_output.put_line('Salaries updated for Computer Engineering employees successfully.');

EXCEPTION
   WHEN NO_DATA_FOUND THEN
      dbms_output.put_line('School "Computer Engineering" not found.');
   WHEN OTHERS THEN
      dbms_output.put_line('Error: ' || SQLERRM);
END;
/
commit;