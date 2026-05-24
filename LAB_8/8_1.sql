set serveroutput on;
set verify off; -- Prevents showing old/new substitution
--declration of variables
DECLARE
num1 number;
num2 number;
--begin-end block for execution of statements
BEGIN
num1 := &num1;
num2 := &num2;
dbms_output.put_line('Addition of Input Numbers: ' || (num1 + num2));
dbms_output.put_line('Subtraction of Input Numbers: ' || (num1 - num2));
dbms_output.put_line('Division of Input Numbers: ' || (num1 / num2));
dbms_output.put_line('Multiplication of Input Numbers: ' || (num1 * num2));
END;
/
-- Clear values after execution so next run prompts again
UNDEFINE num1;
UNDEFINE num2;


