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

DROP DATABASE IF EXISTS users_db;
CREATE DATABASE users_db;
USE users_db;



/*
Constraints
PRIMARY KEY: A unique identifier for every row (cannot be NULL).
NOT NULL: Ensures a column cannot have an empty value.
UNIQUE: Ensures all values in a column are different.
DEFAULT: Sets a value if none is provided.
AUTO_INCREMENT: Automatically increases the ID number for every new row.


Variable
Data Type,Usage,Example
INT,Whole numbers,age INT
VARCHAR(N),Text (N = max length),name VARCHAR(100)
"DECIMAL(P, S)",Precise math/money,"price DECIMAL(10, 2)"
DATE,Calendar dates,birthday DATE
*/
CREATE TABLE users_tbl (
    users_id INT AUTO_INCREMENT PRIMARY KEY,
    users_first_name VARCHAR(50) NOT NULL, -- Added NOT NULL
    users_last_name VARCHAR(50) NOT NULL DEFAULT '', -- Added NOT NULL
    feeling BOOLEAN DEFAULT FALSE,
    registration_data DATE DEFAULT(CURRENT_DATE),
    CONSTRAINT unique_person UNIQUE (users_first_name, users_last_name)
);

INSERT IGNORE INTO users_tbl (users_first_name) 
	VALUES 
		("Airone"),
        ("Janice"),
        ("Ramon");
        
INSERT IGNORE INTO users_tbl (users_first_name) 
	VALUES 
		("Airone"),
        ("Janice"),
        ("Ramon");
        
/*


Operator,Description,Example
=,Equal to,WHERE age = 25
<> or !=,Not equal to,WHERE status != 'cancelled'
>,Greater than,WHERE price > 100
<,Less than,WHERE quantity < 5
>=,Greater than or equal to,WHERE score >= 50
<=,Less than or equal to,WHERE days <= 30

SELECT * FROM products
WHERE color = 'Red' AND price < 50;
*/
        
SELECT * FROM users_tbl;
SELECT users_first_name, users_last_name 
	FROM users_tbl 
		AS new_users_information;


SELECT users_first_name AS new_first_name  FROM users_tbl 
	WHERE users_first_name 
		LIKE 'a%' OR  'A%'; #Will get Like Firstname that Starts with A 
				#Others are like  ends wiht A 'a%';
					#Other is '%or%' anywhere or in the midde
                    
SELECT users_first_name AS new_first_name_using 
	FROM users_tbl
		WHERE users_id BETWEEN 1 AND 2;

SELECT users_first_name AS new_first_name_using 
	FROM users_tbl
		WHERE users_id IN (1,2);
        
SELECT users_first_name AS first_name_ni_crush
	FROM users_tbl
		AS si_crush
			WHERE users_first_name = "Airone"
				AND
					feeling IS TRUE ;


CREATE TABLE crush_list (
crush_id INT AUTO_INCREMENT PRIMARY KEY,
crush_first_name VARCHAR(50) NOT NULL 
);

INSERT INTO crush_list (crush_first_name)
	SELECT users_first_name 
		FROM users_tbl 
			WHERE users_first_name ="Airone";

SELECT * FROM crush_list;




#ADDIN new In the Column

/* This is for the ADD */
ALTER TABLE users_tbl ADD nick_name VARCHAR(50);
/* This is for the DROP */
ALTER TABLE users_tbl DROP COLUMN nick_name;


#MODIFYINGS
/* MOdify the Datatype/ variable */
ALTER TABLE employees
MODIFY COLUMN salary DECIMAL(10, 2);
ALTER TABLE users_tbl MODIFY COLUMN feeling INT RENAME COLUMN feeling to mobile_number;

/*Renaming the Column*/
ALTER TABLE users_tbl RENAME COLUMN feeling TO mobile_number;
ALTer Table users_tbl RENAME formal_user_tbl;


-- Wipes all data, keeps the table structure
TRUNCATE TABLE employees;

SELECT * FROM formal_user_tbl;


-- How many products are in the table? (Result: 4)
SELECT COUNT(*) FROM products;

-- How many products are in the 'Electronics' category? (Result: 2)
SELECT COUNT(*) FROM products
WHERE category = 'Electronics';




-- SELECT column_name(s)
-- FROM table_name
-- WHERE condition
-- GROUP BY column_name(s)
-- ORDER BY column_name(s);

SELECT category, AVG(price) as avg_price
FROM products
GROUP BY category;

-- Finds the lowest price
-- SELECT MIN(price) FROM orders;

-- Finds the highest price
-- SELECT MAX(price) FROM orders;

-- Counts how many orders were made
-- SELECT COUNT(order_id) FROM orders;

-- Finds the average price of all orders
-- SELECT AVG(price) FROM orders;

