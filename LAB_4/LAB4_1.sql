-- Making Changes to some tables created in 3.1 for variety in outputs of queries of Lab 4
-- product table
INSERT INTO PRODUCT VALUES (6, 'Desktop PC', 'Custom-built desktop for gaming', 'Available', DATE '2023-09-15', 'Indiana D',
DATE '2023-10-01', 'Michigan R', 150000.00, DATE '2023-10-05');
INSERT INTO PRODUCT VALUES (7, 'VR Headset', 'Advanced VR headset for immersive experience', 'Available', DATE '2024-01-10',
'Ohio D', DATE '2024-01-20', 'Illinois M', 1500.00, DATE '2024-01-25');
INSERT INTO PRODUCT VALUES (8, 'Printer', 'High-quality color printer', 'Available', DATE '2024-01-15', 'Ohio D', DATE '2024-02-01',
'Michigan R', 5000.00, DATE '2024-02-05');
INSERT INTO PRODUCT VALUES (9, 'Monitor', '4K Ultra HD monitor', 'Out of Stock', DATE '2023-08-10', 'Indiana D', DATE '2023-08-20',
'Ohio D', 2000.00, DATE '2023-08-25');
INSERT INTO PRODUCT VALUES (10, 'Router', 'High-speed Wi-Fi router', 'Available', DATE '2024-02-01', 'Michigan R', DATE '2024-02-10',
'Illinois M', 800.00, DATE '2024-02-15');

--job table
ALTER TABLE JOB MODIFY BONUS NUMBER(8,2) NULL;
INSERT INTO JOB VALUES (4, 'Sarah P. Lane', 'Project Manager', 110000, 15000);
INSERT INTO JOB VALUES (5, 'Tom L. Hanks', 'Software Engineer', 95000, NULL);
INSERT INTO JOB VALUES (6, 'Emma R. Green', 'Quality Analyst', 45000, 2000);
INSERT INTO JOB VALUES (7, 'John D. White', 'System Administrator', 120000, 10000);
INSERT INTO JOB VALUES (8, 'Lisa M. Scott', 'Technical Architect', 105000, NULL);