-- ATM Simulator Database Setup Script
-- Run this script in MySQL to create the required database and tables

CREATE DATABASE IF NOT EXISTS bankmanagementsystem;
USE bankmanagementsystem;

-- Table for user signup information (Page 1)
CREATE TABLE IF NOT EXISTS signup (
    formno VARCHAR(20) PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    fname VARCHAR(50) NOT NULL,
    dob VARCHAR(20),
    gender VARCHAR(10),
    email VARCHAR(50),
    marital VARCHAR(20),
    address VARCHAR(100),
    city VARCHAR(30),
    pincode VARCHAR(10),
    state VARCHAR(30)
);

-- Table for additional user details (Page 2)
CREATE TABLE IF NOT EXISTS signup2 (
    formno VARCHAR(20) PRIMARY KEY,
    religion VARCHAR(20),
    category VARCHAR(20),
    income VARCHAR(30),
    education VARCHAR(30),
    occupation VARCHAR(30),
    pan VARCHAR(20),
    aadhar VARCHAR(20),
    scitizen VARCHAR(10),
    eaccount VARCHAR(10),
    FOREIGN KEY (formno) REFERENCES signup(formno)
);

-- Table for account details (Page 3)
CREATE TABLE IF NOT EXISTS signup3 (
    formno VARCHAR(20) PRIMARY KEY,
    atype VARCHAR(30),
    cardno VARCHAR(20) UNIQUE NOT NULL,
    pin VARCHAR(10) NOT NULL,
    facility VARCHAR(200),
    FOREIGN KEY (formno) REFERENCES signup(formno)
);

-- Table for login credentials
CREATE TABLE IF NOT EXISTS login (
    formno VARCHAR(20),
    cardno VARCHAR(20) PRIMARY KEY,
    pin VARCHAR(10) NOT NULL,
    FOREIGN KEY (formno) REFERENCES signup(formno)
);

-- Table for banking transactions
CREATE TABLE IF NOT EXISTS bank (
    pin VARCHAR(10),
    date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    mode VARCHAR(20) NOT NULL,
    amount VARCHAR(20) NOT NULL,
    INDEX idx_pin (pin)
);

-- Insert sample data for testing
INSERT IGNORE INTO signup VALUES 
('1000', 'Test User', 'Test Father', '01/01/1990', 'Male', 'test@email.com', 'Single', 'Test Address', 'Test City', '123456', 'Test State');

INSERT IGNORE INTO signup2 VALUES 
('1000', 'Hindu', 'General', '<2,50,000', 'Graduate', 'Salaried', 'ABCDE1234F', '123456789012', 'No', 'No');

INSERT IGNORE INTO signup3 VALUES 
('1000', 'Saving Account', '1234567890123456', '1234', 'ATM Card Internet Banking');

INSERT IGNORE INTO login VALUES 
('1000', '1234567890123456', '1234');

-- Insert sample transaction for testing
INSERT IGNORE INTO bank VALUES 
('1234', NOW(), 'Deposit', '1000');

COMMIT;

-- Display success message
SELECT 'Database setup completed successfully!' as Status;
SELECT 'Test Card Number: 1234567890123456' as TestCredentials;
SELECT 'Test PIN: 1234' as TestPIN;