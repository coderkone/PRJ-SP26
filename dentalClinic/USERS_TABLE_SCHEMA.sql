-- Create Users table for DentalClinic
-- Run this SQL on your DentalClinic database

IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Users')
BEGIN
    CREATE TABLE Users (
        id BIGINT PRIMARY KEY IDENTITY(1,1),
        username NVARCHAR(100) NOT NULL UNIQUE,
        password_hash NVARCHAR(255) NOT NULL,
        role INT NOT NULL DEFAULT 1,
        status NVARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
        created_at DATETIME DEFAULT GETDATE(),
        updated_at DATETIME DEFAULT GETDATE()
    );
    
    -- Insert sample users (passwords should be hashed in production!)
    -- For testing: password = 123 (plain text - CHANGE IN PRODUCTION)
    INSERT INTO Users (username, password_hash, role, status) VALUES
        (N'admin', N'123', 1, N'ACTIVE'),
        (N'doctor1', N'123', 2, N'ACTIVE'),
        (N'reception', N'123', 3, N'ACTIVE');
    
    PRINT 'Users table created with sample data';
END
ELSE
BEGIN
    -- If table exists, add missing columns if any
    IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='Users' AND COLUMN_NAME='status')
        ALTER TABLE Users ADD status NVARCHAR(20) NOT NULL DEFAULT 'ACTIVE';
    
    IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='Users' AND COLUMN_NAME='password_hash')
        ALTER TABLE Users ADD password_hash NVARCHAR(255);
        
    PRINT 'Users table already exists - columns verified';
END

-- Verify users
SELECT id, username, role, status FROM Users WHERE status = 'ACTIVE';
