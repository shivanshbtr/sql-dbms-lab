CREATE OR REPLACE PROCEDURE Prnn AS
BEGIN
   dbms_output.put_line('I am a PL/SQL expert.');
END;
/
set serveroutput on;
set verify off;
BEGIN
    Prnn;
END;
/

