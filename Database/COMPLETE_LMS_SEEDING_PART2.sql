-- =============================================
-- ?? COMPLETE LMS DATABASE SEEDING - PART 2
-- Enrollments, Lectures, Quizzes, Grades, etc.
-- =============================================

USE LMS;
GO

SET NOCOUNT ON;

PRINT '';
PRINT '========================================';
PRINT '   LMS Seeding - Part 2                ';
PRINT '========================================';
PRINT '';

-- Get IDs from Part 1
DECLARE @Inst1Id INT, @Inst2Id INT, @Inst3Id INT;
DECLARE @Stud1Id INT, @Stud2Id INT, @Stud3Id INT, @Stud4Id INT, @Stud5Id INT, @Stud6Id INT;
DECLARE @Course1Id INT, @Course2Id INT, @Course3Id INT, @Course4Id INT, @Course5Id INT;
DECLARE @GB1 INT, @GB2 INT, @GB3 INT, @GB4 INT, @GB5 INT;
DECLARE @AIModel1 INT = 1, @AIModel2 INT = 2;

-- Get User IDs
SELECT @Inst1Id = UserId FROM Users WHERE Email = 'dr.ahmed@lms.com';
SELECT @Stud1Id = UserId FROM Users WHERE Email = 'mohamed.ahmed@student.lms.com';
SELECT @Stud2Id = UserId FROM Users WHERE Email = 'ahmed.ali@student.lms.com';
SELECT @Stud3Id = UserId FROM Users WHERE Email = 'sara.mahmoud@student.lms.com';
SELECT @Stud4Id = UserId FROM Users WHERE Email = 'fatma.abdullah@student.lms.com';
SELECT @Stud5Id = UserId FROM Users WHERE Email = 'omar.hassan@student.lms.com';
SELECT @Stud6Id = UserId FROM Users WHERE Email = 'mariam.ibrahim@student.lms.com';

-- Get Course IDs
SELECT @Course1Id = CourseId FROM Courses WHERE CourseCode = 'CS101';
SELECT @Course2Id = CourseId FROM Courses WHERE CourseCode = 'CS201';
SELECT @Course3Id = CourseId FROM Courses WHERE CourseCode = 'MATH101';

-- Get GradeBook IDs
SELECT @GB1 = GradeBookId FROM GradeBooks WHERE CourseId = @Course1Id;
SELECT @GB2 = GradeBookId FROM GradeBooks WHERE CourseId = @Course2Id;
SELECT @GB3 = GradeBookId FROM GradeBooks WHERE CourseId = @Course3Id;

-- =============================================
-- STEP 11: Course Enrollments (18 enrollments)
-- =============================================
PRINT '? [11/25] Creating Course Enrollments...';

