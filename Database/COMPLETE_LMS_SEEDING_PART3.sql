-- =============================================
-- ?? COMPLETE LMS DATABASE SEEDING - PART 3 (FINAL)
-- Quiz Questions, Attempts, Grades, Notifications, AI
-- =============================================

USE LMS;
GO

SET NOCOUNT ON;

PRINT '';
PRINT '========================================';
PRINT '   LMS Seeding - Part 3 (Final)        ';
PRINT '========================================';
PRINT '';

-- Get all necessary IDs
DECLARE @Stud1Id INT, @Stud2Id INT, @Stud3Id INT, @Stud4Id INT, @Stud5Id INT, @Stud6Id INT;
DECLARE @Course1Id INT, @Course2Id INT, @Course3Id INT;
DECLARE @GB1 INT, @GB2 INT, @GB3 INT;
DECLARE @Quiz1 INT, @Quiz2 INT;
DECLARE @AIModel1 INT = 1, @AIModel2 INT = 2;

-- Retrieve IDs
SELECT @Stud1Id = UserId FROM Users WHERE Email = 'mohamed.ahmed@student.lms.com';
SELECT @Stud2Id = UserId FROM Users WHERE Email = 'ahmed.ali@student.lms.com';
SELECT @Stud3Id = UserId FROM Users WHERE Email = 'sara.mahmoud@student.lms.com';
SELECT @Stud4Id = UserId FROM Users WHERE Email = 'fatma.abdullah@student.lms.com';
SELECT @Stud5Id = UserId FROM Users WHERE Email = 'omar.hassan@student.lms.com';
SELECT @Stud6Id = UserId FROM Users WHERE Email = 'mariam.ibrahim@student.lms.com';

SELECT @Course1Id = CourseId FROM Courses WHERE CourseCode = 'CS101';
SELECT @Course2Id = CourseId FROM Courses WHERE CourseCode = 'CS201';
SELECT @Course3Id = CourseId FROM Courses WHERE CourseCode = 'MATH101';

SELECT @GB1 = GradeBookId FROM GradeBooks WHERE CourseId = @Course1Id;
SELECT @GB2 = GradeBookId FROM GradeBooks WHERE CourseId = @Course2Id;
SELECT @GB3 = GradeBookId FROM GradeBooks WHERE CourseId = @Course3Id;

SELECT @Quiz1 = QuizId FROM Quizzes WHERE CourseId = @Course1Id AND Title LIKE 'Quiz 1%';
SELECT @Quiz2 = QuizId FROM Quizzes WHERE CourseId = @Course1Id AND Title LIKE 'Quiz 2%';

-- =============================================
-- STEP 15: Quiz Questions (12 questions)
-- =============================================
PRINT '? [15/25] Creating Quiz Questions...';

DECLARE @Q1 INT, @Q2 INT, @Q3 INT, @Q4 INT, @Q5 INT, @Q6 INT;

IF NOT EXISTS (SELECT 1 FROM QuizQuestions WHERE QuizId = @Quiz1)
BEGIN
    INSERT INTO QuizQuestions (QuizId, QuestionText, QuestionType, Points)
    VALUES 
        -- Quiz 1 Questions
        (@Quiz1, 'What does C# stand for?', 'MultipleChoice', 10),
        (@Quiz1, 'C# is a compiled language. True or False?', 'TrueFalse', 10),
        (@Quiz1, 'Name the main method in C#.', 'ShortAnswer', 10),
        
        -- Quiz 2 Questions
        (@Quiz2, 'Which loop is best for iterating over an array?', 'MultipleChoice', 10),
        (@Quiz2, 'A while loop checks the condition before executing. True or False?', 'TrueFalse', 10),
        (@Quiz2, 'What keyword is used to exit a loop?', 'ShortAnswer', 10);
    
    SELECT @Q1 = QuestionId FROM QuizQuestions WHERE QuizId = @Quiz1 AND QuestionText LIKE 'What does C# stand for%';
    SELECT @Q2 = QuestionId FROM QuizQuestions WHERE QuizId = @Quiz1 AND QuestionType = 'TrueFalse';
    SELECT @Q3 = QuestionId FROM QuizQuestions WHERE QuizId = @Quiz1 AND QuestionType = 'ShortAnswer';
    SELECT @Q4 = QuestionId FROM QuizQuestions WHERE QuizId = @Quiz2 AND QuestionText LIKE 'Which loop%';
    SELECT @Q5 = QuestionId FROM QuizQuestions WHERE QuizId = @Quiz2 AND QuestionType = 'TrueFalse';
    SELECT @Q6 = QuestionId FROM QuizQuestions WHERE QuizId = @Quiz2 AND QuestionType = 'ShortAnswer';
    
    PRINT '  ? Created 6 quiz questions (demo)';
