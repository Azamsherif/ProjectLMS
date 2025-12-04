-- =============================================
-- ?? ONE-CLICK SETUP - ????? ??????!
-- =============================================
-- ??? ???????? ????? ?? ??? ?????? ????????
-- =============================================

USE LMS;
GO

PRINT '========================================';
PRINT '   Starting Complete Database Setup    ';
PRINT '========================================';
PRINT '';

-- ????? ??? Foreign Key Checks ??????
SET NOCOUNT ON;

-- =============================================
-- ?????????
-- =============================================
DECLARE @InstructorId INT;
DECLARE @Student1Id INT;
DECLARE @Student2Id INT;
DECLARE @Student3Id INT;
DECLARE @CourseId INT;
DECLARE @GradeBookId INT;
DECLARE @InstitutionId INT = 1;
DECLARE @AcademicTermId INT = 1;

-- =============================================
-- 1. Institution
-- =============================================
IF NOT EXISTS (SELECT 1 FROM Institutions WHERE InstitutionId = @InstitutionId)
BEGIN
    SET IDENTITY_INSERT Institutions ON;
    INSERT INTO Institutions (InstitutionId, Name, CreatedAt, IsActive)
    VALUES (@InstitutionId, 'Test University', GETDATE(), 1);
    SET IDENTITY_INSERT Institutions OFF;
    PRINT '? [1/8] Institution created';
END
ELSE
    PRINT '? [1/8] Institution exists';

-- =============================================
-- 2. Academic Term
-- =============================================
IF NOT EXISTS (SELECT 1 FROM AcademicTerms WHERE AcademicTermId = @AcademicTermId)
BEGIN
    SET IDENTITY_INSERT AcademicTerms ON;
    INSERT INTO AcademicTerms (AcademicTermId, TermName, StartDate, EndDate, InstitutionId, IsActive)
    VALUES (@AcademicTermId, 'Fall 2024', '2024-09-01', '2024-12-31', @InstitutionId, 1);
    SET IDENTITY_INSERT AcademicTerms OFF;
    PRINT '? [2/8] Academic Term created';
END
ELSE
    PRINT '? [2/8] Academic Term exists';

-- =============================================
-- 3. Instructor
-- =============================================
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'instructor@test.com')
BEGIN
    INSERT INTO Users (FirstName, LastName, Email, PasswordHash, Role, InstitutionId, IsActive, CreatedAt, UpdatedAt)
    VALUES ('Dr. Ahmed', 'Hassan', 'instructor@test.com', 
            '$2a$11$YourHashedPasswordHere', 'Instructor', @InstitutionId, 1, GETDATE(), GETDATE());
    SET @InstructorId = SCOPE_IDENTITY();
    
    INSERT INTO InstructorProfiles (UserId, Department, Bio)
    VALUES (@InstructorId, 'Computer Science', 'Programming instructor');
    PRINT '? [3/8] Instructor created (ID: ' + CAST(@InstructorId AS VARCHAR) + ')';
END
ELSE
BEGIN
    SELECT @InstructorId = UserId FROM Users WHERE Email = 'instructor@test.com';
    PRINT '? [3/8] Instructor exists (ID: ' + CAST(@InstructorId AS VARCHAR) + ')';
END

-- =============================================
-- 4. Students
-- =============================================
-- Student 1
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'student1@test.com')
BEGIN
    INSERT INTO Users (FirstName, LastName, Email, PasswordHash, Role, InstitutionId, IsActive, CreatedAt, UpdatedAt)
    VALUES ('????', '????', 'student1@test.com', '$2a$11$YourHashedPasswordHere', 'Student', @InstitutionId, 1, GETDATE(), GETDATE());
    SET @Student1Id = SCOPE_IDENTITY();
    INSERT INTO StudentProfiles (UserId, StudentIdNumber, Gpa) VALUES (@Student1Id, 'S001', 3.5);
END
ELSE
    SELECT @Student1Id = UserId FROM Users WHERE Email = 'student1@test.com';

