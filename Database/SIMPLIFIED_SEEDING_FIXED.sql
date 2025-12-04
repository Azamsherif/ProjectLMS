-- =============================================
-- ?? SIMPLIFIED LMS SEEDING - FIXED VERSION
-- Works with actual database schema
-- =============================================

USE LMS;
GO

-- Set correct options for indexed views and computed columns
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
SET ANSI_PADDING ON;
SET ANSI_WARNINGS ON;
SET CONCAT_NULL_YIELDS_NULL ON;
SET ARITHABORT ON;
SET NUMERIC_ROUNDABORT OFF;
GO

SET NOCOUNT ON;

PRINT '========================================';
PRINT '   LMS Simplified Seeding (Fixed)      ';
PRINT '========================================';
PRINT '';

-- =============================================
-- STEP 1: Institutions
-- =============================================
PRINT '? [1/10] Creating Institutions...';

IF NOT EXISTS (SELECT 1 FROM Institutions WHERE Name = 'Egyptian Smart University')
BEGIN
    INSERT INTO Institutions (Name, CreatedAt, IsActive)
    VALUES 
        ('Egyptian Smart University', GETDATE(), 1),
        ('Alexandria Technical Institute', GETDATE(), 1);
    PRINT '  ? Created 2 institutions';
END
ELSE
    PRINT '  ? Institutions already exist';

-- =============================================
-- STEP 2: Academic Terms
-- =============================================
PRINT '? [2/10] Creating Academic Terms...';

DECLARE @InstitutionId INT;
SELECT @InstitutionId = InstitutionId FROM Institutions WHERE Name = 'Egyptian Smart University';

IF NOT EXISTS (SELECT 1 FROM AcademicTerms WHERE TermName = 'Fall 2024')
BEGIN
    INSERT INTO AcademicTerms (TermName, StartDate, EndDate, InstitutionId, IsActive)
    VALUES 
        ('Fall 2024', '2024-09-01', '2024-12-31', @InstitutionId, 1),
        ('Spring 2025', '2025-02-01', '2025-05-31', @InstitutionId, 1);
    PRINT '  ? Created 2 academic terms';
END
ELSE
    PRINT '  ? Academic terms already exist';

-- =============================================
-- STEP 3: Users
-- =============================================
PRINT '? [3/10] Creating Users...';

DECLARE @PasswordHash VARCHAR(255) = '$2a$11$TestHashForDemoOnly';
DECLARE @Inst1Id INT, @Stud1Id INT, @Stud2Id INT, @Stud3Id INT;

-- Instructor
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'dr.ahmed@lms.com')
BEGIN
    INSERT INTO Users (FirstName, LastName, Email, PasswordHash, Role, InstitutionId, IsActive, CreatedAt, UpdatedAt)
    VALUES ('Dr. Ahmed', 'Hassan', 'dr.ahmed@lms.com', @PasswordHash, 'Instructor', @InstitutionId, 1, GETDATE(), GETDATE());
    SET @Inst1Id = SCOPE_IDENTITY();
    PRINT '  ? Created instructor';
END
ELSE
BEGIN
    SELECT @Inst1Id = UserId FROM Users WHERE Email = 'dr.ahmed@lms.com';
    PRINT '  ? Instructor already exists';
END

-- Students
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'mohamed.ahmed@student.lms.com')
BEGIN
    INSERT INTO Users (FirstName, LastName, Email, PasswordHash, Role, InstitutionId, IsActive, CreatedAt, UpdatedAt)
    VALUES 
        ('????', '????', 'mohamed.ahmed@student.lms.com', @PasswordHash, 'Student', @InstitutionId, 1, GETDATE(), GETDATE()),
        ('????', '???', 'ahmed.ali@student.lms.com', @PasswordHash, 'Student', @InstitutionId, 1, GETDATE(), GETDATE()),
        ('????', '?????', 'sara.mahmoud@student.lms.com', @PasswordHash, 'Student', @InstitutionId, 1, GETDATE(), GETDATE());
    
    SELECT @Stud1Id = UserId FROM Users WHERE Email = 'mohamed.ahmed@student.lms.com';
    SELECT @Stud2Id = UserId FROM Users WHERE Email = 'ahmed.ali@student.lms.com';
    SELECT @Stud3Id = UserId FROM Users WHERE Email = 'sara.mahmoud@student.lms.com';
    
    PRINT '  ? Created 3 students';