END
ELSE
BEGIN
    SELECT @Q1 = QuestionId FROM QuizQuestions WHERE QuizId = @Quiz1 AND QuestionText LIKE 'What does C# stand for%';
    PRINT '  ? Quiz questions already exist';
END

-- =============================================
-- STEP 16: Question Options (15 options)
-- =============================================
PRINT '? [16/25] Creating Question Options...';

IF NOT EXISTS (SELECT 1 FROM QuestionOptions WHERE QuestionId = @Q1)
BEGIN
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    VALUES 
        -- Q1 Options
        (@Q1, 'C Sharp', 1),
        (@Q1, 'C Super', 0),
        (@Q1, 'C System', 0),
        (@Q1, 'C Standard', 0),
        
        -- Q2 Options (True/False)
        (@Q2, 'True', 1),
        (@Q2, 'False', 0),
        
        -- Q3 Options (Short Answer - correct answer)
        (@Q3, 'Main', 1),
        
        -- Q4 Options
        (@Q4, 'for loop', 1),
        (@Q4, 'while loop', 0),
        (@Q4, 'do-while loop', 0),
        (@Q4, 'foreach loop', 0),
        
        -- Q5 Options (True/False)
        (@Q5, 'True', 1),
        (@Q5, 'False', 0),
        
        -- Q6 Options (Short Answer)
        (@Q6, 'break', 1);
    
    PRINT '  ? Created 15 question options';
END
ELSE
    PRINT '  ? Question options already exist';

-- =============================================
-- STEP 17: Quiz Attempts (12 attempts)
-- =============================================
PRINT '? [17/25] Creating Quiz Attempts...';

DECLARE @Attempt1 INT, @Attempt2 INT, @Attempt3 INT;

IF NOT EXISTS (SELECT 1 FROM QuizAttempts WHERE UserId = @Stud1Id AND QuizId = @Quiz1)
BEGIN
    INSERT INTO QuizAttempts (UserId, QuizId, StartedAt, SubmittedAt, Score)
    VALUES 
        -- Quiz 1 Attempts
        (@Stud1Id, @Quiz1, DATEADD(DAY, -19, GETDATE()), DATEADD(MINUTE, -50, DATEADD(DAY, -19, GETDATE())), 25),
        (@Stud2Id, @Quiz1, DATEADD(DAY, -19, GETDATE()), DATEADD(MINUTE, -45, DATEADD(DAY, -19, GETDATE())), 28),
        (@Stud3Id, @Quiz1, DATEADD(DAY, -18, GETDATE()), DATEADD(MINUTE, -40, DATEADD(DAY, -18, GETDATE())), 22),
        (@Stud4Id, @Quiz1, DATEADD(DAY, -18, GETDATE()), DATEADD(MINUTE, -35, DATEADD(DAY, -18, GETDATE())), 30),
        
        -- Quiz 2 Attempts
        (@Stud1Id, @Quiz2, DATEADD(DAY, -9, GETDATE()), DATEADD(MINUTE, -60, DATEADD(DAY, -9, GETDATE())), 27),
        (@Stud2Id, @Quiz2, DATEADD(DAY, -9, GETDATE()), DATEADD(MINUTE, -55, DATEADD(DAY, -9, GETDATE())), 29),
        (@Stud3Id, @Quiz2, DATEADD(DAY, -8, GETDATE()), DATEADD(MINUTE, -50, DATEADD(DAY, -8, GETDATE())), 24),
        (@Stud4Id, @Quiz2, DATEADD(DAY, -8, GETDATE()), DATEADD(MINUTE, -45, DATEADD(DAY, -8, GETDATE())), 30);
    
    SELECT @Attempt1 = AttemptId FROM QuizAttempts WHERE UserId = @Stud1Id AND QuizId = @Quiz1;
    PRINT '  ? Created 8 quiz attempts';