-- Student 2
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'student2@test.com')
BEGIN
    INSERT INTO Users (FirstName, LastName, Email, PasswordHash, Role, InstitutionId, IsActive, CreatedAt, UpdatedAt)
    VALUES ('????', '???', 'student2@test.com', '$2a$11$YourHashedPasswordHere', 'Student', @InstitutionId, 1, GETDATE(), GETDATE());
    SET @Student2Id = SCOPE_IDENTITY();
    INSERT INTO StudentProfiles (UserId, StudentIdNumber, Gpa) VALUES (@Student2Id, 'S002', 3.8);
END
ELSE
    SELECT @Student2Id = UserId FROM Users WHERE Email = 'student2@test.com';

-- Student 3
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'student3@test.com')
BEGIN
    INSERT INTO Users (FirstName, LastName, Email, PasswordHash, Role, InstitutionId, IsActive, CreatedAt, UpdatedAt)
    VALUES ('????', '?????', 'student3@test.com', '$2a$11$YourHashedPasswordHere', 'Student', @InstitutionId, 1, GETDATE(), GETDATE());
    SET @Student3Id = SCOPE_IDENTITY();
    INSERT INTO StudentProfiles (UserId, StudentIdNumber, Gpa) VALUES (@Student3Id, 'S003', 3.2);
END
ELSE
    SELECT @Student3Id = UserId FROM Users WHERE Email = 'student3@test.com';

PRINT '? [4/8] Students created (IDs: ' + CAST(@Student1Id AS VARCHAR) + ', ' + CAST(@Student2Id AS VARCHAR) + ', ' + CAST(@Student3Id AS VARCHAR) + ')';

-- =============================================
-- 5. Course
-- =============================================
IF NOT EXISTS (SELECT 1 FROM Courses WHERE CourseCode = 'TEST101')
BEGIN
    INSERT INTO Courses (CourseCode, Title, Description, InstructorId, AcademicTermId, CreditHours, MaxEnrollment, CurrentEnrollment, Status, CreatedAt)
    VALUES ('TEST101', 'Test Programming Course', 'Test course for grading system', @InstructorId, @AcademicTermId, 3, 50, 0, 'Active', GETDATE());
    SET @CourseId = SCOPE_IDENTITY();
    PRINT '? [5/8] Course created (ID: ' + CAST(@CourseId AS VARCHAR) + ')';
END
ELSE
BEGIN
    SELECT @CourseId = CourseId FROM Courses WHERE CourseCode = 'TEST101';
    PRINT '? [5/8] Course exists (ID: ' + CAST(@CourseId AS VARCHAR) + ')';
END

-- =============================================
-- 6. GradeBook
-- =============================================
WAITFOR DELAY '00:00:01'; -- ????? ??? Trigger
SELECT @GradeBookId = GradeBookId FROM GradeBooks WHERE CourseId = @CourseId;

IF @GradeBookId IS NULL
BEGIN
    INSERT INTO GradeBooks (CourseId, Name, CreatedAt)
    VALUES (@CourseId, 'TEST101 GradeBook', GETDATE());
    SET @GradeBookId = SCOPE_IDENTITY();
    PRINT '? [6/8] GradeBook created (ID: ' + CAST(@GradeBookId AS VARCHAR) + ')';
END
ELSE
    PRINT '? [6/8] GradeBook exists (ID: ' + CAST(@GradeBookId AS VARCHAR) + ')';

-- =============================================
-- 7. Enrollments
-- =============================================
IF NOT EXISTS (SELECT 1 FROM CourseEnrollments WHERE UserId = @Student1Id AND CourseId = @CourseId)
    INSERT INTO CourseEnrollments (UserId, CourseId, EnrolledAt, Status) VALUES (@Student1Id, @CourseId, GETDATE(), 'Enrolled');

IF NOT EXISTS (SELECT 1 FROM CourseEnrollments WHERE UserId = @Student2Id AND CourseId = @CourseId)
    INSERT INTO CourseEnrollments (UserId, CourseId, EnrolledAt, Status) VALUES (@Student2Id, @CourseId, GETDATE(), 'Enrolled');

IF NOT EXISTS (SELECT 1 FROM CourseEnrollments WHERE UserId = @Student3Id AND CourseId = @CourseId)
    INSERT INTO CourseEnrollments (UserId, CourseId, EnrolledAt, Status) VALUES (@Student3Id, @CourseId, GETDATE(), 'Enrolled');

PRINT '? [7/8] Enrollments created';

