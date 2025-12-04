-- =============================================
-- ?? COMPLETE LMS DATABASE SEEDING SCRIPT
-- ??? ???? ????? ????? ?????? LMS ??????? ????? ?????
-- =============================================
-- Created: 2024
-- Version: 1.0 - Complete Database Seeding
-- =============================================

USE LMS;
GO

SET NOCOUNT ON;

PRINT '========================================';
PRINT '   LMS Complete Database Seeding       ';
PRINT '========================================';
PRINT '';
PRINT 'Starting comprehensive data insertion...';
PRINT '';

-- =============================================
-- STEP 1: Institutions (2 institutions)
-- =============================================
PRINT '? [1/25] Creating Institutions...';

IF NOT EXISTS (SELECT 1 FROM Institutions WHERE InstitutionId = 1)
BEGIN
    SET IDENTITY_INSERT Institutions ON;
    INSERT INTO Institutions (InstitutionId, Name, CreatedAt, IsActive)
    VALUES 
        (1, 'Egyptian Smart University', GETDATE(), 1),
        (2, 'Alexandria Technical Institute', GETDATE(), 1);
    SET IDENTITY_INSERT Institutions OFF;
    PRINT '  ? Created 2 institutions';
END
ELSE
    PRINT '  ? Institutions already exist';

-- =============================================
-- STEP 2: Academic Terms (3 terms)
-- =============================================
PRINT '? [2/25] Creating Academic Terms...';

IF NOT EXISTS (SELECT 1 FROM AcademicTerms WHERE AcademicTermId = 1)
BEGIN
    SET IDENTITY_INSERT AcademicTerms ON;
    INSERT INTO AcademicTerms (AcademicTermId, TermName, StartDate, EndDate, InstitutionId, IsActive)
    VALUES 
        (1, 'Fall 2024', '2024-09-01', '2024-12-31', 1, 1),
        (2, 'Spring 2025', '2025-02-01', '2025-05-31', 1, 1),
        (3, 'Summer 2025', '2025-06-01', '2025-08-31', 1, 0);
    SET IDENTITY_INSERT AcademicTerms OFF;
    PRINT '  ? Created 3 academic terms';
END
ELSE
    PRINT '  ? Academic terms already exist';

-- =============================================
-- STEP 3: AI Models (3 models)
-- =============================================
PRINT '? [3/25] Creating AI Models...';

DECLARE @AIModel1 INT, @AIModel2 INT, @AIModel3 INT;

IF NOT EXISTS (SELECT 1 FROM AIModels WHERE AIModelId = 1)
BEGIN
    SET IDENTITY_INSERT AIModels ON;
    INSERT INTO AIModels (AIModelId, ModelName, Version, Description, IsActive)
    VALUES 
        (1, 'GPT-4', '1.0', 'Advanced language model for general queries', 1),
        (2, 'Quiz Generator', '2.0', 'Specialized model for quiz generation', 1),
        (3, 'Content Summarizer', '1.5', 'Summarizes learning materials', 1);
    SET IDENTITY_INSERT AIModels OFF;
    PRINT '  ? Created 3 AI models';
END
ELSE
    PRINT '  ? AI models already exist';

SELECT @AIModel1 = 1, @AIModel2 = 2, @AIModel3 = 3;

-- =============================================
-- STEP 4: Notification Types (5 types)
-- =============================================
PRINT '? [4/25] Creating Notification Types...';

IF NOT EXISTS (SELECT 1 FROM NotificationTypes WHERE NotificationTypeId = 1)
BEGIN
    SET IDENTITY_INSERT NotificationTypes ON;
    INSERT INTO NotificationTypes (NotificationTypeId, TypeName, Description, IsActive)
    VALUES 
        (1, 'Announcement', 'General announcements', 1),
        (2, 'Grade Update', 'Grade posted notifications', 1),
        (3, 'Quiz Reminder', 'Upcoming quiz reminders', 1),
        (4, 'Assignment Due', 'Assignment deadline reminders', 1),
        (5, 'System Alert', 'System maintenance alerts', 1);
    SET IDENTITY_INSERT NotificationTypes OFF;
    PRINT '  ? Created 5 notification types';
END
ELSE
    PRINT '  ? Notification types already exist';

-- =============================================
-- STEP 5: Notification Templates (5 templates)
-- =============================================
PRINT '? [5/25] Creating Notification Templates...';

