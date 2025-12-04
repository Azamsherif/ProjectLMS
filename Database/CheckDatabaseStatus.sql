-- =============================================
-- ?????? ?? ???????? ???????? ???????? ????????
-- =============================================

USE LMS;
GO

PRINT '===== 1. ?????? ?? ???? Users =====';
SELECT 
    COUNT(*) AS TotalUsers,
    SUM(CASE WHEN Role = 'Student' THEN 1 ELSE 0 END) AS Students,
    SUM(CASE WHEN Role = 'Instructor' THEN 1 ELSE 0 END) AS Instructors
FROM Users;

SELECT TOP 5 
    UserId, 
    FirstName + ' ' + LastName AS FullName, 
    Email, 
    Role,
    IsActive
FROM Users 
WHERE Role IN ('Student', 'Instructor')
ORDER BY Role, UserId;

PRINT '';
PRINT '===== 2. ?????? ?? ???? Courses =====';
SELECT 
    COUNT(*) AS TotalCourses,
    SUM(CASE WHEN Status = 'Active' THEN 1 ELSE 0 END) AS ActiveCourses
FROM Courses;

SELECT TOP 5
    CourseId,
    Title,
    CourseCode,
    InstructorId,
    Status
FROM Courses
ORDER BY CourseId;

PRINT '';
PRINT '===== 3. ?????? ?? ???? GradeBooks =====';
SELECT 
    COUNT(*) AS TotalGradeBooks
FROM GradeBooks;

SELECT TOP 5
    gb.GradeBookId,
    gb.CourseId,
    c.Title AS CourseTitle,
    c.InstructorId,
    gb.Name AS GradeBookName
FROM GradeBooks gb
LEFT JOIN Courses c ON gb.CourseId = c.CourseId
ORDER BY gb.GradeBookId;

PRINT '';
PRINT '===== 4. ?????? ?? ??????? ???????? =====';
SELECT COUNT(*) AS TotalGrades FROM Grades;

SELECT TOP 10
    g.GradeId,
    u.FirstName + ' ' + u.LastName AS StudentName,
    c.Title AS CourseTitle,
    g.GradableItemType,
    g.Points,
    g.MaxPoints,
    g.GradedAt
FROM Grades g
LEFT JOIN Users u ON g.UserId = u.UserId
LEFT JOIN GradeBooks gb ON g.GradeBookId = gb.GradeBookId
LEFT JOIN Courses c ON gb.CourseId = c.CourseId
ORDER BY g.GradedAt DESC;

PRINT '';
PRINT '===== 5. ?????? ?? CourseEnrollments =====';
SELECT COUNT(*) AS TotalEnrollments FROM CourseEnrollments;

SELECT TOP 5
    ce.EnrollmentId,
    u.FirstName + ' ' + u.LastName AS StudentName,
    c.Title AS CourseTitle,
    ce.Status,
    ce.EnrolledAt
FROM CourseEnrollments ce
LEFT JOIN Users u ON ce.UserId = u.UserId
LEFT JOIN Courses c ON ce.CourseId = c.CourseId
ORDER BY ce.EnrollmentId DESC;

GO
