-- Create Doctor table for DentalClinic
-- Run this SQL on your DentalClinic database

IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Doctor')
BEGIN
    CREATE TABLE Doctor (
        id BIGINT PRIMARY KEY IDENTITY(1,1),
        name NVARCHAR(100) NOT NULL,
        specialization NVARCHAR(100),
        is_active BIT DEFAULT 1,
        created_at DATETIME DEFAULT GETDATE()
    );
    
    -- Insert sample doctors
    INSERT INTO Doctor (name, specialization) VALUES
        (N'Dr. Nguyễn Văn A', N'Nha sĩ tổng quát'),
        (N'Dr. Trần Thị B', N'Nha sĩ chỉnh nha'),
        (N'Dr. Phạm Văn C', N'Nha sĩ thẩm mỹ'),
        (N'Dr. Lê Thị D', N'Nha sĩ trẻ em');
END
ELSE
BEGIN
    -- If table exists, add is_active column if missing
    IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='Doctor' AND COLUMN_NAME='is_active')
        ALTER TABLE Doctor ADD is_active BIT DEFAULT 1;
END

-- Verify doctors
SELECT * FROM Doctor WHERE is_active = 1;
