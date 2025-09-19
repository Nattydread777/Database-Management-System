-- ===========================================
-- Assignment: Build a Complete Database Management System
-- Use Case: Library Management System
-- ===========================================

-- Step 1: Create the Database
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;

-- ===========================================
-- Step 2: Create Tables with Constraints
-- ===========================================

-- 1. Users Table
CREATE TABLE Users (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15)
);

-- 2. Books Table
CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(150) NOT NULL,
    Author VARCHAR(100) NOT NULL,
    ISBN VARCHAR(20) UNIQUE NOT NULL,
    PublishedYear INT
);

-- 3. Borrow Table (Junction Table for Many-to-Many Relationship)
CREATE TABLE Borrow (
    BorrowID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    BookID INT NOT NULL,
    BorrowDate DATE NOT NULL,
    ReturnDate DATE,
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

-- Optional: Prevent the same user from borrowing the same book on the same day
ALTER TABLE Borrow
ADD CONSTRAINT unique_user_book UNIQUE (UserID, BookID, BorrowDate);

-- ===========================================
-- End of Database Design
-- ===========================================
