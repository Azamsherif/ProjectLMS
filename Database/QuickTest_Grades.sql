-- =============================================
-- Quick Test Script - Copy and Run in SSMS
-- =============================================

USE LMS;
GO

-- ===== STEP 1: Find Your IDs (Run this first) =====
PRINT '===== Students =====' 
SELECT TOP 5 UserId, FirstName + ' ' + LastName AS FullName, Email FROM Users WHERE Role = 'Student';

PRINT '===== GradeBooks =====' 
SELECT TOP 5 gb.GradeBookId, c.Title AS CourseName, c.CourseId 
FROM GradeBooks gb 
JOIN Courses c ON gb.CourseId = c.CourseId;

-- ===== STEP 2: Insert Sample Data =====
-- ?? CHANGE THESE VALUES ??
DECLARE @GB INT = 1;  -- GradeBook ID
DECLARE @S1 INT = 2;  -- Student 1 ID  
DECLARE @S2 INT = 3;  -- Student 2 ID

-- Insert quick test grades
INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Comments, GradedAt)
VALUES 
(@GB, @S1, 'Quiz', 1, 85, 100, 'Good work!', GETDATE()),
(@GB, @S1, 'Assignment', 1, 90, 100, 'Excellent!', GETDATE()),
(@GB, @S2, 'Quiz', 1, 75, 100, 'Keep practicing!', GETDATE()),
(@GB, @S2, 'Assignment', 1, 88, 100, 'Well done!', GETDATE());

PRINT 'Test grades inserted!';

-- ===== STEP 3: Verify =====
SELECT 
    u.FirstName + ' ' + u.LastName AS Student,
    c.Title AS Course,
    g.GradableItemType AS Type,
    CAST(g.Points AS VARCHAR) + '/' + CAST(g.MaxPoints AS VARCHAR) AS Score,
    g.Comments
FROM Grades g
JOIN Users u ON g.UserId = u.UserId
JOIN GradeBooks gb ON g.GradeBookId = gb.GradeBookId
JOIN Courses c ON gb.CourseId = c.CourseId
WHERE g.GradeBookId = @GB
ORDER BY g.GradedAt DESC;

GO
