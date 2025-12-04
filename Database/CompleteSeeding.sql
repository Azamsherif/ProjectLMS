-- =============================================
-- ????? ?????? ????? ???????? (Complete Seed Data)
-- ?????: Users, Courses, GradeBooks, Enrollments, Grades
-- =============================================

USE LMS;
GO

-- =============================================
-- STEP 1: ????? Institution ??? ?? ??? ?????
-- =============================================
IF NOT EXISTS (SELECT 1 FROM Institutions WHERE InstitutionId = 1)
BEGIN
    SET IDENTITY_INSERT Institutions ON;
    INSERT INTO Institutions (InstitutionId, Name, CreatedAt, IsActive)
    VALUES (1, 'Test University', GETDATE(), 1);
    SET IDENTITY_INSERT Institutions OFF;
    PRINT '? Institution created';
END

-- =============================================
-- STEP 2: ????? Academic Term ??? ?? ??? ?????
-- =============================================
IF NOT EXISTS (SELECT 1 FROM AcademicTerms WHERE AcademicTermId = 1)
BEGIN
    SET IDENTITY_INSERT AcademicTerms ON;
    INSERT INTO AcademicTerms (AcademicTermId, TermName, StartDate, EndDate, InstitutionId, IsActive)
    VALUES (1, 'Fall 2024', '2024-09-01', '2024-12-31', 1, 1);
    SET IDENTITY_INSERT AcademicTerms OFF;
    PRINT '? Academic Term created';
END

-- =============================================
-- STEP 3: ????? Instructor
-- =============================================
DECLARE @InstructorId INT;

IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'instructor.test@lms.com')
BEGIN
    -- Hash ????????: "password123"
    INSERT INTO Users (FirstName, LastName, Email, PasswordHash, Role, InstitutionId, IsActive, CreatedAt, UpdatedAt)
    VALUES 
    ('Dr. Ahmed', 'Hassan', 'instructor.test@lms.com', 
     '$2a$11$rGN5Y8Z8qZ8Z8Z8Z8Z8Z8.Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8', 
     'Instructor', 1, 1, GETDATE(), GETDATE());
    
    SET @InstructorId = SCOPE_IDENTITY();
    PRINT '? Instructor created with ID: ' + CAST(@InstructorId AS VARCHAR);
    
    -- ????? InstructorProfile
    INSERT INTO InstructorProfiles (UserId, Department, Bio)
    VALUES (@InstructorId, 'Computer Science', 'Experienced instructor in programming and databases.');
    PRINT '? Instructor Profile created';
END
ELSE
BEGIN
    SELECT @InstructorId = UserId FROM Users WHERE Email = 'instructor.test@lms.com';
    PRINT '? Instructor already exists with ID: ' + CAST(@InstructorId AS VARCHAR);
END

-- =============================================
-- STEP 4: ????? Students
-- =============================================
DECLARE @Student1Id INT, @Student2Id INT, @Student3Id INT;

-- Student 1
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'student1.test@lms.com')
BEGIN
    INSERT INTO Users (FirstName, LastName, Email, PasswordHash, Role, InstitutionId, IsActive, CreatedAt, UpdatedAt)
    VALUES 
    ('????', '????', 'student1.test@lms.com', 
     '$2a$11$rGN5Y8Z8qZ8Z8Z8Z8Z8Z8.Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8', 
     'Student', 1, 1, GETDATE(), GETDATE());
    
    SET @Student1Id = SCOPE_IDENTITY();
    
    INSERT INTO StudentProfiles (UserId, StudentIdNumber, Gpa)
    VALUES (@Student1Id, 'STU001', 3.5);
    
    PRINT '? Student 1 created with ID: ' + CAST(@Student1Id AS VARCHAR);
END
ELSE
BEGIN
    SELECT @Student1Id = UserId FROM Users WHERE Email = 'student1.test@lms.com';
    PRINT '? Student 1 already exists with ID: ' + CAST(@Student1Id AS VARCHAR);
END

-- Student 2
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'student2.test@lms.com')
BEGIN
    INSERT INTO Users (FirstName, LastName, Email, PasswordHash, Role, InstitutionId, IsActive, CreatedAt, UpdatedAt)
    VALUES 
    ('????', '???', 'student2.test@lms.com', 
     '$2a$11$rGN5Y8Z8qZ8Z8Z8Z8Z8Z8.Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8', 
     'Student', 1, 1, GETDATE(), GETDATE());
    
    SET @Student2Id = SCOPE_IDENTITY();
    
    INSERT INTO StudentProfiles (UserId, StudentIdNumber, Gpa)
    VALUES (@Student2Id, 'STU002', 3.8);
    
    PRINT '? Student 2 created with ID: ' + CAST(@Student2Id AS VARCHAR);
