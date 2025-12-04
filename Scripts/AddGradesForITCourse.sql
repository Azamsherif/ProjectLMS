-- ============================================
-- Script: ????? ????? ????? ???? IT
-- Description: ????? ????? ???? ???? ?? ???? Introduction to IT
-- ============================================

USE LMS;
GO

-- ============================================
-- Step 1: ?????? ?? ???? ?????? ???????
-- ============================================

-- ??? ???????? ??????? (?????? ?? ??? ???? IT)
SELECT CourseId, CourseCode, Title, InstructorId
FROM Courses
WHERE Title LIKE '%IT%' OR CourseCode LIKE '%IT%';

-- ??? ?????? ????????
SELECT TOP 10 UserId, FirstName, LastName, Email, Role
FROM Users
WHERE Role = 'Student'
ORDER BY UserId;

-- ============================================
-- Step 2: ????? GradeBook ?????? (??? ?? ??? ?????)
-- ============================================

DECLARE @CourseId INT;
DECLARE @GradeBookId INT;

-- ???? CourseId ?????? IT (???? ??? ????? ??? ?????? ????)
-- ????? ??????? ????? ??? SELECT ????? ?????? ??? CourseId ??????
SET @CourseId = (SELECT TOP 1 CourseId FROM Courses WHERE Title LIKE '%IT%' OR CourseCode LIKE '%IT%');

-- ?????? ?? ???? GradeBook ??????
IF NOT EXISTS (SELECT 1 FROM GradeBooks WHERE CourseId = @CourseId)
BEGIN
    -- ????? GradeBook ????
    INSERT INTO GradeBooks (CourseId, Name, CreatedAt)
    VALUES (@CourseId, 'IT Course Gradebook', GETDATE());
    
    PRINT '?? ????? GradeBook ???? ??????';
END

-- ?????? ??? GradeBookId
SET @GradeBookId = (SELECT GradeBookId FROM GradeBooks WHERE CourseId = @CourseId);

PRINT 'CourseId: ' + CAST(@CourseId AS VARCHAR(10));
PRINT 'GradeBookId: ' + CAST(@GradeBookId AS VARCHAR(10));

-- ============================================
-- Step 3: ????? ????? ??????
-- ============================================

-- ??????? ??????: ????? ????? ????? ?????? ????????
-- ???? ??????? ??? ?????? ????????? ????

-- ????? Quiz
INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Percentage, Comments, GradedAt)
SELECT 
    @GradeBookId,
    u.UserId,
    'Quiz',
    1, -- Quiz ID
    85.0,
    100.0,
    85.0,
    'Good performance on Quiz 1',
    GETDATE()
FROM Users u
WHERE u.FirstName = 'Ahmed' AND u.LastName = 'Hassan' AND u.Role = 'Student'
AND NOT EXISTS (
    SELECT 1 FROM Grades g 
    WHERE g.GradeBookId = @GradeBookId 
    AND g.UserId = u.UserId 
    AND g.GradableItemType = 'Quiz' 
    AND g.GradableItemId = 1
);

INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Percentage, Comments, GradedAt)
SELECT 
    @GradeBookId,
    u.UserId,
    'Quiz',
    1,
    92.0,
    100.0,
    92.0,
    'Excellent work!',
    GETDATE()
FROM Users u
WHERE u.FirstName = 'Fatima' AND u.LastName = 'Ali' AND u.Role = 'Student'
AND NOT EXISTS (
    SELECT 1 FROM Grades g 
    WHERE g.GradeBookId = @GradeBookId 
    AND g.UserId = u.UserId 
    AND g.GradableItemType = 'Quiz' 
    AND g.GradableItemId = 1
);

-- ????? Assignment
INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Percentage, Comments, GradedAt)
SELECT 
    @GradeBookId,
    u.UserId,
    'Assignment',
    1,
    78.0,
    100.0,
    78.0,
    'Good effort on assignment',
    GETDATE()