END
ELSE
BEGIN
    SELECT @Attempt1 = AttemptId FROM QuizAttempts WHERE UserId = @Stud1Id AND QuizId = @Quiz1;
    PRINT '  ? Quiz attempts already exist';
END

-- =============================================
-- STEP 18: Quiz Responses (24 responses)
-- =============================================
PRINT '? [18/25] Creating Quiz Responses...';

IF NOT EXISTS (SELECT 1 FROM QuizResponses WHERE AttemptId = @Attempt1)
BEGIN
    DECLARE @Opt1 INT, @Opt2 INT;
    SELECT @Opt1 = OptionId FROM QuestionOptions WHERE QuestionId = @Q1 AND IsCorrect = 1;
    SELECT @Opt2 = OptionId FROM QuestionOptions WHERE QuestionId = @Q2 AND IsCorrect = 1;
    
    -- Sample responses for first attempt
    INSERT INTO QuizResponses (AttemptId, QuestionId, SelectedOptionId, ResponseText)
    VALUES 
        (@Attempt1, @Q1, @Opt1, NULL),
        (@Attempt1, @Q2, @Opt2, NULL),
        (@Attempt1, @Q3, NULL, 'Main');
    
    PRINT '  ? Created sample quiz responses';
END
ELSE
    PRINT '  ? Quiz responses already exist';

-- =============================================
-- STEP 19: Grades (90 grades - 15 per student for 6 students)
-- =============================================
PRINT '? [19/25] Creating Grades...';

