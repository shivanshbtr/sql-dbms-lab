set SERVEROUTPUT on;
set verify off;
DECLARE
    Bas_sal number;
BEGIN
    Bas_Sal := &Basic_Salary;
    dbms_output.put_line('Gross Salary = ' || (Bas_Sal*1.6));
END;
/
undefine Basic_Salary;