-- =============================================
-- ????? ???????? ?????????
-- Clean Up Test Data
-- =============================================

USE LMS;
GO

PRINT '??  WARNING: This will delete all test data!';
PRINT 'Press CTRL+C to cancel or wait 5 seconds to continue...';
WAITFOR DELAY '00:00:05';

BEGIN TRANSACTION;

BEGIN TRY
    -- ??? ???????
    DELETE FROM Grades 
    WHERE GradeBookId IN (
        SELECT GradeBookId FROM GradeBooks 
        WHERE CourseId IN (
            SELECT CourseId FROM Courses WHERE CourseCode = 'CS101'
        )
    );
    PRINT '? Grades deleted';

    -- ??? Enrollments
    DELETE FROM CourseEnrollments 
    WHERE CourseId IN (SELECT CourseId FROM Courses WHERE CourseCode = 'CS101');
    PRINT '? Enrollments deleted';

    -- ??? GradeBooks
    DELETE FROM GradeBooks 
    WHERE CourseId IN (SELECT CourseId FROM Courses WHERE CourseCode = 'CS101');
    PRINT '? GradeBooks deleted';

    -- ??? Courses
    DELETE FROM Courses WHERE CourseCode = 'CS101';
    PRINT '? Courses deleted';

    -- ??? Student Profiles
    DELETE FROM StudentProfiles 
    WHERE UserId IN (
        SELECT UserId FROM Users 
        WHERE Email IN ('student1.test@lms.com', 'student2.test@lms.com', 'student3.test@lms.com')
    );
    PRINT '? Student Profiles deleted';

    -- ??? Instructor Profiles
    DELETE FROM InstructorProfiles 
    WHERE UserId IN (
        SELECT UserId FROM Users WHERE Email = 'instructor.test@lms.com'
    );
    PRINT '? Instructor Profiles deleted';

    -- ??? Users
    DELETE FROM Users 
    WHERE Email IN (
        'instructor.test@lms.com',
        'student1.test@lms.com', 
        'student2.test@lms.com', 
        'student3.test@lms.com'
    );
    PRINT '? Test Users deleted';

    COMMIT TRANSACTION;
    PRINT '';
    PRINT '? All test data cleaned successfully!';
END TRY
BEGIN CATCH
    ROLLBACK TRANSACTION;
    PRINT '';
    PRINT '? Error occurred:';
    PRINT ERROR_MESSAGE();
END CATCH

GO
