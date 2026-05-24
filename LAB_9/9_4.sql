CREATE OR REPLACE FUNCTION IsValidSchool(school_id IN NUMBER) RETURN BOOLEAN AS
   v_school_name SCHOOL.NAME%TYPE;
BEGIN
   SELECT NAME INTO v_school_name
   FROM SCHOOL
   WHERE ID = school_id;
   IF v_school_name IS NULL THEN
      RETURN FALSE;
   ELSE
      RETURN TRUE;
   END IF;
EXCEPTION
   WHEN NO_DATA_FOUND THEN
      -- School ID not found
      RETURN FALSE;
   WHEN OTHERS THEN
      -- Any other error
      dbms_output.put_line('Error: ' || SQLERRM);
      RETURN FALSE;
END;
/
SET SERVEROUTPUT ON;
set verify off;
DECLARE
   school_result BOOLEAN;
   sid NUMBER := &SCHOOL_ID;
BEGIN
   school_result := IsValidSchool(sid);

   IF school_result THEN
      dbms_output.put_line('The school has a valid name.');
   ELSE
      dbms_output.put_line('The school does not have a name or does not exist.');
   END IF;
END;
/
undefine SCHOOL_ID;
