-- HCL SQL Assessment 3
-- Part E: Transactions and ACID

USE hcl_sql_assessment;


-- Create Account table for transaction practice

CREATE TABLE IF NOT EXISTS Account (
                                       Account_ID INT PRIMARY KEY,
                                       Account_Name VARCHAR(100) NOT NULL,
    Balance DECIMAL(12,2) NOT NULL CHECK (Balance >= 0)
    ) ENGINE=InnoDB;


-- Insert sample account records

INSERT INTO Account
(Account_ID, Account_Name, Balance)
VALUES
    (1, 'Account A', 20000),
    (2, 'Account B', 10000);

SELECT * FROM Account;


-- Q35: Transfer 5000 from Account A to Account B

START TRANSACTION;

UPDATE Account
SET Balance = Balance - 5000
WHERE Account_ID = 1;

UPDATE Account
SET Balance = Balance + 5000
WHERE Account_ID = 2;

COMMIT;

SELECT * FROM Account;


-- Q36: COMMIT and ROLLBACK

-- COMMIT permanently saves transaction changes.
-- ROLLBACK cancels uncommitted transaction changes.

START TRANSACTION;

UPDATE Account
SET Balance = Balance - 2000
WHERE Account_ID = 1;

-- Display temporary balance

SELECT * FROM Account;

ROLLBACK;

-- Display restored balance

SELECT * FROM Account;


-- Q37: ACID Properties

-- Atomicity:
-- All operations must succeed, or none are saved.

-- Consistency:
-- Database rules and constraints must be maintained.

-- Isolation:
-- Concurrent transactions should not interfere incorrectly.

-- Durability:
-- Committed changes remain saved after system failure.


-- Q38: Dirty Read

-- A dirty read occurs when a transaction reads
-- uncommitted changes from another transaction.

-- READ COMMITTED prevents dirty reads.

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;


-- Q39: READ COMMITTED vs SERIALIZABLE

-- READ COMMITTED:
-- Reads only committed data.

-- SERIALIZABLE:
-- Provides stronger isolation by making concurrent
-- transactions behave like sequential transactions.

SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;


-- Q40: Failed transaction recovery

START TRANSACTION;

UPDATE Account
SET Balance = Balance - 1000
WHERE Account_ID = 1;

-- Simulate cancellation of an incomplete transaction.

ROLLBACK;

SELECT * FROM Account;

-- Restore default MySQL isolation level

SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;