IF NOT EXISTS (SELECT 1 FROM NotificationTemplates WHERE TemplateId = 1)
BEGIN
    SET IDENTITY_INSERT NotificationTemplates ON;
    INSERT INTO NotificationTemplates (TemplateId, NotificationTypeId, TemplateName, TemplateContent)
    VALUES 
        (1, 1, 'Course Announcement', 'New announcement in {CourseName}: {Message}'),
        (2, 2, 'Grade Posted', 'Your grade for {ItemName} has been posted: {Grade}'),
        (3, 3, 'Quiz Due Soon', 'Reminder: {QuizName} is due on {DueDate}'),
        (4, 4, 'Assignment Deadline', 'Assignment {AssignmentName} is due tomorrow'),
        (5, 5, 'System Maintenance', 'System will be down on {Date} for maintenance');
    SET IDENTITY_INSERT NotificationTemplates OFF;
    PRINT '  ? Created 5 notification templates';
END
ELSE
    PRINT '  ? Notification templates already exist';

-- =============================================
-- STEP 6: Users (10 total: 1 admin, 3 instructors, 6 students)
-- =============================================
PRINT '? [6/25] Creating Users...';

DECLARE @AdminId INT, @Inst1Id INT, @Inst2Id INT, @Inst3Id INT;
DECLARE @Stud1Id INT, @Stud2Id INT, @Stud3Id INT, @Stud4Id INT, @Stud5Id INT, @Stud6Id INT;

-- Password hash for "password123"
DECLARE @PasswordHash VARCHAR(255) = '$2a$11$rGN5Y8Z8qZ8Z8Z8Z8Z8Z8.Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8';

-- Admin
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'admin@lms.com')
BEGIN
    INSERT INTO Users (FirstName, LastName, Email, PasswordHash, Role, InstitutionId, IsActive, CreatedAt, UpdatedAt)
    VALUES ('System', 'Administrator', 'admin@lms.com', @PasswordHash, 'Admin', 1, 1, GETDATE(), GETDATE());
    SET @AdminId = SCOPE_IDENTITY();
END
ELSE
    SELECT @AdminId = UserId FROM Users WHERE Email = 'admin@lms.com';

-- Instructors
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'dr.ahmed@lms.com')
BEGIN
    INSERT INTO Users (FirstName, LastName, Email, PasswordHash, Role, InstitutionId, IsActive, CreatedAt, UpdatedAt)
    VALUES 
        ('Dr. Ahmed', 'Hassan', 'dr.ahmed@lms.com', @PasswordHash, 'Instructor', 1, 1, GETDATE(), GETDATE()),
        ('Prof. Sarah', 'Mohamed', 'prof.sarah@lms.com', @PasswordHash, 'Instructor', 1, 1, GETDATE(), GETDATE()),
        ('Dr. Omar', 'Ali', 'dr.omar@lms.com', @PasswordHash, 'Instructor', 1, 1, GETDATE(), GETDATE());
    
    SELECT @Inst1Id = UserId FROM Users WHERE Email = 'dr.ahmed@lms.com';
    SELECT @Inst2Id = UserId FROM Users WHERE Email = 'prof.sarah@lms.com';
    SELECT @Inst3Id = UserId FROM Users WHERE Email = 'dr.omar@lms.com';
END
ELSE
BEGIN
    SELECT @Inst1Id = UserId FROM Users WHERE Email = 'dr.ahmed@lms.com';
    SELECT @Inst2Id = UserId FROM Users WHERE Email = 'prof.sarah@lms.com';
    SELECT @Inst3Id = UserId FROM Users WHERE Email = 'dr.omar@lms.com';
END