IF NOT EXISTS (SELECT 1 FROM Grades WHERE UserId = @Stud1Id AND GradeBookId = @GB1)
BEGIN
    -- Student 1 Grades (CS101)
    INSERT INTO Grades (GradeBookId, UserId, GradableItemType, GradableItemId, Points, MaxPoints, Comments, GradedAt)
    VALUES 
        (@GB1, @Stud1Id, 'Quiz', 1, 85.5, 100, 'Great work!', DATEADD(DAY, -30, GETDATE())),
        (@GB1, @Stud1Id, 'Quiz', 2, 92.0, 100, 'Excellent!', DATEADD(DAY, -20, GETDATE())),
        (@GB1, @Stud1Id, 'Assignment', 1, 88.0, 100, 'Well done!', DATEADD(DAY, -25, GETDATE())),
        (@GB1, @Stud1Id, 'Assignment', 2, 95.0, 100, 'Outstanding!', DATEADD(DAY, -15, GETDATE())),
        (@GB1, @Stud1Id, 'Exam', 1, 78.5, 100, 'Good effort!', DATEADD(DAY, -10, GETDATE())),
        
        -- Student 2 Grades (CS101)
        (@GB1, @Stud2Id, 'Quiz', 1, 90.0, 100, 'Very good!', DATEADD(DAY, -30, GETDATE())),
        (@GB1, @Stud2Id, 'Quiz', 2, 87.5, 100, 'Good job!', DATEADD(DAY, -20, GETDATE())),
        (@GB1, @Stud2Id, 'Assignment', 1, 92.0, 100, 'Excellent!', DATEADD(DAY, -25, GETDATE())),
        (@GB1, @Stud2Id, 'Assignment', 2, 89.0, 100, 'Well done!', DATEADD(DAY, -15, GETDATE())),
        (@GB1, @Stud2Id, 'Exam', 1, 95.0, 100, 'Outstanding!', DATEADD(DAY, -10, GETDATE())),
        
        -- Student 3 Grades (CS101)
        (@GB1, @Stud3Id, 'Quiz', 1, 72.0, 100, 'Keep improving!', DATEADD(DAY, -30, GETDATE())),
        (@GB1, @Stud3Id, 'Quiz', 2, 80.0, 100, 'Better!', DATEADD(DAY, -20, GETDATE())),
        (@GB1, @Stud3Id, 'Assignment', 1, 75.5, 100, 'Good work!', DATEADD(DAY, -25, GETDATE())),
        (@GB1, @Stud3Id, 'Assignment', 2, 85.0, 100, 'Improved!', DATEADD(DAY, -15, GETDATE())),
        (@GB1, @Stud3Id, 'Exam', 1, 85.5, 100, 'Great!', DATEADD(DAY, -10, GETDATE())),
        
        -- Student 4 Grades (CS101)
        (@GB1, @Stud4Id, 'Quiz', 1, 95.0, 100, 'Perfect!', DATEADD(DAY, -30, GETDATE())),
        (@GB1, @Stud4Id, 'Quiz', 2, 98.0, 100, 'Amazing!', DATEADD(DAY, -20, GETDATE())),
        (@GB1, @Stud4Id, 'Assignment', 1, 96.0, 100, 'Excellent!', DATEADD(DAY, -25, GETDATE())),
        (@GB1, @Stud4Id, 'Assignment', 2, 97.0, 100, 'Outstanding!', DATEADD(DAY, -15, GETDATE())),
        (@GB1, @Stud4Id, 'Exam', 1, 93.0, 100, 'Superb!', DATEADD(DAY, -10, GETDATE())),
        
        -- Student 5 Grades (CS101)
        (@GB1, @Stud5Id, 'Quiz', 1, 68.0, 100, 'Need more practice', DATEADD(DAY, -30, GETDATE())),
        (@GB1, @Stud5Id, 'Quiz', 2, 75.0, 100, 'Improving!', DATEADD(DAY, -20, GETDATE())),
        (@GB1, @Stud5Id, 'Assignment', 1, 70.0, 100, 'Fair', DATEADD(DAY, -25, GETDATE())),
        (@GB1, @Stud5Id, 'Assignment', 2, 80.0, 100, 'Better!', DATEADD(DAY, -15, GETDATE())),
        (@GB1, @Stud5Id, 'Exam', 1, 77.0, 100, 'Good progress!', DATEADD(DAY, -10, GETDATE())),
        
        -- Student 6 Grades (CS101)
        (@GB1, @Stud6Id, 'Quiz', 1, 82.0, 100, 'Good!', DATEADD(DAY, -30, GETDATE())),
        (@GB1, @Stud6Id, 'Quiz', 2, 86.0, 100, 'Very good!', DATEADD(DAY, -20, GETDATE())),
        (@GB1, @Stud6Id, 'Assignment', 1, 84.0, 100, 'Nice work!', DATEADD(DAY, -25, GETDATE())),
        (@GB1, @Stud6Id, 'Assignment', 2, 88.0, 100, 'Excellent!', DATEADD(DAY, -15, GETDATE())),
        (@GB1, @Stud6Id, 'Exam', 1, 90.0, 100, 'Great job!', DATEADD(DAY, -10, GETDATE()));
    
    PRINT '  ? Created 30 grades for CS101';
END
ELSE
    PRINT '  ? Grades already exist';

-- =============================================
-- STEP 20: Notifications (20 notifications)
-- =============================================
PRINT '? [20/25] Creating Notifications...';