FROM Users u
WHERE u.FirstName = 'Mohammed' AND u.LastName = 'Salem' AND u.Role = 'Student'
AND NOT EXISTS (
    SELECT 1 FROM Grades g 
    WHERE g.GradeBookId = @GradeBookId 
    AND g.UserId = u.UserId 
    AND g.GradableItemType = 'Assignment' 
    AND g.GradableItemId = 1
);

INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Percentage, Comments, GradedAt)
SELECT 
    @GradeBookId,
    u.UserId,
    'Assignment',
    1,
    88.0,
    100.0,
    88.0,
    'Very good work',
    GETDATE()
FROM Users u
WHERE u.FirstName = 'Sara' AND u.LastName = 'Ahmed' AND u.Role = 'Student'
AND NOT EXISTS (
    SELECT 1 FROM Grades g 
    WHERE g.GradeBookId = @GradeBookId 
    AND g.UserId = u.UserId 
    AND g.GradableItemType = 'Assignment' 
    AND g.GradableItemId = 1
);

-- ????? Exam
INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Percentage, Comments, GradedAt)
SELECT 
    @GradeBookId,
    u.UserId,
    'Exam',
    1,
    95.0,
    100.0,
    95.0,
    'Outstanding performance!',
    GETDATE()
FROM Users u
WHERE u.FirstName = 'Ali' AND u.LastName = 'Hassan' AND u.Role = 'Student'
AND NOT EXISTS (
    SELECT 1 FROM Grades g 
    WHERE g.GradeBookId = @GradeBookId 
    AND g.UserId = u.UserId 
    AND g.GradableItemType = 'Exam' 
    AND g.GradableItemId = 1
);

-- ============================================
-- Step 4 (Optional): ????? ????? ??????? ???? 5 ????
-- ============================================

-- ??? ??? ???? ????? ????? ??? 5 ???? ???? ??????:
/*
INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Percentage, Comments, GradedAt)
SELECT TOP 5
    @GradeBookId,
    u.UserId,
    'Quiz',
    2,
    CAST((RAND(CHECKSUM(NEWID())) * (100 - 60) + 60) AS DECIMAL(5,2)), -- ???? ??????? ??? 60 ? 100
    100.0,
    CAST((RAND(CHECKSUM(NEWID())) * (100 - 60) + 60) AS DECIMAL(5,2)),
    'Random grade for Quiz 2',
    GETDATE()
FROM Users u
WHERE u.Role = 'Student'
AND NOT EXISTS (
    SELECT 1 FROM Grades g 
    WHERE g.GradeBookId = @GradeBookId 
    AND g.UserId = u.UserId 
    AND g.GradableItemType = 'Quiz' 
    AND g.GradableItemId = 2
)
ORDER BY NEWID();
*/

-- ============================================
-- Step 5: ?????? ?? ???????
-- ============================================

-- ??? ???? ??????? ??????? ???? ??????
SELECT 
    g.GradeId,
    u.FirstName + ' ' + u.LastName AS StudentName,
    c.Title AS CourseName,
    g.GradableItemType,
    g.Points,
    g.MaxPoints,
    g.Percentage AS [Percentage%],
    g.Comments,
    g.GradedAt
FROM Grades g
INNER JOIN Users u ON g.UserId = u.UserId
INNER JOIN GradeBooks gb ON g.GradeBookId = gb.GradeBookId
INNER JOIN Courses c ON gb.CourseId = c.CourseId
WHERE gb.CourseId = @CourseId
ORDER BY u.LastName, u.FirstName, g.GradedAt DESC;

-- ???????? ???????
SELECT 
    COUNT(*) AS TotalGrades,
    COUNT(DISTINCT g.UserId) AS UniqueStudents,
    AVG(g.Percentage) AS AveragePercentage,
    MIN(g.Points) AS MinPoints,
    MAX(g.Points) AS MaxPoints
FROM Grades g
INNER JOIN GradeBooks gb ON g.GradeBookId = gb.GradeBookId
WHERE gb.CourseId = @CourseId;

PRINT '============================================';
PRINT '?? ????? ??????? ?????!';
PRINT '============================================';
GO