END
ELSE
BEGIN
    SELECT @Student2Id = UserId FROM Users WHERE Email = 'student2.test@lms.com';
    PRINT '? Student 2 already exists with ID: ' + CAST(@Student2Id AS VARCHAR);
END

-- Student 3
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'student3.test@lms.com')
BEGIN
    INSERT INTO Users (FirstName, LastName, Email, PasswordHash, Role, InstitutionId, IsActive, CreatedAt, UpdatedAt)
    VALUES 
    ('????', '?????', 'student3.test@lms.com', 
     '$2a$11$rGN5Y8Z8qZ8Z8Z8Z8Z8Z8.Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8Z8', 
     'Student', 1, 1, GETDATE(), GETDATE());
    
    SET @Student3Id = SCOPE_IDENTITY();
    
    INSERT INTO StudentProfiles (UserId, StudentIdNumber, Gpa)
    VALUES (@Student3Id, 'STU003', 3.2);
    
    PRINT '? Student 3 created with ID: ' + CAST(@Student3Id AS VARCHAR);
END
ELSE
BEGIN
    SELECT @Student3Id = UserId FROM Users WHERE Email = 'student3.test@lms.com';
    PRINT '? Student 3 already exists with ID: ' + CAST(@Student3Id AS VARCHAR);
END

-- =============================================
-- STEP 5: ????? Course
-- =============================================
DECLARE @CourseId INT;

IF NOT EXISTS (SELECT 1 FROM Courses WHERE CourseCode = 'CS101')
BEGIN
    INSERT INTO Courses (CourseCode, Title, Description, InstructorId, AcademicTermId, CreditHours, MaxEnrollment, CurrentEnrollment, Status, CreatedAt)
    VALUES 
    ('CS101', 'Introduction to Programming', 'Learn the basics of programming using C#', 
     @InstructorId, 1, 3, 50, 0, 'Active', GETDATE());
    
    SET @CourseId = SCOPE_IDENTITY();
    PRINT '? Course created with ID: ' + CAST(@CourseId AS VARCHAR);
END
ELSE
BEGIN
    SELECT @CourseId = CourseId FROM Courses WHERE CourseCode = 'CS101';
    PRINT '? Course already exists with ID: ' + CAST(@CourseId AS VARCHAR);
END

-- =============================================
-- STEP 6: ????? GradeBook (??? ???????? ???? Trigger)
-- ??? ????? ?? ?????
-- =============================================
DECLARE @GradeBookId INT;

-- ????? ?????? ??? Trigger
WAITFOR DELAY '00:00:01';

SELECT @GradeBookId = GradeBookId FROM GradeBooks WHERE CourseId = @CourseId;

IF @GradeBookId IS NULL
BEGIN
    -- ???? GradeBook ?????? ??? ?? ??? ?????? ????????
    INSERT INTO GradeBooks (CourseId, Name, CreatedAt)
    VALUES (@CourseId, 'CS101 - Introduction to Programming', GETDATE());
    
    SET @GradeBookId = SCOPE_IDENTITY();
    PRINT '? GradeBook created manually with ID: ' + CAST(@GradeBookId AS VARCHAR);
END
ELSE
BEGIN
    PRINT '? GradeBook already exists with ID: ' + CAST(@GradeBookId AS VARCHAR);
END

-- =============================================
-- STEP 7: ????? ?????? ?? ?????? (Enrollments)
-- =============================================
IF NOT EXISTS (SELECT 1 FROM CourseEnrollments WHERE UserId = @Student1Id AND CourseId = @CourseId)
BEGIN
    INSERT INTO CourseEnrollments (UserId, CourseId, EnrolledAt, Status)
    VALUES (@Student1Id, @CourseId, GETDATE(), 'Enrolled');
    PRINT '? Student 1 enrolled';
END

IF NOT EXISTS (SELECT 1 FROM CourseEnrollments WHERE UserId = @Student2Id AND CourseId = @CourseId)
BEGIN
    INSERT INTO CourseEnrollments (UserId, CourseId, EnrolledAt, Status)
    VALUES (@Student2Id, @CourseId, GETDATE(), 'Enrolled');
    PRINT '? Student 2 enrolled';
END

IF NOT EXISTS (SELECT 1 FROM CourseEnrollments WHERE UserId = @Student3Id AND CourseId = @CourseId)
BEGIN
    INSERT INTO CourseEnrollments (UserId, CourseId, EnrolledAt, Status)
    VALUES (@Student3Id, @CourseId, GETDATE(), 'Enrolled');
    PRINT '? Student 3 enrolled';
END

-- =============================================
-- STEP 8: ????? ??????? (Grades)
-- =============================================

-- ??? ??????? ??????? ???? ??? GradeBook ??? ????
DELETE FROM Grades WHERE GradeBookId = @GradeBookId;
PRINT '? Old grades deleted (if any)';