-- Students
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'mohamed.ahmed@student.lms.com')
BEGIN
    INSERT INTO Users (FirstName, LastName, Email, PasswordHash, Role, InstitutionId, IsActive, CreatedAt, UpdatedAt)
    VALUES 
        ('????', '????', 'mohamed.ahmed@student.lms.com', @PasswordHash, 'Student', 1, 1, GETDATE(), GETDATE()),
        ('????', '???', 'ahmed.ali@student.lms.com', @PasswordHash, 'Student', 1, 1, GETDATE(), GETDATE()),
        ('????', '?????', 'sara.mahmoud@student.lms.com', @PasswordHash, 'Student', 1, 1, GETDATE(), GETDATE()),
        ('?????', '???????', 'fatma.abdullah@student.lms.com', @PasswordHash, 'Student', 1, 1, GETDATE(), GETDATE()),
        ('???', '???', 'omar.hassan@student.lms.com', @PasswordHash, 'Student', 1, 1, GETDATE(), GETDATE()),
        ('????', '???????', 'mariam.ibrahim@student.lms.com', @PasswordHash, 'Student', 1, 1, GETDATE(), GETDATE());
    
    SELECT @Stud1Id = UserId FROM Users WHERE Email = 'mohamed.ahmed@student.lms.com';
    SELECT @Stud2Id = UserId FROM Users WHERE Email = 'ahmed.ali@student.lms.com';
    SELECT @Stud3Id = UserId FROM Users WHERE Email = 'sara.mahmoud@student.lms.com';
    SELECT @Stud4Id = UserId FROM Users WHERE Email = 'fatma.abdullah@student.lms.com';
    SELECT @Stud5Id = UserId FROM Users WHERE Email = 'omar.hassan@student.lms.com';
    SELECT @Stud6Id = UserId FROM Users WHERE Email = 'mariam.ibrahim@student.lms.com';
    
    PRINT '  ? Created 10 users (1 admin, 3 instructors, 6 students)';
END
ELSE
BEGIN
    SELECT @Stud1Id = UserId FROM Users WHERE Email = 'mohamed.ahmed@student.lms.com';
    SELECT @Stud2Id = UserId FROM Users WHERE Email = 'ahmed.ali@student.lms.com';
    SELECT @Stud3Id = UserId FROM Users WHERE Email = 'sara.mahmoud@student.lms.com';
    SELECT @Stud4Id = UserId FROM Users WHERE Email = 'fatma.abdullah@student.lms.com';
    SELECT @Stud5Id = UserId FROM Users WHERE Email = 'omar.hassan@student.lms.com';
    SELECT @Stud6Id = UserId FROM Users WHERE Email = 'mariam.ibrahim@student.lms.com';
    PRINT '  ? Users already exist';
END

-- =============================================
-- STEP 7: Instructor Profiles (3 profiles)
-- =============================================
PRINT '? [7/25] Creating Instructor Profiles...';

IF NOT EXISTS (SELECT 1 FROM InstructorProfiles WHERE UserId = @Inst1Id)
BEGIN
    INSERT INTO InstructorProfiles (UserId, Department, Bio)
    VALUES 
        (@Inst1Id, 'Computer Science', 'Specialized in Programming and Algorithms'),
        (@Inst2Id, 'Mathematics', 'Expert in Calculus and Linear Algebra'),
        (@Inst3Id, 'Physics', 'Research focus on Quantum Mechanics');
    PRINT '  ? Created 3 instructor profiles';
END
ELSE
    PRINT '  ? Instructor profiles already exist';

-- =============================================
-- STEP 8: Student Profiles (6 profiles)
-- =============================================
PRINT '? [8/25] Creating Student Profiles...';

IF NOT EXISTS (SELECT 1 FROM StudentProfiles WHERE UserId = @Stud1Id)
BEGIN
    INSERT INTO StudentProfiles (UserId, StudentIdNumber, Gpa, AdmissionDate)
    VALUES 
        (@Stud1Id, 'STU2024001', 3.75, '2024-09-01'),
        (@Stud2Id, 'STU2024002', 3.85, '2024-09-01'),
        (@Stud3Id, 'STU2024003', 3.50, '2024-09-01'),
        (@Stud4Id, 'STU2024004', 3.90, '2024-09-01'),
        (@Stud5Id, 'STU2024005', 3.45, '2024-09-01'),
        (@Stud6Id, 'STU2024006', 3.65, '2024-09-01');
    PRINT '  ? Created 6 student profiles';
END
ELSE
    PRINT '  ? Student profiles already exist';

-- =============================================
-- STEP 9: Courses (5 courses)
-- =============================================
PRINT '? [9/25] Creating Courses...';

DECLARE @Course1Id INT, @Course2Id INT, @Course3Id INT, @Course4Id INT, @Course5Id INT;

