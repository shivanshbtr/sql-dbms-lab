CREATE OR REPLACE TRIGGER trg_before_insert_employee
BEFORE INSERT ON EMPLOYEE
FOR EACH ROW
BEGIN
    -- making the trigger do something useful
   -- Ensuring name fields are capitalized
   :NEW.FIRST_NAME := INITCAP(:NEW.FIRST_NAME);
   :NEW.MIDDLE_NAME := INITCAP(:NEW.MIDDLE_NAME);
   :NEW.LAST_NAME := INITCAP(:NEW.LAST_NAME);

   -- Auto-filling hire date with current date if null
   IF :NEW.HIRE_DATE IS NULL THEN
      :NEW.HIRE_DATE := SYSDATE;
   END IF;
END;
/