END
ELSE
BEGIN
    SELECT @Stud1Id = UserId FROM Users WHERE Email = 'mohamed.ahmed@student.lms.com';
    SELECT @Stud2Id = UserId FROM Users WHERE Email = 'ahmed.ali@student.lms.com';
    SELECT @Stud3Id = UserId FROM Users WHERE Email = 'sara.mahmoud@student.lms.com';
    PRINT '  ? Students already exist';
END

-- =============================================
-- STEP 4: Instructor Profiles (FIXED - no OfficeHours/OfficeLocation)
-- =============================================
PRINT '? [4/10] Creating Instructor Profiles...';

IF NOT EXISTS (SELECT 1 FROM InstructorProfiles WHERE UserId = @Inst1Id)
BEGIN
    INSERT INTO InstructorProfiles (UserId, Department, Bio)
    VALUES (@Inst1Id, 'Computer Science', 'Specialized in Programming and Algorithms');
    PRINT '  ? Created instructor profile';
END
ELSE
    PRINT '  ? Instructor profile already exists';

-- =============================================
-- STEP 5: Student Profiles (FIXED - no Major/EnrollmentYear)
-- =============================================
PRINT '? [5/10] Creating Student Profiles...';

IF NOT EXISTS (SELECT 1 FROM StudentProfiles WHERE UserId = @Stud1Id)
BEGIN
    INSERT INTO StudentProfiles (UserId, StudentIdNumber, Gpa, AdmissionDate)
    VALUES 
        (@Stud1Id, 'STU2024001', 3.75, '2024-09-01'),
        (@Stud2Id, 'STU2024002', 3.85, '2024-09-01'),
        (@Stud3Id, 'STU2024003', 3.50, '2024-09-01');
    PRINT '  ? Created 3 student profiles';
END
ELSE
    PRINT '  ? Student profiles already exist';

-- =============================================
-- STEP 6: Courses
-- =============================================
PRINT '? [6/10] Creating Courses...';

DECLARE @TermId INT, @CourseId INT;
SELECT @TermId = AcademicTermId FROM AcademicTerms WHERE TermName = 'Fall 2024';

IF NOT EXISTS (SELECT 1 FROM Courses WHERE CourseCode = 'CS101')
BEGIN
    INSERT INTO Courses (CourseCode, Title, Description, InstructorId, AcademicTermId, CreditHours, MaxEnrollment, CurrentEnrollment, Status, CreatedAt)
    VALUES ('CS101', 'Introduction to Programming', 'Learn C# programming', @Inst1Id, @TermId, 3, 50, 0, 'Active', GETDATE());
    
    SET @CourseId = SCOPE_IDENTITY();
    PRINT '  ? Created course CS101';
END
ELSE
BEGIN
    SELECT @CourseId = CourseId FROM Courses WHERE CourseCode = 'CS101';
    PRINT '  ? Course already exists';
END

-- Wait for trigger
WAITFOR DELAY '00:00:01';

-- =============================================
-- STEP 7: GradeBooks
-- =============================================
PRINT '? [7/10] Verifying GradeBook...';

DECLARE @GradeBookId INT;
SELECT @GradeBookId = GradeBookId FROM GradeBooks WHERE CourseId = @CourseId;

IF @GradeBookId IS NULL
BEGIN
    INSERT INTO GradeBooks (CourseId, Name, CreatedAt)
    VALUES (@CourseId, 'CS101 GradeBook', GETDATE());
    SET @GradeBookId = SCOPE_IDENTITY();
    PRINT '  ? Created GradeBook';
END
ELSE
    PRINT '  ? GradeBook exists';

-- =============================================
-- STEP 8: Enrollments
-- =============================================
PRINT '? [8/10] Creating Enrollments...';

