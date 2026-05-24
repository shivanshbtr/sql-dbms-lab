CREATE TABLE Restaurant (Customer_ID VARCHAR(255) Primary Key, Booking_ID integer not null, Restaurant_Table_Number integer not null,
Order_number integer not null, Menu VARCHAR(100) not null, Ingredients VARCHAR(100) not null, Staff_Name VARCHAR(25) not null,
Billing_Amount integer not null);
    
CREATE TABLE Hospital (Patient_ID integer primary key, Doctor_ID integer not null, Disease_Name varchar(25) not null,
Hospital_Name varchar(25) not null, Billing_Amount integer not null);
    
CREATE TABLE Car_Service (Car_Number integer primary key, Customer_ID integer not null, Booking_ID integer not null,
Mechanic_Name varchar(20) not null, Billing_Amount integer not null);
 
CREATE TABLE Bank (Customer_ID integer primary key, Branch_Name varchar(20) not null, Account_Number integer not null,
Employee_ID integer not null, Transaction_Amount integer not null, Product_Name varchar(30) not null);