-- Adds all prices together for total revenue
-- SELECT SUM(price) FROM orders;



SELECT * FROM users_tbl2
	WHERE numbers =(SELECT MIN(numbers) FROM users_tbl2);
    
INSERT IGNORE INTO users_tbl2(numbers) 
	SELECT MIN(numbers) FROM users_tbl2
		WHERE users_last_name LIKE 'a%';

#############################################################
#CHAPTER 2
CREATE TABLE list_tbl 
	(
    list_id INT PRIMARY KEY AUTO_INCREMENT,
    list_name VARCHAR(50) NOT NULL,
    list_price INT NOT NULL
    );
    
INSERT  INTO list_tbl(
	list_name,
    list_price
)	VALUES
	("Soft Drinks", 19),
    ("Chocolate", 20);

INSERT IGNORE INTO list_tbl(list_name)
	VALUES 
		("Uknown ITEM");

SELECT * FROM list_tbl AS Before_asc;
SELECT column_name AS new_name
FROM table_name;
SELECT * FROM list_tbl ORDER BY list_name ASC;
SELECT * FROM list_tbl ORDER By list_name DESC;


SELECT	list_name, 
	list_price * 0.10 + list_price
		AS new_price_list 
			FROM list_tbl;

SELECT * FROM list_tbl LIMIT 1;
###################################################################
CREATE TABLE Orders (
    OrderID int NOT NULL,
    OrderNumber int NOT NULL,
    PersonID int,
    PRIMARY KEY (OrderID),
    CONSTRAINT FK_PersonOrder FOREIGN KEY (PersonID)
    REFERENCES Persons(PersonID) ON DELETE RESTRICT  -- <--- It goes here
);



ALTER TABLE Orders
ADD FOREIGN KEY (PersonID) REFERENCES Persons(PersonID);

--To allow naming of a FOREIGN KEY constraint, and for defining a FOREIGN KEY constraint on multiple columns, use the following SQL syntax:
ALTER TABLE Orders
ADD CONSTRAINT FK_PersonOrder
FOREIGN KEY (PersonID) REFERENCES Persons(PersonID);


ALTER TABLE Orders
DROP FOREIGN KEY FK_PersonOrder;
















###################################################################
DROP DATABASE IF EXISTS practice_db;
CREATE DATABASE practice_db;
#practice case
USE practice_db;

CREATE TABLE user_tb(
users_id INT AUTO_INCREMENT PRIMARY KEY,
users_first_name VARCHAR(50) NOT NULL,
users_last_name VARCHAR(50) NOT NULL DEFAULT '',
users_email VARCHAR(100) NOT NULL UNIQUE
);


-- CREATE TABLE user_personal_id(
-- 	personal_id INT AUTO_INCREMENT PRIMARY KEY,
-- 	users_id INT,
-- 	FOREIGN KEY (users_id) REFERENCES user_tb(users_id)
-- );

CREATE TABLE user_personal_id_tb(
	personal_id INT AUTO_INCREMENT PRIMARY KEY,
    department VARCHAR(50) NOT NULL,
	users_id INT,
	CONSTRAINT fk_user_id FOREIGN KEY (users_id) REFERENCES user_tb(users_id) ON DELETE CASCADE
);


INSERT IGNORE INTO  user_tb (users_first_name, users_last_name, users_email)
	VALUES 
		("John", "Doe", "john.doe@example.com"), #id 1
		("Jane", "Smith", "jane.smith@example.com"), #id 2
		("Alice", "Johnson", "alice.johnson@example.com"), #id 3
        ("Bob", "Brown", "bob.brown@example.com"); #id 4
		

Insert  INTO user_personal_id_tb (users_id, department)
	VALUES 
		(1, "CIS"), #personal_id 1
		(2, "CIS"), #personal_id 2
		(3, "CIS"), #personal_id 3
        (null, "CAS"); 
   
        

SELECT * FROM user_personal_id_tb;
SELECT * FROM user_tb;

SELECT * FROM user_personal_id_tb INNER JOIN user_tb
ON user_personal_id_tb.users_id = user_tb.users_id;

SELECT p.personal_id, p.users_id, u.users_first_name, u.users_last_name
FROM user_personal_id_tb AS p, user_tb AS u
WHERE p.users_id = u.users_id;

SELECT user_personal_id_tb.personal_id, user_personal_id_tb.users_id, user_tb.users_first_name, user_tb.users_last_name
FROM user_personal_id_tb 
INNER JOIN user_tb ON user_personal_id_tb.users_id = user_tb.users_id;

-- Instead of: ON user_personal_id_tb.users_id = user_tb.users_id
-- You can write:
SELECT * FROM user_personal_id_tb 
INNER JOIN user_tb 
    USING (users_id);

