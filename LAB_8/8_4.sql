SET SERVEROUTPUT ON;
set verify off;
DECLARE
    f_name varchar(20);
    l_name varchar(20);
BEGIN
    f_name := '&First_Name';
    l_name := '&Last_Name';
    dbms_output.put_line('Full Name is : ' || l_name || ',' || f_name);
END;
/
undefine First_Name;
undefine Last_Name;