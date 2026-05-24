--making few changes to get output in further queries..

--Adding new employees in database
INSERT INTO employee VALUES (9, 'Brown', 'Andrew', 'T.', 'David Brown', 'Linda Brown', 'M', TO_DATE('10-05-21', 'DD-MM-YY'),
'567 Elm St', 'Chicago', 'IL', 60607, 5551234567, 999888777, 7); --Andrew T. Brown
INSERT INTO employee VALUES (10, 'Marsh', 'Rod', 'K.', 'William Marsh', 'Diana Marsh', 'M', TO_DATE('12-03-19', 'DD-MM-YY'),
'789 Ash St', 'Boston', 'MA', 2105, 5552345678, 888777666, NULL); --Rod k. Marsh
INSERT INTO employee VALUES (128433, 'Garner', 'Stanely', 'J.', 'Robert Garner', 'Emma Garner', 'M', TO_DATE('15-07-20', 'DD-MM-YY'),
'321 Willow St', 'San Francisco', 'CA', 94110, 5553456789, 777666555, 1); --Stanely J. Garner
INSERT INTO employee VALUES (12, 'Houston', 'Larry', 'M.', 'Michael Houston', 'Olivia Houston', 'M', TO_DATE('20-11-18', 'DD-MM-YY'),
'654 Birch St', 'Los Angeles', 'CA', 90002, 5554567890, 666555444, 4); --Larry M. Houston

--introducing school of civil engineering
INSERT INTO school VALUES(4,'Civil Engineering');

--adding working time(work_time, in hours) for each employess in employee_alignment table
ALTER TABLE employee_alignment ADD work_time number;
UPDATE employee_alignment SET work_time = 5 WHERE EMPLOYEE_ID = 1;  -- John Smith
UPDATE employee_alignment SET work_time = 4 WHERE EMPLOYEE_ID = 2;  -- Jane Doe
UPDATE employee_alignment SET work_time = 3 WHERE EMPLOYEE_ID = 3;  -- Michael Brown
UPDATE employee_alignment SET work_time = 6 WHERE EMPLOYEE_ID = 4;  -- Sarah Lane
UPDATE employee_alignment SET work_time = 7 WHERE EMPLOYEE_ID = 5;  -- Tom Hanks
UPDATE employee_alignment SET work_time = 5 WHERE EMPLOYEE_ID = 6;  -- Emma Green
UPDATE employee_alignment SET work_time = 2 WHERE EMPLOYEE_ID = 7;  -- John White
UPDATE employee_alignment SET work_time = 3 WHERE EMPLOYEE_ID = 8;  -- Lisa Scott 

--school mapping for new employees
iNSERT INTO employee_alignment VALUES(9,4,4); -- Andrew Brown
iNSERT INTO employee_alignment VALUES(10,4,2); -- Rod Marsh
iNSERT INTO employee_alignment VALUES(128433,4,6); -- Stanely Garner
iNSERT INTO employee_alignment VALUES(12,1,3); -- Larry Houston

--assigning jobs to new employees
INSERT INTO job VALUES(9, 'Andrew T. Brown', 'Professor', 80000, NULL);
INSERT INTO job VALUES(10, 'Rod k. Marsh', 'System Administrator', 120000, 10000);
INSERT INTO job VALUES(11, 'Stanely J. Garner', 'Professor', 78000, 5000);
INSERT INTO job VALUES(12, 'Larry M. Houston', 'Associate Professor', 80000, 4000);

--job mapping for new employees
INSERT INTO employee_pay VALUES(9,9); -- Andrew Brown
INSERT INTO employee_pay VALUES(10,10); -- Rod Marsh
INSERT INTO employee_pay VALUES(128433,11); -- Stanely Garner
INSERT INTO employee_pay VALUES(12,12); -- Larry Houston

commit;
