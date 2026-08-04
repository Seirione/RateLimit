#Create a new Database
DROP DATABASE IF EXISTS Test_DataBase;
CREATE DATABASE Test_DataBase;

#AFTER Creating the database you should use the database
USE Test_DataBase;

#Create new Table
CREATE TABLE USERS (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    last_name VARCHAR(255) NOT NULL,
    first_name VARCHAR(255) NOT NULL,
    middle_name VARCHAR(255) NOT NULL,
    is_admin BOOLEAN NOT NULL DEFAULT FALSE
);

#Inserting in to the Table
INSERT INTO USERS (last_name, first_name, middle_name, is_admin) VALUES 
("BAUTISTA", "AIRONE POL", "GUINANGAN",false),
("QUIMSON", "JR JAYSON", "M", true);  -- Replace "MIDDLE NAME 2" with the actual middle name

#Showing Select ALL table
SELECT * FROM USERS;
-- %or% , a%o
-- SELECT * FROM USERS WHERE is_admin = true AND last_name="%B" OR first_name="C%";
-- SELECT * FROM USERS WHERE is_admin = true AND last_name LIKE "%B" OR first_name LIKE "C%";
-- SELECT * FROM USER WHERE NOT is_admin = false;

#Showing Data Ascending and Descending ORder
#We use Multiple Table where in the primary arrangment is basis on 
#Sa Lsat name para pag may 2 parehas then it will use the second instead
SELECT * FROM USERS ORDER BY last_name ASC, first_name DESC;
SELECT * FROM USERS ORDER BY last_name DESC, first_name ASC;


# IS NULL|| IS NOT NULL
SELECT * FROM USERS WHERE last_name IS NULL;
SELECT * FROM USERS WHERE last_name IS NOT NULL;

SET SQL_SAFE_UPDATES = 0;
#UPDATE 
UPDATE USERS SET last_name="New_Bautista" WHERE last_name ="BAUTISTA";
UPDATE your_table 
SET last_name = 'NewLastName' 
WHERE id = your_id;

SELECT * FROM USERS;

#DELETE 
DELETE FROM Customers WHERE CustomerName='Alfreds Futterkiste';




#Additional Knowledge Inner Joins 
SELECT Orders.OrderID, Customers.CustomerName, Orders.OrderDate
FROM Orders
INNER JOIN Customers ON Orders.CustomerID=Customers.CustomerID;



#"Select the order ID, customer name, and order date from the Orders table where the customer ID in the Orders table matches the customer ID in the Customers table. 
#If there is a match, show the customer name."


-- CREATE TABLE users (
--     user_id INT PRIMARY KEY,
--     username VARCHAR(50));

#Eto ung when we want to put FOREIGN key or relation to another table
-- CREATE TABLE user_profiles (
--     profile_id INT PRIMARY KEY,
--     user_id INT UNIQUE,
--     profile_data VARCHAR(255),
--     FOREIGN KEY (user_id) REFERENCES users(user_id));