SELECT * 
FROM user_personal_id_tb 
LEFT JOIN user_tb
ON user_personal_id_tb.users_id = user_tb.users_id;


SELECT * 
FROM user_personal_id_tb 
RIGHT JOIN user_tb
ON user_personal_id_tb.users_id = user_tb.users_id;

SELECT * 
FROM user_personal_id_tb 
RIGHT JOIN user_tb
ON user_personal_id_tb.users_id = user_tb.users_id
WHERE user_personal_id_tb.department IS NOT NULL;

SELECT * FROM user_personal_id_tb 
CROSS JOIN user_tb;



SELECT 
    t1.users_id AS User1_ID, 
    t2.users_id AS User2_ID, 
    t1.department
FROM user_personal_id_tb AS t1
INNER JOIN user_personal_id_tb AS t2 
    ON t1.department = t2.department 
    AND t1.personal_id != t2.personal_id;
    
    
    
    
USE practice_db;

-- Step 1: Create the table
CREATE TABLE employees (    
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    manager_id INT
);

-- Step 2: Insert our people
INSERT INTO employees (emp_id, emp_name, manager_id) 
VALUES 
    (1, 'Alice (The CEO)', NULL),   -- Alice has no manager, she's the boss
    (2, 'Bob (Manager)', 1),        -- Bob reports to Alice (ID 1)
    (3, 'Charlie (Worker)', 2),     -- Charlie reports to Bob (ID 2)
    (4, 'Diana (Worker)', 2);       -- Diana also reports to Bob (ID 2)
    
    
    -- Step 3: Run the Self Join
SELECT 
    worker.emp_name AS Worker_Name,
    manager.emp_name AS Manager_Name
FROM employees AS worker
INNER JOIN employees AS manager
    ON worker.manager_id = manager.emp_id;























---- ACTIVITY 2.4: JOINS PRACTICE

-- Setup: Create and use a new database for this practice
DROP DATABASE IF EXISTS library_db;
CREATE DATABASE library_db;
USE library_db;

-- ==========================================
-- STEP 1: CREATE TABLES & INSERT DATA
-- ==========================================

-- Create the books table
CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre VARCHAR(50)
);

-- Create the borrowers table
CREATE TABLE borrowers (
    borrower_id INT PRIMARY KEY,
    borrower_name VARCHAR(50),
    book_id INT
);

-- Insert 4 books
INSERT INTO books (book_id, title, genre) VALUES
    (1, 'Dune', 'Sci-Fi'),
    (2, 'The Hobbit', 'Fantasy'),
    (3, '1984', 'Dystopian'),
    (4, 'Atomic Habits', 'Non-Fiction'); 

-- Insert 4 borrowers
INSERT INTO borrowers (borrower_id, borrower_name, book_id) VALUES
    (101, 'Alex', 1),
    (102, 'Jordan', 2),
    (103, 'Taylor', 3),
    (104, 'Casey', NULL); 


-- ==========================================
-- STEP 2: THE JOIN QUERIES
-- ==========================================

-- Task A: The INNER JOIN (Active readers with a Sci-Fi book)
SELECT 
    borrowers.borrower_name, 
    books.title
FROM borrowers
INNER JOIN books 
    ON borrowers.book_id = books.book_id
WHERE books.genre = 'Sci-Fi';

-- Task B: The LEFT JOIN (Inactive borrowers with NO books)
SELECT 
    borrowers.borrower_name
FROM borrowers
LEFT JOIN books 
    ON borrowers.book_id = books.book_id
WHERE borrowers.book_id IS NULL;

-- Task C: The RIGHT JOIN (Books currently sitting on the shelf)
SELECT 
    books.title, 
    books.genre
FROM borrowers
RIGHT JOIN books 
    ON borrowers.book_id = books.book_id
WHERE borrowers.borrower_id IS NULL;

-- Task D: The CROSS JOIN (All possible recommendations for Alex)
SELECT 
    borrowers.borrower_name, 
    books.title AS recommended_book
FROM borrowers
CROSS JOIN books
WHERE borrowers.borrower_name = 'Alex';






 -- Method 1 
 START TRANSACTION;

 UPDATE accounts
 SET balance = balance - 100
 WHERE account_id = 1;

COMMIT;


--Method 2 
-- Method 2 (Alias)
BEGIN;
UPDATE accounts
SET balance = balance + 1000
WHERE account_id = 2;
COMMIT;




--METHOD 3
-- Method 3 (Disable Auto Commit)
SET autocommit = 0;

UPDATE students
SET grade = 95
WHERE student_id = 1;

UPDATE students
SET grade = 98
WHERE student_id = 2;

COMMIT;

-- Re-enable Auto Commit
SET autocommit = 1;



---------------------------------
--ROLL BACK
Scenario:
RAUL wants to transfer ₱1,000 to AIRONE.
However, the second transaction fails due to a system error.

