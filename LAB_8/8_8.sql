SET SERVEROUTPUT ON;
set verify off;
BEGIN
    FOR i IN reverse 1..10 LOOP
        DBMS_OUTPUT.PUT_LINE(i);
    END LOOP;
END;
/