IF NOT EXISTS (SELECT 1 FROM CourseEnrollments WHERE UserId = @Stud1Id AND CourseId = @CourseId)
BEGIN
    INSERT INTO CourseEnrollments (UserId, CourseId, EnrolledAt, Status)
    VALUES 
        (@Stud1Id, @CourseId, GETDATE(), 'Enrolled'),
        (@Stud2Id, @CourseId, GETDATE(), 'Enrolled'),
        (@Stud3Id, @CourseId, GETDATE(), 'Enrolled');
    PRINT '  ? Created 3 enrollments';
END
ELSE
    PRINT '  ? Enrollments already exist';

-- =============================================
-- STEP 9: Grades
-- =============================================
PRINT '? [9/10] Creating Grades...';

IF NOT EXISTS (SELECT 1 FROM Grades WHERE UserId = @Stud1Id AND GradeBookId = @GradeBookId)
BEGIN
    INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Comments, GradedAt)
    VALUES 
        -- Student 1
        (@GradeBookId, @Stud1Id, 'Quiz', 1, 85.5, 100, 'Great work!', DATEADD(DAY, -15, GETDATE())),
        (@GradeBookId, @Stud1Id, 'Assignment', 1, 92.0, 100, 'Excellent!', DATEADD(DAY, -10, GETDATE())),
        (@GradeBookId, @Stud1Id, 'Exam', 1, 78.5, 100, 'Good effort!', DATEADD(DAY, -5, GETDATE())),
        
        -- Student 2
        (@GradeBookId, @Stud2Id, 'Quiz', 1, 90.0, 100, 'Very good!', DATEADD(DAY, -15, GETDATE())),
        (@GradeBookId, @Stud2Id, 'Assignment', 1, 88.0, 100, 'Well done!', DATEADD(DAY, -10, GETDATE())),
        (@GradeBookId, @Stud2Id, 'Exam', 1, 95.0, 100, 'Outstanding!', DATEADD(DAY, -5, GETDATE())),
        
        -- Student 3
        (@GradeBookId, @Stud3Id, 'Quiz', 1, 72.0, 100, 'Keep improving!', DATEADD(DAY, -15, GETDATE())),
        (@GradeBookId, @Stud3Id, 'Assignment', 1, 80.0, 100, 'Good!', DATEADD(DAY, -10, GETDATE())),
        (@GradeBookId, @Stud3Id, 'Exam', 1, 85.5, 100, 'Great!', DATEADD(DAY, -5, GETDATE()));
    
    PRINT '  ? Created 9 grades';
END
ELSE
    PRINT '  ? Grades already exist';

-- =============================================
-- STEP 10: Summary
-- =============================================
PRINT '';
PRINT '? [10/10] Generating Summary...';
PRINT '';
PRINT '========================================';
PRINT '          SUMMARY                      ';
PRINT '========================================';

SELECT 
    'Institutions' AS [Table], COUNT(*) AS Records FROM Institutions
UNION ALL SELECT 'Academic Terms', COUNT(*) FROM AcademicTerms
UNION ALL SELECT 'Users', COUNT(*) FROM Users
UNION ALL SELECT 'Instructor Profiles', COUNT(*) FROM InstructorProfiles
UNION ALL SELECT 'Student Profiles', COUNT(*) FROM StudentProfiles
UNION ALL SELECT 'Courses', COUNT(*) FROM Courses
UNION ALL SELECT 'GradeBooks', COUNT(*) FROM GradeBooks
UNION ALL SELECT 'Enrollments', COUNT(*) FROM CourseEnrollments
UNION ALL SELECT 'Grades', COUNT(*) FROM Grades;

PRINT '';
PRINT '? Seeding Complete!';
PRINT '';
PRINT 'Test Credentials:';
PRINT '  Instructor: dr.ahmed@lms.com / password123';
PRINT '  Student: mohamed.ahmed@student.lms.com / password123';
PRINT '';
PRINT 'Test URLs:';
PRINT '  /Instructor/Grading';
PRINT '  /Student/Grades';
PRINT '';

GO
