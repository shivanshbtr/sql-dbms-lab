-- Making Changes to some tables created in 3.1 for variety in outputs of queries of Lab 5

--employee...inserting some records
INSERT INTO EMPLOYEE VALUES (4, 'Lane', 'Sarah', 'P.', 'Matthew Lane', 'Grace Lane', 'F', DATE '2020-07-15', '789 Walnut St',
 'Boston', 'MA', 02101, 4567890123, 123456789);
INSERT INTO EMPLOYEE VALUES (5, 'Hanks', 'Tom', 'L.', 'Charles Hanks', 'Martha Hanks', 'M',DATE '2019-03-20', '456 Cedar Ave',
 'San Francisco', 'CA', 94105, 5678901234, 234567890);
INSERT INTO EMPLOYEE VALUES (6, 'Green', 'Emma', 'R.', 'Henry Green', 'Laura Green', 'F', DATE '2018-09-10', '123 Birch Blvd',
 'Seattle', 'WA', 98101, 6789012345, 345678901);
INSERT INTO EMPLOYEE VALUES (7, 'White', 'John', 'D.', 'Edward White', 'Sophia White', 'M', DATE '2021-02-01', '321 Pine St',
 'Austin', 'TX', 73301, 7890123456, 456789012);
INSERT INTO EMPLOYEE VALUES (8, 'Scott', 'Lisa', 'M.', 'George Scott', 'Anna Scott', 'F', DATE '2020-11-05', '654 Oak St',
 'Denver', 'CO', 80201, 8901234567, 567890123);
--for 5.5...adding supervisors to employee relation
ALTER TABLE EMPLOYEE ADD (EMP_SUPERVISOR_ID NUMBER);
UPDATE EMPLOYEE SET EMP_SUPERVISOR_ID = NULL WHERE ID IN (1, 4, 7);
UPDATE EMPLOYEE SET EMP_SUPERVISOR_ID = 1 WHERE ID IN (2, 3);
UPDATE EMPLOYEE SET EMP_SUPERVISOR_ID = 4 WHERE ID IN (5, 6);
UPDATE EMPLOYEE SET EMP_SUPERVISOR_ID = 7 WHERE ID = 8;

--school...altering some records
UPDATE SCHOOL SET name = 'Computer Engineering' where id = 1;
UPDATE SCHOOL SET name = 'Electronic Engineering' where id = 2;
UPDATE SCHOOL SET name = 'Mechanical Engineering' where id = 3;

--employee_alignment..updation due to inserted records in employee
ALTER TABLE EMPLOYEE_ALIGNMENT DROP CONSTRAINT SYS_C007342; --removing unique contraint from school_id
INSERT INTO EMPLOYEE_ALIGNMENT VALUES (4, 2);
INSERT INTO EMPLOYEE_ALIGNMENT VALUES (5, 1);
INSERT INTO EMPLOYEE_ALIGNMENT VALUES (6, 2);
INSERT INTO EMPLOYEE_ALIGNMENT VALUES (7, 3);
INSERT INTO EMPLOYEE_ALIGNMENT VALUES (8, 3);

--insert into employee_pay
INSERT INTO EMPLOYEE_PAY VALUES (4, 4);
INSERT INTO EMPLOYEE_PAY VALUES (5, 5);
INSERT INTO EMPLOYEE_PAY VALUES (6, 6);
INSERT INTO EMPLOYEE_PAY VALUES (7, 7);
INSERT INTO EMPLOYEE_PAY VALUES (8, 8);
