SET SERVEROUTPUT ON;
SET VERIFY OFF;

DECLARE
   num1 NUMBER := &First_Number;
   num2 NUMBER := &Second_Number;
   operator CHAR(1) := '&Operator';
   result NUMBER;

   -- User-defined exception
   ex_invalid_operator EXCEPTION;

BEGIN
   
   IF operator NOT IN ('+', '-', '*', '/') THEN
      RAISE ex_invalid_operator;
   END IF;

   IF operator = '+' THEN
      result := num1 + num2;
   ELSIF operator = '-' THEN
      result := num1 - num2;
   ELSIF operator = '*' THEN
      result := num1 * num2;
   ELSIF operator = '/' THEN
      result := num1 / num2; 
   END IF;

   dbms_output.put_line('Result: ' || result);

EXCEPTION
   WHEN ex_invalid_operator THEN
      dbms_output.put_line('Error: Invalid operator entered. Use +, -, *, or /');
   WHEN ZERO_DIVIDE THEN
      dbms_output.put_line('Error: Division by zero is not allowed.');
   WHEN OTHERS THEN
      dbms_output.put_line('An unexpected error occurred: ' || SQLERRM);
END;
/
undefine First_Number;
undefine Second_Number;
undefine Operator;