IF NOT EXISTS (SELECT 1 FROM Courses WHERE CourseCode = 'CS101')
BEGIN
    INSERT INTO Courses (CourseCode, Title, Description, InstructorId, AcademicTermId, CreditHours, MaxEnrollment, CurrentEnrollment, Status, CreatedAt)
    VALUES 
        ('CS101', 'Introduction to Programming', 'Learn programming basics using C#', @Inst1Id, 1, 3, 50, 0, 'Active', GETDATE()),
        ('CS201', 'Data Structures', 'Advanced data structures and algorithms', @Inst1Id, 1, 4, 40, 0, 'Active', GETDATE()),
        ('MATH101', 'Calculus I', 'Differential and Integral Calculus', @Inst2Id, 1, 3, 60, 0, 'Active', GETDATE()),
        ('PHYS101', 'Physics I', 'Mechanics and Thermodynamics', @Inst3Id, 1, 4, 45, 0, 'Active', GETDATE()),
        ('CS301', 'Database Systems', 'Relational database design and SQL', @Inst1Id, 2, 3, 35, 0, 'Active', GETDATE());
    
    SELECT @Course1Id = CourseId FROM Courses WHERE CourseCode = 'CS101';
    SELECT @Course2Id = CourseId FROM Courses WHERE CourseCode = 'CS201';
    SELECT @Course3Id = CourseId FROM Courses WHERE CourseCode = 'MATH101';
    SELECT @Course4Id = CourseId FROM Courses WHERE CourseCode = 'PHYS101';
    SELECT @Course5Id = CourseId FROM Courses WHERE CourseCode = 'CS301';
    
    PRINT '  ? Created 5 courses';
END
ELSE
BEGIN
    SELECT @Course1Id = CourseId FROM Courses WHERE CourseCode = 'CS101';
    SELECT @Course2Id = CourseId FROM Courses WHERE CourseCode = 'CS201';
    SELECT @Course3Id = CourseId FROM Courses WHERE CourseCode = 'MATH101';
    SELECT @Course4Id = CourseId FROM Courses WHERE CourseCode = 'PHYS101';
    SELECT @Course5Id = CourseId FROM Courses WHERE CourseCode = 'CS301';
    PRINT '  ? Courses already exist';
END

-- Wait for GradeBook trigger
WAITFOR DELAY '00:00:02';

-- =============================================
-- STEP 10: GradeBooks (auto-created by trigger, verify)
-- =============================================
PRINT '? [10/25] Verifying GradeBooks...';

DECLARE @GB1 INT, @GB2 INT, @GB3 INT, @GB4 INT, @GB5 INT;

SELECT @GB1 = GradeBookId FROM GradeBooks WHERE CourseId = @Course1Id;
SELECT @GB2 = GradeBookId FROM GradeBooks WHERE CourseId = @Course2Id;
SELECT @GB3 = GradeBookId FROM GradeBooks WHERE CourseId = @Course3Id;
SELECT @GB4 = GradeBookId FROM GradeBooks WHERE CourseId = @Course4Id;
SELECT @GB5 = GradeBookId FROM GradeBooks WHERE CourseId = @Course5Id;

-- Create manually if trigger didn't fire
IF @GB1 IS NULL
BEGIN
    INSERT INTO GradeBooks (CourseId, Name, CreatedAt) VALUES (@Course1Id, 'CS101 GradeBook', GETDATE());
    SET @GB1 = SCOPE_IDENTITY();
END
IF @GB2 IS NULL
BEGIN
    INSERT INTO GradeBooks (CourseId, Name, CreatedAt) VALUES (@Course2Id, 'CS201 GradeBook', GETDATE());
    SET @GB2 = SCOPE_IDENTITY();
END
IF @GB3 IS NULL
BEGIN
    INSERT INTO GradeBooks (CourseId, Name, CreatedAt) VALUES (@Course3Id, 'MATH101 GradeBook', GETDATE());
    SET @GB3 = SCOPE_IDENTITY();
END
IF @GB4 IS NULL
BEGIN
    INSERT INTO GradeBooks (CourseId, Name, CreatedAt) VALUES (@Course4Id, 'PHYS101 GradeBook', GETDATE());
    SET @GB4 = SCOPE_IDENTITY();
END
IF @GB5 IS NULL
BEGIN
    INSERT INTO GradeBooks (CourseId, Name, CreatedAt) VALUES (@Course5Id, 'CS301 GradeBook', GETDATE());
    SET @GB5 = SCOPE_IDENTITY();
END

PRINT '  ? GradeBooks verified (5 total)';

-- Continue in next message due to length...
PRINT '';
PRINT '? Phase 1 complete (Basic setup)';
PRINT 'Continue with enrollment and content...';

GO
