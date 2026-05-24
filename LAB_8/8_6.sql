SET SERVEROUTPUT ON;
set verify off;
DECLARE
    mks1 number;
    mks2 number;
    mks3 number;
    mks4 number;
    mks5 number;
BEGIN
    mks1 := &Marks_1;
    mks2 := &Marks_2;
    mks3 := &Marks_3;
    mks4 := &Marks_4;
    mks5 := &Marks_5;
    dbms_output.put_line('Average Of Entered marks is : ' || (mks1 + mks2 + mks3 + mks4 + mks5)/5);
END;
/
undefine Marks_1;
undefine Marks_2;
undefine Marks_3;
undefine Marks_4;
undefine Marks_5;