START TRANSACTION;

UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1;

-- System Error Occurred
ROLLBACK;


| Before         | After ROLLBACK |
| -------------- | -------------- |
| RAUL = ₱10,000 | ₱10,000        |
| AIRONE = ₱5,000 | ₱5,000         |

Since the transaction was rolled back, none of the changes were save







--SAVE POINT 
Scenario:
The bank has already deducted the money from 
RAUL but wants to create a checkpoint before depositing it to AIRONE.

START TRANSACTION;

UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1;

SAVEPOINT TransferStarted;

| Account | Balance |
| ------- | ------: |
| RAUL    |  ₱9,000 |
| AIRONE   |  ₱5,000 |

The savepoint acts as a checkpoint.








-- ROLL BACK SAVE POINT 
Suppose the deposit to AIRONE fails.

START TRANSACTION;
UPDATE accounts
SET balance = balance + 1000
WHERE account_id = 2;

-- Error Occurred

ROLLBACK TO SAVEPOINT TransferStarted;
| Account | Balance |
| ------- | ------: |
| RAUL    |  ₱9,000 |
| AIRONE   |  ₱5,000 |

Only the statements after the savepoint are undone.
Anything before the savepoint remains.





START TRANSACTION;

UPDATE orders
SET status = 'Processing'
WHERE order_id = 1;

SAVEPOINT OrderProcessed;

UPDATE inventory
SET quantity = quantity - 5
WHERE product_id = 1;

-- Inventory Error

ROLLBACK TO SAVEPOINT OrderProcessed;

COMMIT;


✔ Order Status = Processing
❌ Inventory remains unchanged.



RELEASE SAVEPOINT OrderProcessed;
--Simply Removes the savepoint and does not undo any changes made before it.





START TRANSACTION;

UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1;

SAVEPOINT BeforeDeposit;

UPDATE accounts
SET balance = balance + 1000
WHERE account_id = 2;

-- Something went wrong

ROLLBACK TO SAVEPOINT BeforeDeposit;


COMMIT;

RELEASE SAVEPOINT BeforeDeposit;




-- Basic Nginx code
--1. C:\nginx\conf\nginx.conf
-- 2. http {

--}


--Code 
-- http {

--     upstream laravel_servers {

--         server 192.168.1.10;

--         server 192.168.1.11;

--     }

--     server {

--         listen 80;

--         location / {

--             proxy_pass http://laravel_servers;

--         }

--     }

-- }

--PROXY  php artisan server
-- php artisan serve --host=0.0.0.0 --port=8000





1. Nginx (Current Active Connections) ✅

Nginx can show how many connections it currently has.

Example:

location /nginx_status {
    stub_status;
    allow 192.168.1.0/24;
    deny all;
}

Then visit

http://192.168.1.20/nginx_status

You might see:

Active connections: 23

server accepts handled requests
1000 1000 5000

Reading: 2
Writing: 5
Waiting: 16

This is one way to monitor load.

2. Limit the number of connections (Yes!)

Nginx can reject users after a limit.

Example:

limit_conn_zone $binary_remote_addr zone=addr:10m;

server {

    location / {

        limit_conn addr 1;

        proxy_pass http://laravel_servers;

    }

}

This means:

One IP

↓

Only ONE connection

The second connection gets

503 Service Unavailable
3. Limit Request Rate

Example

limit_req_zone $binary_remote_addr zone=one:10m rate=5r/s;

Means

One user

↓

Maximum

5 Requests

per second

Very useful against spam or DDoS attacks.
















Option 1 (My Favorite) - microtime()

Before querying:

$start = microtime(true);

Run your query:

$students = Student::where('lastname', 'Seika')->get();

After the query:

$end = microtime(true);

$executionTime = ($end - $start) * 1000;

Pass it to the view:

return view('students.index', [
    'students' => $students,
    'executionTime' => round($executionTime, 2)
]);
Blade
<div class="alert alert-info">
    Query Time:
    <strong>{{ $executionTime }} ms</strong>
</div>

Students immediately see

Without Index

Query Time

1548.23 ms

Then

Create Index

CREATE INDEX idx_lastname
ON students(lastname);

Search again

Query Time

18.43 ms

The difference becomes obvious.

Option 2 - Laravel Query Log

Laravel can also tell you the SQL time.

DB::enableQueryLog();

$students = Student::where('lastname','Seika')->get();

dd(DB::getQueryLog());

Output

[
    [
        "query" => "...",
        "time" => 14.51
    ]
]

Laravel already measures it.

Option 3 - Laravel Debugbar (Development)

Install

composer require barryvdh/laravel-debugbar --dev

Then at the bottom of your page

Queries: 1

Duration: 12.45 ms

Memory

Timeline




CORS