set serveroutput on;
set verify off;
CREATE OR REPLACE FUNCTION is_leap_year(year IN NUMBER) RETURN BOOLEAN AS
BEGIN
   IF ((year mod 400 = 0) OR (year mod 4 = 0 AND year mod 100 <> 0)) THEN
      RETURN TRUE;
   ELSE
      RETURN FALSE;
   END IF;
END;
/
DECLARE
    year number;
BEGIN
    year := &Year_To_Check;
    if (is_leap_year(year)) THEN
        Dbms_output.put_line('Entered Year is Leap Year');
    ELSE
        Dbms_output.put_line('Entered Year is not Leap Year');
    end if;
END;
/
undefine Year_To_Check;
