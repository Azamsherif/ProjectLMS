-- =============================================
-- ?? TEST SCRIPT - Verify Database Schema
-- ???? ?? ???? ??????? ??? ????? ??????????
-- =============================================

USE LMS;
GO

PRINT '========================================';
PRINT '   Testing Database Schema             ';
PRINT '========================================';
PRINT '';

-- Test Institutions table
PRINT '? Testing Institutions table...';
IF COL_LENGTH('Institutions', 'InstitutionId') IS NOT NULL
    AND COL_LENGTH('Institutions', 'Name') IS NOT NULL
    AND COL_LENGTH('Institutions', 'IsActive') IS NOT NULL
    AND COL_LENGTH('Institutions', 'CreatedAt') IS NOT NULL
BEGIN
    PRINT '  ? Institutions table structure is correct';
    PRINT '    Columns: InstitutionId, Name, IsActive, CreatedAt';
END
ELSE
    PRINT '  ? Institutions table has missing columns!';

IF COL_LENGTH('Institutions', 'Address') IS NOT NULL
    PRINT '  ??  WARNING: Address column exists (not in model)';

PRINT '';

-- Test InstructorProfiles table
PRINT '? Testing InstructorProfiles table...';
IF COL_LENGTH('InstructorProfiles', 'InstructorProfileId') IS NOT NULL
    AND COL_LENGTH('InstructorProfiles', 'UserId') IS NOT NULL
    AND COL_LENGTH('InstructorProfiles', 'Department') IS NOT NULL
    AND COL_LENGTH('InstructorProfiles', 'Bio') IS NOT NULL
BEGIN
    PRINT '  ? InstructorProfiles table structure is correct';
    PRINT '    Columns: InstructorProfileId, UserId, Department, Bio';
END
ELSE
    PRINT '  ? InstructorProfiles table has missing columns!';

IF COL_LENGTH('InstructorProfiles', 'OfficeHours') IS NOT NULL
    PRINT '  ??  WARNING: OfficeHours column exists (not in model)';
IF COL_LENGTH('InstructorProfiles', 'OfficeLocation') IS NOT NULL
    PRINT '  ??  WARNING: OfficeLocation column exists (not in model)';

PRINT '';

-- Test StudentProfiles table
PRINT '? Testing StudentProfiles table...';
IF COL_LENGTH('StudentProfiles', 'StudentProfileId') IS NOT NULL
    AND COL_LENGTH('StudentProfiles', 'UserId') IS NOT NULL
    AND COL_LENGTH('StudentProfiles', 'StudentIdNumber') IS NOT NULL
    AND COL_LENGTH('StudentProfiles', 'Gpa') IS NOT NULL
    AND COL_LENGTH('StudentProfiles', 'AdmissionDate') IS NOT NULL
BEGIN
    PRINT '  ? StudentProfiles table structure is correct';
    PRINT '    Columns: StudentProfileId, UserId, StudentIdNumber, Gpa, AdmissionDate';
END
ELSE
    PRINT '  ? StudentProfiles table has missing columns!';

IF COL_LENGTH('StudentProfiles', 'Major') IS NOT NULL
    PRINT '  ??  WARNING: Major column exists (not in model)';
IF COL_LENGTH('StudentProfiles', 'EnrollmentYear') IS NOT NULL
    PRINT '  ??  WARNING: EnrollmentYear column exists (not in model)';

PRINT '';
PRINT '========================================';
PRINT '   Schema Verification Complete        ';
PRINT '========================================';
PRINT '';

-- Show actual table structure
PRINT '?? Actual Table Structures:';
PRINT '';

PRINT '? Institutions:';
SELECT 
    COLUMN_NAME AS ColumnName,
    DATA_TYPE AS DataType,
    IS_NULLABLE AS Nullable
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Institutions'
ORDER BY ORDINAL_POSITION;

PRINT '';
PRINT '? InstructorProfiles:';
SELECT 
    COLUMN_NAME AS ColumnName,
    DATA_TYPE AS DataType,
    IS_NULLABLE AS Nullable
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'InstructorProfiles'
ORDER BY ORDINAL_POSITION;

PRINT '';
PRINT '? StudentProfiles:';
SELECT 
    COLUMN_NAME AS ColumnName,
    DATA_TYPE AS DataType,
    IS_NULLABLE AS Nullable
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'StudentProfiles'
ORDER BY ORDINAL_POSITION;

GO
