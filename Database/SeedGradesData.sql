-- =============================================
-- Script to Add Dummy Data to Grades Table
-- =============================================

USE LMS;
GO

-- Add Sample Grades for Testing
-- Note: Make sure you have valid UserIds, CourseIds, and GradeBookIds in your database

DECLARE @InstructorUserId INT;
DECLARE @StudentUserId1 INT;
DECLARE @StudentUserId2 INT;
DECLARE @StudentUserId3 INT;
DECLARE @CourseId INT;
DECLARE @GradeBookId INT;

-- Get existing Instructor (or create one if needed)
SELECT TOP 1 @InstructorUserId = UserId 
FROM Users 
WHERE Role = 'Instructor' AND IsActive = 1;

-- Get existing Students (or use specific student IDs)
SELECT TOP 1 @StudentUserId1 = UserId 
FROM Users 
WHERE Role = 'Student' AND IsActive = 1
ORDER BY UserId;

SELECT @StudentUserId2 = UserId 
FROM Users 
WHERE Role = 'Student' AND IsActive = 1 AND UserId > @StudentUserId1
ORDER BY UserId
OFFSET 0 ROWS FETCH NEXT 1 ROWS ONLY;

SELECT @StudentUserId3 = UserId 
FROM Users 
WHERE Role = 'Student' AND IsActive = 1 AND UserId > @StudentUserId2
ORDER BY UserId
OFFSET 0 ROWS FETCH NEXT 1 ROWS ONLY;

-- Get a course taught by the instructor
SELECT TOP 1 @CourseId = CourseId 
FROM Courses 
WHERE InstructorId = @InstructorUserId AND Status = 'Active';

-- Get the GradeBook for this course
SELECT TOP 1 @GradeBookId = GradeBookId 
FROM GradeBooks 
WHERE CourseId = @CourseId;

-- Print info for debugging
PRINT 'Instructor ID: ' + CAST(@InstructorUserId AS VARCHAR(10));
PRINT 'Student 1 ID: ' + CAST(@StudentUserId1 AS VARCHAR(10));
PRINT 'Student 2 ID: ' + CAST(@StudentUserId2 AS VARCHAR(10));
PRINT 'Student 3 ID: ' + CAST(@StudentUserId3 AS VARCHAR(10));
PRINT 'Course ID: ' + CAST(@CourseId AS VARCHAR(10));
PRINT 'GradeBook ID: ' + CAST(@GradeBookId AS VARCHAR(10));

-- Check if we have all required data
IF @InstructorUserId IS NOT NULL AND @StudentUserId1 IS NOT NULL AND @CourseId IS NOT NULL AND @GradeBookId IS NOT NULL
BEGIN
    -- Insert Grades for Student 1
    IF NOT EXISTS (SELECT 1 FROM Grades WHERE UserId = @StudentUserId1 AND GradeBookId = @GradeBookId AND GradableItemType = 'Quiz')
    BEGIN
        INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Comments, GradedAt)
        VALUES 
        (@GradeBookId, @StudentUserId1, 'Quiz', 1, 85.5, 100, 'Great work on Quiz 1!', DATEADD(DAY, -10, GETDATE())),
        (@GradeBookId, @StudentUserId1, 'Assignment', 1, 92.0, 100, 'Excellent assignment submission.', DATEADD(DAY, -8, GETDATE())),
        (@GradeBookId, @StudentUserId1, 'Exam', 1, 78.5, 100, 'Good effort on midterm exam.', DATEADD(DAY, -5, GETDATE()));
        
        PRINT 'Inserted grades for Student 1';
    END

    -- Insert Grades for Student 2 (if exists)
    IF @StudentUserId2 IS NOT NULL
    BEGIN
        IF NOT EXISTS (SELECT 1 FROM Grades WHERE UserId = @StudentUserId2 AND GradeBookId = @GradeBookId AND GradableItemType = 'Quiz')
        BEGIN
            INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Comments, GradedAt)
            VALUES 
            (@GradeBookId, @StudentUserId2, 'Quiz', 1, 90.0, 100, 'Very good performance!', DATEADD(DAY, -10, GETDATE())),
            (@GradeBookId, @StudentUserId2, 'Assignment', 1, 88.5, 100, 'Well done!', DATEADD(DAY, -8, GETDATE())),
            (@GradeBookId, @StudentUserId2, 'Exam', 1, 95.0, 100, 'Outstanding performance!', DATEADD(DAY, -5, GETDATE()));
            
            PRINT 'Inserted grades for Student 2';
        END
    END

    -- Insert Grades for Student 3 (if exists)
    IF @StudentUserId3 IS NOT NULL
    BEGIN
        IF NOT EXISTS (SELECT 1 FROM Grades WHERE UserId = @StudentUserId3 AND GradeBookId = @GradeBookId AND GradableItemType = 'Quiz')
        BEGIN
            INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Comments, GradedAt)
            VALUES 
            (@GradeBookId, @StudentUserId3, 'Quiz', 1, 72.0, 100, 'Good effort, keep improving.', DATEADD(DAY, -10, GETDATE())),
            (@GradeBookId, @StudentUserId3, 'Assignment', 1, 80.0, 100, 'Nice work!', DATEADD(DAY, -8, GETDATE())),
            (@GradeBookId, @StudentUserId3, 'Exam', 1, 85.5, 100, 'Great improvement!', DATEADD(DAY, -5, GETDATE()));
            
            PRINT 'Inserted grades for Student 3';
        END
    END

    PRINT 'Dummy grades inserted successfully!';
END
ELSE
BEGIN
    PRINT 'ERROR: Missing required data. Please check:';
    IF @InstructorUserId IS NULL PRINT '  - No Instructor found';
    IF @StudentUserId1 IS NULL PRINT '  - No Students found';
    IF @CourseId IS NULL PRINT '  - No Course found for this instructor';
    IF @GradeBookId IS NULL PRINT '  - No GradeBook found for this course';
END

-- Verify inserted data
SELECT 
    g.GradeId,
    u.FirstName + ' ' + u.LastName AS StudentName,
    c.Title AS CourseTitle,
    g.GradableItemType,
    g.Points,
    g.MaxPoints,
    g.Percentage,
    g.Comments,
    g.GradedAt
FROM Grades g
INNER JOIN Users u ON g.UserId = u.UserId
INNER JOIN GradeBooks gb ON g.GradeBookId = gb.GradeBookId
INNER JOIN Courses c ON gb.CourseId = c.CourseId
WHERE g.GradeBookId = @GradeBookId
ORDER BY g.GradedAt DESC;

GO
