SET SERVEROUTPUT ON;
set verify off;
DECLARE
    num NUMBER;
    i NUMBER := 1;
BEGIN
    num := &Number;
    WHILE i <= 10 LOOP
        DBMS_OUTPUT.PUT_LINE(num || ' x ' || i || ' = ' || (num * i));
        i := i + 1;  -- Increment counter
    END LOOP;
END;
/
undefine Number;