IF NOT EXISTS (SELECT 1 FROM CourseEnrollments WHERE UserId = @Stud1Id AND CourseId = @Course1Id)
BEGIN
    INSERT INTO CourseEnrollments (UserId, CourseId, EnrolledAt, Status, FinalGrade)
    VALUES 
        -- CS101 (6 students)
        (@Stud1Id, @Course1Id, DATEADD(DAY, -60, GETDATE()), 'Enrolled', NULL),
        (@Stud2Id, @Course1Id, DATEADD(DAY, -58, GETDATE()), 'Enrolled', NULL),
        (@Stud3Id, @Course1Id, DATEADD(DAY, -59, GETDATE()), 'Enrolled', NULL),
        (@Stud4Id, @Course1Id, DATEADD(DAY, -57, GETDATE()), 'Enrolled', NULL),
        (@Stud5Id, @Course1Id, DATEADD(DAY, -61, GETDATE()), 'Enrolled', NULL),
        (@Stud6Id, @Course1Id, DATEADD(DAY, -60, GETDATE()), 'Enrolled', NULL),
        
        -- CS201 (6 students)
        (@Stud1Id, @Course2Id, DATEADD(DAY, -55, GETDATE()), 'Enrolled', NULL),
        (@Stud2Id, @Course2Id, DATEADD(DAY, -54, GETDATE()), 'Enrolled', NULL),
        (@Stud3Id, @Course2Id, DATEADD(DAY, -56, GETDATE()), 'Enrolled', NULL),
        (@Stud4Id, @Course2Id, DATEADD(DAY, -55, GETDATE()), 'Enrolled', NULL),
        (@Stud5Id, @Course2Id, DATEADD(DAY, -53, GETDATE()), 'Enrolled', NULL),
        (@Stud6Id, @Course2Id, DATEADD(DAY, -54, GETDATE()), 'Enrolled', NULL),
        
        -- MATH101 (6 students)
        (@Stud1Id, @Course3Id, DATEADD(DAY, -50, GETDATE()), 'Enrolled', NULL),
        (@Stud2Id, @Course3Id, DATEADD(DAY, -49, GETDATE()), 'Enrolled', NULL),
        (@Stud3Id, @Course3Id, DATEADD(DAY, -51, GETDATE()), 'Enrolled', NULL),
        (@Stud4Id, @Course3Id, DATEADD(DAY, -50, GETDATE()), 'Enrolled', NULL),
        (@Stud5Id, @Course3Id, DATEADD(DAY, -48, GETDATE()), 'Enrolled', NULL),
        (@Stud6Id, @Course3Id, DATEADD(DAY, -49, GETDATE()), 'Enrolled', NULL);
    
    PRINT '  ? Created 18 course enrollments';
END
ELSE
    PRINT '  ? Course enrollments already exist';

-- =============================================
-- STEP 12: Lectures (15 lectures)
-- =============================================
PRINT '? [12/25] Creating Lectures...';

DECLARE @Lec1 INT, @Lec2 INT, @Lec3 INT, @Lec4 INT, @Lec5 INT;

IF NOT EXISTS (SELECT 1 FROM Lectures WHERE CourseId = @Course1Id)
BEGIN
    INSERT INTO Lectures (CourseId, Title, Description, OrderIndex)
    VALUES 
        -- CS101 Lectures
        (@Course1Id, 'Introduction to C#', 'Overview of C# and .NET framework', 1),
        (@Course1Id, 'Variables and Data Types', 'Understanding variables, data types, and operators', 2),
        (@Course1Id, 'Control Flow', 'If statements, loops, and switch cases', 3),
        (@Course1Id, 'Functions and Methods', 'Creating and using functions', 4),
        (@Course1Id, 'Object-Oriented Programming', 'Classes, objects, and inheritance', 5),
        
        -- CS201 Lectures
        (@Course2Id, 'Arrays and Lists', 'Working with arrays and dynamic lists', 1),
        (@Course2Id, 'Stacks and Queues', 'LIFO and FIFO data structures', 2),
        (@Course2Id, 'Trees and Graphs', 'Hierarchical and network data structures', 3),
        (@Course2Id, 'Sorting Algorithms', 'Bubble, Quick, and Merge sort', 4),
        (@Course2Id, 'Algorithm Analysis', 'Big O notation and complexity', 5),
        
        -- MATH101 Lectures
        (@Course3Id, 'Limits and Continuity', 'Introduction to calculus concepts', 1),
        (@Course3Id, 'Derivatives', 'Differentiation rules and applications', 2),
        (@Course3Id, 'Integration', 'Definite and indefinite integrals', 3),
        (@Course3Id, 'Applications of Integration', 'Area, volume, and physics applications', 4),
        (@Course3Id, 'Series and Sequences', 'Infinite series and convergence', 5);
    
    SELECT @Lec1 = LectureId FROM Lectures WHERE CourseId = @Course1Id AND OrderIndex = 1;
    SELECT @Lec2 = LectureId FROM Lectures WHERE CourseId = @Course1Id AND OrderIndex = 2;
    SELECT @Lec3 = LectureId FROM Lectures WHERE CourseId = @Course2Id AND OrderIndex = 1;
    SELECT @Lec4 = LectureId FROM Lectures WHERE CourseId = @Course2Id AND OrderIndex = 2;
    SELECT @Lec5 = LectureId FROM Lectures WHERE CourseId = @Course3Id AND OrderIndex = 1;
    
    PRINT '  ? Created 15 lectures';