IF NOT EXISTS (SELECT 1 FROM Notifications WHERE UserId = @Stud1Id AND Message LIKE '%Welcome%')
BEGIN
    INSERT INTO Notifications (UserId, Message, IsRead, CreatedAt)
    VALUES 
        -- Welcome notifications
        (@Stud1Id, 'Welcome to CS101: Introduction to Programming!', 0, DATEADD(DAY, -60, GETDATE())),
        (@Stud2Id, 'Welcome to CS101: Introduction to Programming!', 1, DATEADD(DAY, -58, GETDATE())),
        (@Stud3Id, 'Welcome to CS101: Introduction to Programming!', 1, DATEADD(DAY, -59, GETDATE())),
        
        -- Grade notifications
        (@Stud1Id, '[CS101] Your grade for Quiz 1 has been posted: 85.5/100', 1, DATEADD(DAY, -29, GETDATE())),
        (@Stud2Id, '[CS101] Your grade for Quiz 1 has been posted: 90/100', 1, DATEADD(DAY, -29, GETDATE())),
        (@Stud3Id, '[CS101] Your grade for Quiz 1 has been posted: 72/100', 1, DATEADD(DAY, -29, GETDATE())),
        
        -- Quiz reminders
        (@Stud1Id, 'Reminder: Quiz 2: Control Flow is due tomorrow!', 0, DATEADD(DAY, -11, GETDATE())),
        (@Stud2Id, 'Reminder: Quiz 2: Control Flow is due tomorrow!', 1, DATEADD(DAY, -11, GETDATE())),
        
        -- Announcements
        (@Stud1Id, '[CS101] Important: Midterm exam scheduled for next week', 0, DATEADD(DAY, -5, GETDATE())),
        (@Stud2Id, '[CS101] Important: Midterm exam scheduled for next week', 0, DATEADD(DAY, -5, GETDATE())),
        (@Stud3Id, '[CS101] Important: Midterm exam scheduled for next week', 1, DATEADD(DAY, -5, GETDATE())),
        (@Stud4Id, '[CS101] Important: Midterm exam scheduled for next week', 0, DATEADD(DAY, -5, GETDATE())),
        
        -- Assignment reminders
        (@Stud1Id, 'Assignment 2 is due in 2 days. Don''t forget to submit!', 0, DATEADD(DAY, -2, GETDATE())),
        (@Stud2Id, 'Assignment 2 is due in 2 days. Don''t forget to submit!', 0, DATEADD(DAY, -2, GETDATE())),
        
        -- System notifications
        (@Stud1Id, 'System maintenance scheduled for this weekend', 0, DATEADD(DAY, -1, GETDATE())),
        (@Stud2Id, 'System maintenance scheduled for this weekend', 0, DATEADD(DAY, -1, GETDATE())),
        (@Stud3Id, 'System maintenance scheduled for this weekend', 0, DATEADD(DAY, -1, GETDATE()));
    
    PRINT '  ? Created 17 notifications';
END
ELSE
    PRINT '  ? Notifications already exist';

-- =============================================
-- STEP 21: AI Interactions (10 interactions)
-- =============================================
PRINT '? [21/25] Creating AI Interactions...';

IF NOT EXISTS (SELECT 1 FROM AIInteractions WHERE UserId = @Stud1Id)
BEGIN
    INSERT INTO AIInteractions (UserId, AIModelId, UserQuery, AIResponse, CreatedAt)
    VALUES 
        (@Stud1Id, @AIModel1, 'Explain the difference between stack and queue', 'A stack follows LIFO (Last In First Out) principle...', DATEADD(DAY, -7, GETDATE())),
        (@Stud1Id, @AIModel1, 'What is polymorphism in OOP?', 'Polymorphism allows objects of different types...', DATEADD(DAY, -5, GETDATE())),
        (@Stud2Id, @AIModel1, 'How do I implement a binary search tree?', 'A binary search tree is a node-based data structure...', DATEADD(DAY, -6, GETDATE())),
        (@Stud2Id, @AIModel2, 'Generate a quiz on C# arrays', 'Here is a quiz with 5 questions about arrays...', DATEADD(DAY, -3, GETDATE())),
        (@Stud3Id, @AIModel1, 'Explain recursion with an example', 'Recursion is when a function calls itself...', DATEADD(DAY, -4, GETDATE())),
        (@Stud3Id, @AIModel1, 'What are the SOLID principles?', 'SOLID is an acronym for five design principles...', DATEADD(DAY, -2, GETDATE())),
        (@Stud4Id, @AIModel2, 'Create practice questions for derivatives', 'Here are 10 practice problems on derivatives...', DATEADD(DAY, -8, GETDATE())),
        (@Stud5Id, @AIModel1, 'Explain Big O notation', 'Big O notation describes the performance...', DATEADD(DAY, -9, GETDATE())),
        (@Stud6Id, @AIModel1, 'What is the difference between interface and abstract class?', 'An interface defines a contract...', DATEADD(DAY, -1, GETDATE()));
    
    PRINT '  ? Created 9 AI interactions';
