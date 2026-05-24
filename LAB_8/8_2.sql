set serveroutput on;
set verify off;
declare
num1 number;
BEGIN
num1 := &num;
dbms_output.put_line('Square of Input Number: ' || (num1 * num1));
dbms_output.put_line('Cube of Input Number: ' || (num1 * num1 * num1));
dbms_output.put_line('Double of Input Number: ' || (2 * num1));
END;
/
undefine num1