END
ELSE
BEGIN
    SELECT @Lec1 = LectureId FROM Lectures WHERE CourseId = @Course1Id AND OrderIndex = 1;
    SELECT @Lec2 = LectureId FROM Lectures WHERE CourseId = @Course1Id AND OrderIndex = 2;
    SELECT @Lec3 = LectureId FROM Lectures WHERE CourseId = @Course2Id AND OrderIndex = 1;
    SELECT @Lec4 = LectureId FROM Lectures WHERE CourseId = @Course2Id AND OrderIndex = 2;
    SELECT @Lec5 = LectureId FROM Lectures WHERE CourseId = @Course3Id AND OrderIndex = 1;
    PRINT '  ? Lectures already exist';
END

-- =============================================
-- STEP 13: Learning Assets (20 assets)
-- =============================================
PRINT '? [13/25] Creating Learning Assets...';

IF NOT EXISTS (SELECT 1 FROM LearningAssets WHERE LectureId = @Lec1)
BEGIN
    INSERT INTO LearningAssets (LectureId, Title, AssetType, FileUrl, Description)
    VALUES 
        -- Lecture 1 assets
        (@Lec1, 'C# Introduction Slides', 'PDF', '/assets/cs101/lec1_slides.pdf', 'Presentation slides'),
        (@Lec1, 'Setup Visual Studio', 'Video', 'https://youtube.com/watch?v=setup', 'Installation guide'),
        (@Lec1, 'First C# Program', 'Code', '/assets/cs101/lec1_hello.cs', 'Hello World example'),
        
        -- Lecture 2 assets
        (@Lec2, 'Variables Tutorial', 'PDF', '/assets/cs101/lec2_variables.pdf', 'Variable types guide'),
        (@Lec2, 'Data Types Video', 'Video', 'https://youtube.com/watch?v=datatypes', 'Video explanation'),
        (@Lec2, 'Practice Exercises', 'Document', '/assets/cs101/lec2_exercises.docx', 'Practice problems'),
        
        -- Lecture 3 assets (CS201)
        (@Lec3, 'Arrays in C#', 'PDF', '/assets/cs201/lec1_arrays.pdf', 'Arrays comprehensive guide'),
        (@Lec3, 'List Operations', 'Video', 'https://youtube.com/watch?v=lists', 'List methods demo'),
        (@Lec3, 'Code Examples', 'Code', '/assets/cs201/lec1_examples.cs', 'Working examples'),
        
        -- Lecture 4 assets (CS201)
        (@Lec4, 'Stack Implementation', 'PDF', '/assets/cs201/lec2_stack.pdf', 'Stack data structure'),
        (@Lec4, 'Queue Tutorial', 'Video', 'https://youtube.com/watch?v=queue', 'Queue explained'),
        (@Lec4, 'Practice Code', 'Code', '/assets/cs201/lec2_practice.cs', 'Hands-on exercises'),
        
        -- Lecture 5 assets (MATH101)
        (@Lec5, 'Limits Introduction', 'PDF', '/assets/math101/lec1_limits.pdf', 'Limits theory'),
        (@Lec5, 'Limits Examples', 'Video', 'https://youtube.com/watch?v=limits', 'Worked examples'),
        (@Lec5, 'Problem Set 1', 'Document', '/assets/math101/lec1_problems.pdf', 'Practice problems'),
        
        -- Additional resources
        (@Lec1, 'C# Cheat Sheet', 'Document', '/assets/cs101/cheatsheet.pdf', 'Quick reference'),
        (@Lec2, 'Operators Guide', 'Link', 'https://docs.microsoft.com/csharp/operators', 'Official docs'),
        (@Lec3, 'Generic Collections', 'Link', 'https://docs.microsoft.com/collections', 'Collections guide'),
        (@Lec4, 'Algorithm Visualizer', 'Link', 'https://visualgo.net', 'Interactive visualization'),
        (@Lec5, 'Calculus Khan Academy', 'Link', 'https://khanacademy.org/calculus', 'Free tutorials');
    
    PRINT '  ? Created 20 learning assets';