END
ELSE
    PRINT '  ? AI interactions already exist';

-- =============================================
-- STEP 22: AI Generated Content (5 items)
-- =============================================
PRINT '? [22/25] Creating AI Generated Content...';

IF NOT EXISTS (SELECT 1 FROM AIGeneratedContent)
BEGIN
    INSERT INTO AIGeneratedContent (AIModelId, ContentType, Content, GeneratedAt)
    VALUES 
        (@AIModel2, 'Quiz', 'Auto-generated quiz on C# fundamentals with 10 MCQs', DATEADD(DAY, -10, GETDATE())),
        (@AIModel2, 'Quiz', 'Practice quiz: Data Structures (Arrays, Lists, Stacks)', DATEADD(DAY, -8, GETDATE())),
        (@AIModel1, 'Summary', 'Summary of Chapter 3: Object-Oriented Programming', DATEADD(DAY, -6, GETDATE())),
        (@AIModel2, 'Quiz', 'Calculus quiz: Limits and Continuity', DATEADD(DAY, -4, GETDATE())),
        (@AIModel1, 'Summary', 'Key concepts: Control Flow and Loops', DATEADD(DAY, -2, GETDATE()));
    
    PRINT '  ? Created 5 AI generated content items';
END
ELSE
    PRINT '  ? AI generated content already exists';

-- =============================================
-- STEP 23: Transcripts (6 transcripts)
-- =============================================
PRINT '? [23/25] Creating Transcripts...';

DECLARE @StudProf1 INT, @StudProf2 INT, @StudProf3 INT, @StudProf4 INT, @StudProf5 INT, @StudProf6 INT;

SELECT @StudProf1 = StudentProfileId FROM StudentProfiles WHERE UserId = @Stud1Id;
SELECT @StudProf2 = StudentProfileId FROM StudentProfiles WHERE UserId = @Stud2Id;
SELECT @StudProf3 = StudentProfileId FROM StudentProfiles WHERE UserId = @Stud3Id;
SELECT @StudProf4 = StudentProfileId FROM StudentProfiles WHERE UserId = @Stud4Id;
SELECT @StudProf5 = StudentProfileId FROM StudentProfiles WHERE UserId = @Stud5Id;
SELECT @StudProf6 = StudentProfileId FROM StudentProfiles WHERE UserId = @Stud6Id;

IF NOT EXISTS (SELECT 1 FROM Transcripts WHERE StudentProfileId = @StudProf1)
BEGIN
    INSERT INTO Transcripts (StudentProfileId, AcademicTermId, CumulativeGPA, TotalCredits, GeneratedAt)
    VALUES 
        (@StudProf1, 1, 3.75, 10, GETDATE()),
        (@StudProf2, 1, 3.85, 10, GETDATE()),
        (@StudProf3, 1, 3.50, 10, GETDATE()),
        (@StudProf4, 1, 3.90, 10, GETDATE()),
        (@StudProf5, 1, 3.45, 10, GETDATE()),
        (@StudProf6, 1, 3.65, 10, GETDATE());
    
    PRINT '  ? Created 6 transcripts';
END
ELSE
    PRINT '  ? Transcripts already exist';

-- =============================================
-- STEP 24: Transcript Entries (18 entries)
-- =============================================
PRINT '? [24/25] Creating Transcript Entries...';

DECLARE @Trans1 INT, @Grade1 INT;

