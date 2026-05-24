SET SERVEROUTPUT ON;
set verify off;
DECLARE
    curr int;
    dem_100 int;
    dem_50 int;
    dem_10 number;
BEGIN
    curr := &Currency;
    dem_100 := trunc(curr/100);
    dem_50 := trunc((curr - (dem_100*100))/50);
    dem_10 := (curr - dem_100*100 - dem_50*50)/10;
    dbms_output.put_line('Number Of 100 Denominations : ' || dem_100);
    dbms_output.put_line('Number Of 50 Denominations : ' || dem_50);
    dbms_output.put_line('Number Of 10 Denominations : ' || dem_10);
END;
/

undefine Currency;