-- =============================================
-- 8. Grades (15 total)
-- =============================================
DELETE FROM Grades WHERE GradeBookId = @GradeBookId; -- ??? ???????

-- ???? ????
INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Comments, GradedAt) VALUES
(@GradeBookId, @Student1Id, 'Quiz', 1, 85.5, 100, 'Great!', DATEADD(DAY, -15, GETDATE())),
(@GradeBookId, @Student1Id, 'Quiz', 2, 92.0, 100, 'Excellent!', DATEADD(DAY, -10, GETDATE())),
(@GradeBookId, @Student1Id, 'Assignment', 1, 88.0, 100, 'Well done!', DATEADD(DAY, -12, GETDATE())),
(@GradeBookId, @Student1Id, 'Assignment', 2, 95.0, 100, 'Outstanding!', DATEADD(DAY, -8, GETDATE())),
(@GradeBookId, @Student1Id, 'Exam', 1, 78.5, 100, 'Good effort!', DATEADD(DAY, -5, GETDATE()));

-- ???? ???
INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Comments, GradedAt) VALUES
(@GradeBookId, @Student2Id, 'Quiz', 1, 90.0, 100, 'Very good!', DATEADD(DAY, -15, GETDATE())),
(@GradeBookId, @Student2Id, 'Quiz', 2, 87.5, 100, 'Good job!', DATEADD(DAY, -10, GETDATE())),
(@GradeBookId, @Student2Id, 'Assignment', 1, 92.0, 100, 'Excellent!', DATEADD(DAY, -12, GETDATE())),
(@GradeBookId, @Student2Id, 'Assignment', 2, 89.0, 100, 'Well done!', DATEADD(DAY, -8, GETDATE())),
(@GradeBookId, @Student2Id, 'Exam', 1, 95.0, 100, 'Outstanding!', DATEADD(DAY, -5, GETDATE()));

-- ???? ?????
INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Comments, GradedAt) VALUES
(@GradeBookId, @Student3Id, 'Quiz', 1, 72.0, 100, 'Keep improving!', DATEADD(DAY, -15, GETDATE())),
(@GradeBookId, @Student3Id, 'Quiz', 2, 80.0, 100, 'Nice!', DATEADD(DAY, -10, GETDATE())),
(@GradeBookId, @Student3Id, 'Assignment', 1, 75.5, 100, 'Good work!', DATEADD(DAY, -12, GETDATE())),
(@GradeBookId, @Student3Id, 'Assignment', 2, 85.0, 100, 'Better!', DATEADD(DAY, -8, GETDATE())),
(@GradeBookId, @Student3Id, 'Exam', 1, 85.5, 100, 'Great!', DATEADD(DAY, -5, GETDATE()));

PRINT '? [8/8] Grades created (15 total)';

-- =============================================
-- ??????? ????????
-- =============================================
PRINT '';
PRINT '========================================';
PRINT '          ? Setup Complete!            ';
PRINT '========================================';
PRINT '';
PRINT 'Created:';
PRINT '  • 1 Instructor (instructor@test.com)';
PRINT '  • 3 Students';
PRINT '  • 1 Course (TEST101)';
PRINT '  • 1 GradeBook';
PRINT '  • 15 Grades';
PRINT '';
PRINT 'Verify with:';
PRINT '  SELECT COUNT(*) FROM Grades;';
PRINT '';
PRINT 'Test in app:';
PRINT '  Login: instructor@test.com / password123';
PRINT '  Go to: /Instructor/Grading';
PRINT '';

-- ??? ???????
SELECT 
    u.FirstName + ' ' + u.LastName AS Student,
    c.Title AS Course,
    g.GradableItemType AS Type,
    CAST(g.Points AS VARCHAR) + '/' + CAST(g.MaxPoints AS VARCHAR) AS Score,
    CAST(ROUND(g.Percentage, 1) AS VARCHAR) + '%' AS Percentage
FROM Grades g
JOIN Users u ON g.UserId = u.UserId
JOIN GradeBooks gb ON g.GradeBookId = gb.GradeBookId
JOIN Courses c ON gb.CourseId = c.CourseId
WHERE gb.GradeBookId = @GradeBookId
ORDER BY u.LastName, g.GradedAt DESC;

PRINT '';
PRINT '?? Done! Open /Instructor/Grading in your app!';

GO