END
ELSE
    PRINT '  ? Learning assets already exist';

-- =============================================
-- STEP 14: Quizzes (6 quizzes)
-- =============================================
PRINT '? [14/25] Creating Quizzes...';

DECLARE @Quiz1 INT, @Quiz2 INT, @Quiz3 INT, @Quiz4 INT, @Quiz5 INT, @Quiz6 INT;

IF NOT EXISTS (SELECT 1 FROM Quizzes WHERE CourseId = @Course1Id AND Title = 'Quiz 1: C# Basics')
BEGIN
    INSERT INTO Quizzes (CourseId, Title, Description, DueDate, TimeLimitMinutes, IsDeleted)
    VALUES 
        -- CS101 Quizzes
        (@Course1Id, 'Quiz 1: C# Basics', 'Test your knowledge of C# fundamentals', DATEADD(DAY, -20, GETDATE()), 30, 0),
        (@Course1Id, 'Quiz 2: Control Flow', 'Loops and conditional statements', DATEADD(DAY, -10, GETDATE()), 45, 0),
        
        -- CS201 Quizzes
        (@Course2Id, 'Quiz 1: Arrays & Lists', 'Data structures quiz', DATEADD(DAY, -15, GETDATE()), 40, 0),
        (@Course2Id, 'Quiz 2: Stacks & Queues', 'LIFO/FIFO structures', DATEADD(DAY, -5, GETDATE()), 35, 0),
        
        -- MATH101 Quizzes
        (@Course3Id, 'Quiz 1: Limits', 'Limits and continuity', DATEADD(DAY, -12, GETDATE()), 50, 0),
        (@Course3Id, 'Quiz 2: Derivatives', 'Differentiation quiz', DATEADD(DAY, -2, GETDATE()), 60, 0);
    
    SELECT @Quiz1 = QuizId FROM Quizzes WHERE CourseId = @Course1Id AND Title = 'Quiz 1: C# Basics';
    SELECT @Quiz2 = QuizId FROM Quizzes WHERE CourseId = @Course1Id AND Title = 'Quiz 2: Control Flow';
    SELECT @Quiz3 = QuizId FROM Quizzes WHERE CourseId = @Course2Id AND Title = 'Quiz 1: Arrays & Lists';
    SELECT @Quiz4 = QuizId FROM Quizzes WHERE CourseId = @Course2Id AND Title = 'Quiz 2: Stacks & Queues';
    SELECT @Quiz5 = QuizId FROM Quizzes WHERE CourseId = @Course3Id AND Title = 'Quiz 1: Limits';
    SELECT @Quiz6 = QuizId FROM Quizzes WHERE CourseId = @Course3Id AND Title = 'Quiz 2: Derivatives';
    
    PRINT '  ? Created 6 quizzes';
END
ELSE
BEGIN
    SELECT @Quiz1 = QuizId FROM Quizzes WHERE CourseId = @Course1Id AND Title = 'Quiz 1: C# Basics';
    SELECT @Quiz2 = QuizId FROM Quizzes WHERE CourseId = @Course1Id AND Title = 'Quiz 2: Control Flow';
    PRINT '  ? Quizzes already exist';
END

-- Continue to Part 3...
PRINT '';
PRINT '? Phase 2 complete (Enrollments & Content)';
PRINT 'Continue with quizzes and grades...';

GO
