-- =============================================
-- Simple Script to Add Dummy Grades
-- Replace the IDs below with actual IDs from your database
-- =============================================

USE LMS;
GO

-- ===================================
-- STEP 1: Find Your IDs
-- ===================================

-- Find Students
SELECT UserId, FirstName, LastName, Email 
FROM Users 
WHERE Role = 'Student' AND IsActive = 1
ORDER BY UserId;

-- Find Instructors
SELECT UserId, FirstName, LastName, Email 
FROM Users 
WHERE Role = 'Instructor' AND IsActive = 1
ORDER BY UserId;

-- Find Courses and their GradeBooks
SELECT 
    c.CourseId,
    c.Title AS CourseTitle,
    c.InstructorId,
    gb.GradeBookId,
    gb.Name AS GradeBookName
FROM Courses c
INNER JOIN GradeBooks gb ON c.CourseId = gb.CourseId
WHERE c.Status = 'Active'
ORDER BY c.CourseId;

-- ===================================
-- STEP 2: Insert Dummy Grades
-- REPLACE THESE VALUES WITH YOUR ACTUAL IDs
-- ===================================

-- Example: Replace these with actual IDs from the queries above
DECLARE @GradeBookId INT = 1;        -- Replace with your GradeBook ID
DECLARE @Student1Id INT = 2;         -- Replace with Student 1 ID
DECLARE @Student2Id INT = 3;         -- Replace with Student 2 ID
DECLARE @Student3Id INT = 4;         -- Replace with Student 3 ID

-- Insert Grades for Student 1
INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Comments, GradedAt)
VALUES 
    (@GradeBookId, @Student1Id, 'Quiz', 1, 85.5, 100, 'Great work on Quiz 1!', DATEADD(DAY, -15, GETDATE())),
    (@GradeBookId, @Student1Id, 'Quiz', 2, 92.0, 100, 'Excellent improvement!', DATEADD(DAY, -10, GETDATE())),
    (@GradeBookId, @Student1Id, 'Assignment', 1, 88.0, 100, 'Well researched assignment.', DATEADD(DAY, -12, GETDATE())),
    (@GradeBookId, @Student1Id, 'Assignment', 2, 95.0, 100, 'Outstanding work!', DATEADD(DAY, -8, GETDATE())),
    (@GradeBookId, @Student1Id, 'Exam', 1, 78.5, 100, 'Good effort on midterm.', DATEADD(DAY, -5, GETDATE()));

-- Insert Grades for Student 2
INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Comments, GradedAt)
VALUES 
    (@GradeBookId, @Student2Id, 'Quiz', 1, 90.0, 100, 'Very good performance!', DATEADD(DAY, -15, GETDATE())),
    (@GradeBookId, @Student2Id, 'Quiz', 2, 87.5, 100, 'Good job!', DATEADD(DAY, -10, GETDATE())),
    (@GradeBookId, @Student2Id, 'Assignment', 1, 92.0, 100, 'Excellent work!', DATEADD(DAY, -12, GETDATE())),
    (@GradeBookId, @Student2Id, 'Assignment', 2, 89.0, 100, 'Well done!', DATEADD(DAY, -8, GETDATE())),
    (@GradeBookId, @Student2Id, 'Exam', 1, 95.0, 100, 'Outstanding performance!', DATEADD(DAY, -5, GETDATE()));

-- Insert Grades for Student 3
INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Comments, GradedAt)
VALUES 
    (@GradeBookId, @Student3Id, 'Quiz', 1, 72.0, 100, 'Good effort, keep improving.', DATEADD(DAY, -15, GETDATE())),
    (@GradeBookId, @Student3Id, 'Quiz', 2, 80.0, 100, 'Nice improvement!', DATEADD(DAY, -10, GETDATE())),
    (@GradeBookId, @Student3Id, 'Assignment', 1, 75.5, 100, 'Good work.', DATEADD(DAY, -12, GETDATE())),
    (@GradeBookId, @Student3Id, 'Assignment', 2, 85.0, 100, 'Much better!', DATEADD(DAY, -8, GETDATE())),
    (@GradeBookId, @Student3Id, 'Exam', 1, 85.5, 100, 'Great improvement!', DATEADD(DAY, -5, GETDATE()));

-- ===================================
-- STEP 3: Verify the inserted data
-- ===================================

SELECT 
    g.GradeId,
    u.FirstName + ' ' + u.LastName AS StudentName,
    c.Title AS CourseTitle,
    g.GradableItemType,
    g.GradableItemId,
    g.Points,
    g.MaxPoints,
    CAST(g.Percentage AS DECIMAL(5,2)) AS Percentage,
    g.Comments,
    CONVERT(VARCHAR, g.GradedAt, 107) AS GradedDate
FROM Grades g
INNER JOIN Users u ON g.UserId = u.UserId
INNER JOIN GradeBooks gb ON g.GradeBookId = gb.GradeBookId
INNER JOIN Courses c ON gb.CourseId = c.CourseId
WHERE g.GradeBookId = @GradeBookId
ORDER BY u.LastName, g.GradedAt DESC;

PRINT 'Dummy grades inserted successfully!';
GO