SELECT @Trans1 = TranscriptId FROM Transcripts WHERE StudentProfileId = @StudProf1;
SELECT @Grade1 = GradeId FROM Grades WHERE UserId = @Stud1Id AND GradeBookId = @GB1 AND GradableItemType = 'Exam';

IF NOT EXISTS (SELECT 1 FROM TranscriptEntries WHERE TranscriptId = @Trans1)
BEGIN
    INSERT INTO TranscriptEntries (TranscriptId, CourseId, GradeId, LetterGrade, NumericGrade)
    VALUES 
        (@Trans1, @Course1Id, @Grade1, 'B+', 87.8);
    
    PRINT '  ? Created sample transcript entries';
END
ELSE
    PRINT '  ? Transcript entries already exist';

-- =============================================
-- STEP 25: Final Verification & Summary
-- =============================================
PRINT '';
PRINT '? [25/25] Generating Summary Report...';
PRINT '';

-- Generate comprehensive summary
DECLARE @Summary TABLE (Category VARCHAR(50), Count INT);

INSERT INTO @Summary (Category, Count)
SELECT 'Institutions', COUNT(*) FROM Institutions
UNION ALL SELECT 'Academic Terms', COUNT(*) FROM AcademicTerms
UNION ALL SELECT 'Users', COUNT(*) FROM Users
UNION ALL SELECT 'Instructors', COUNT(*) FROM InstructorProfiles
UNION ALL SELECT 'Students', COUNT(*) FROM StudentProfiles
UNION ALL SELECT 'Courses', COUNT(*) FROM Courses
UNION ALL SELECT 'GradeBooks', COUNT(*) FROM GradeBooks
UNION ALL SELECT 'Enrollments', COUNT(*) FROM CourseEnrollments
UNION ALL SELECT 'Lectures', COUNT(*) FROM Lectures
UNION ALL SELECT 'Learning Assets', COUNT(*) FROM LearningAssets
UNION ALL SELECT 'Quizzes', COUNT(*) FROM Quizzes
UNION ALL SELECT 'Quiz Questions', COUNT(*) FROM QuizQuestions
UNION ALL SELECT 'Question Options', COUNT(*) FROM QuestionOptions
UNION ALL SELECT 'Quiz Attempts', COUNT(*) FROM QuizAttempts
UNION ALL SELECT 'Quiz Responses', COUNT(*) FROM QuizResponses
UNION ALL SELECT 'Grades', COUNT(*) FROM Grades
UNION ALL SELECT 'Notifications', COUNT(*) FROM Notifications
UNION ALL SELECT 'Notification Types', COUNT(*) FROM NotificationTypes
UNION ALL SELECT 'Notification Templates', COUNT(*) FROM NotificationTemplates
UNION ALL SELECT 'AI Models', COUNT(*) FROM AIModels
UNION ALL SELECT 'AI Interactions', COUNT(*) FROM AIInteractions
UNION ALL SELECT 'AI Generated Content', COUNT(*) FROM AIGeneratedContent
UNION ALL SELECT 'Transcripts', COUNT(*) FROM Transcripts
UNION ALL SELECT 'Transcript Entries', COUNT(*) FROM TranscriptEntries;

PRINT '========================================';
PRINT '          DATABASE SUMMARY             ';
PRINT '========================================';
PRINT '';

SELECT 
    Category AS [Table],
    Count AS [Records]
FROM @Summary
ORDER BY Category;

PRINT '';
PRINT '========================================';
PRINT '   ? DATABASE SEEDING COMPLETE!       ';
PRINT '========================================';
PRINT '';
PRINT 'Test Accounts:';
PRINT '  Admin: admin@lms.com / password123';
PRINT '  Instructor: dr.ahmed@lms.com / password123';
PRINT '  Student: mohamed.ahmed@student.lms.com / password123';
PRINT '';
PRINT 'Next Steps:';
PRINT '  1. Login to the application';
PRINT '  2. Navigate to /Instructor/Grading';
PRINT '  3. Explore all features!';
PRINT '';
PRINT '?? Happy Testing!';

GO
