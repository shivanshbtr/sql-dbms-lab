SET SERVEROUTPUT ON;
set verify off;
DECLARE
    sec INT;
    hrs INT;
    mins INT;
    secs INT;
BEGIN
    sec := &Seconds;
    
    -- Calculate hours, minutes, and seconds correctly
    hrs := FLOOR(sec / 3600);
    mins := FLOOR((sec MOD 3600) / 60);
    secs := sec MOD 60;

    dbms_output.put_line('Required Conversion is...');
    dbms_output.put_line('Hours : ' || hrs);
    dbms_output.put_line('Minutes : ' || mins);
    dbms_output.put_line('Seconds : ' || secs);
END;
/
UNDEFINE Seconds;