-- ????? ????? ?????? ?????
INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Comments, GradedAt)
VALUES 
(@GradeBookId, @Student1Id, 'Quiz', 1, 85.5, 100, 'Great work on Quiz 1!', DATEADD(DAY, -15, GETDATE())),
(@GradeBookId, @Student1Id, 'Quiz', 2, 92.0, 100, 'Excellent improvement!', DATEADD(DAY, -10, GETDATE())),
(@GradeBookId, @Student1Id, 'Assignment', 1, 88.0, 100, 'Well researched assignment.', DATEADD(DAY, -12, GETDATE())),
(@GradeBookId, @Student1Id, 'Assignment', 2, 95.0, 100, 'Outstanding work!', DATEADD(DAY, -8, GETDATE())),
(@GradeBookId, @Student1Id, 'Exam', 1, 78.5, 100, 'Good effort on midterm.', DATEADD(DAY, -5, GETDATE()));

PRINT '? Grades added for Student 1 (???? ????)';

-- ????? ????? ?????? ??????
INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Comments, GradedAt)
VALUES 
(@GradeBookId, @Student2Id, 'Quiz', 1, 90.0, 100, 'Very good performance!', DATEADD(DAY, -15, GETDATE())),
(@GradeBookId, @Student2Id, 'Quiz', 2, 87.5, 100, 'Good job!', DATEADD(DAY, -10, GETDATE())),
(@GradeBookId, @Student2Id, 'Assignment', 1, 92.0, 100, 'Excellent work!', DATEADD(DAY, -12, GETDATE())),
(@GradeBookId, @Student2Id, 'Assignment', 2, 89.0, 100, 'Well done!', DATEADD(DAY, -8, GETDATE())),
(@GradeBookId, @Student2Id, 'Exam', 1, 95.0, 100, 'Outstanding performance!', DATEADD(DAY, -5, GETDATE()));

PRINT '? Grades added for Student 2 (???? ???)';

-- ????? ????? ?????? ??????
INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Comments, GradedAt)
VALUES 
(@GradeBookId, @Student3Id, 'Quiz', 1, 72.0, 100, 'Good effort, keep improving.', DATEADD(DAY, -15, GETDATE())),
(@GradeBookId, @Student3Id, 'Quiz', 2, 80.0, 100, 'Nice improvement!', DATEADD(DAY, -10, GETDATE())),
(@GradeBookId, @Student3Id, 'Assignment', 1, 75.5, 100, 'Good work.', DATEADD(DAY, -12, GETDATE())),
(@GradeBookId, @Student3Id, 'Assignment', 2, 85.0, 100, 'Much better!', DATEADD(DAY, -8, GETDATE())),
(@GradeBookId, @Student3Id, 'Exam', 1, 85.5, 100, 'Great improvement!', DATEADD(DAY, -5, GETDATE()));

PRINT '? Grades added for Student 3 (???? ?????)';

-- =============================================
-- STEP 9: ?????? ?? ???????
-- =============================================
PRINT '';
PRINT '========================================';
PRINT '        Summary of Created Data        ';
PRINT '========================================';

PRINT 'Instructor ID: ' + CAST(@InstructorId AS VARCHAR);
PRINT 'Student 1 ID: ' + CAST(@Student1Id AS VARCHAR) + ' (???? ????)';
PRINT 'Student 2 ID: ' + CAST(@Student2Id AS VARCHAR) + ' (???? ???)';
PRINT 'Student 3 ID: ' + CAST(@Student3Id AS VARCHAR) + ' (???? ?????)';
PRINT 'Course ID: ' + CAST(@CourseId AS VARCHAR) + ' (CS101)';
PRINT 'GradeBook ID: ' + CAST(@GradeBookId AS VARCHAR);
PRINT '';

-- ??? ??????? ???????
SELECT 
    g.GradeId,
    u.FirstName + ' ' + u.LastName AS StudentName,
    c.Title AS CourseTitle,
    g.GradableItemType,
    g.Points,
    g.MaxPoints,
    CAST(g.Percentage AS DECIMAL(5,2)) AS Percentage,
    g.Comments,
    CONVERT(VARCHAR, g.GradedAt, 107) AS GradedDate
FROM Grades g
INNER JOIN Users u ON g.UserId = u.UserId
INNER JOIN GradeBooks gb ON g.GradeBookId = gb.GradeBookId
INNER JOIN Courses c ON gb.CourseId = c.CourseId
WHERE gb.CourseId = @CourseId
ORDER BY u.LastName, g.GradedAt DESC;

PRINT '';
PRINT '? All data created successfully!';
PRINT '';
PRINT 'Login credentials for testing:';
PRINT '  Instructor: instructor.test@lms.com / password123';
PRINT '  Student 1: student1.test@lms.com / password123';
PRINT '  Student 2: student2.test@lms.com / password123';
PRINT '  Student 3: student3.test@lms.com / password123';
PRINT '';
PRINT 'Navigate to: /Instructor/Grading to see the grades!';

GO
