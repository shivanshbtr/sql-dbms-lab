set serveroutput on;
set verify off;
declare
num1 number;
num2 number;
swap number;
BEGIN
num1 := &Enter_Number_1;
num2 := &Enter_Number_2;
dbms_output.put_line('Before Swapping....');
dbms_output.put_line('Num1: ' || num1);
dbms_output.put_line('Num2: ' || num2);
swap := num1; num1 := num2; num2 := swap;
dbms_output.put_line('After Swapping....');
dbms_output.put_line('Num1: ' || num1);
dbms_output.put_line('Num2: ' || num2);
END;
/
undefine Enter_Number_1
undefine Enter_Number_2