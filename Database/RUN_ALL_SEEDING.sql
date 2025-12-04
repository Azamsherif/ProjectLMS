-- =============================================
-- ?? MASTER SCRIPT - Complete LMS Database Seeding
-- ??? ??? ????? ??? ????? ???? ???? ???????
-- =============================================
-- Version: 1.0
-- Date: 2024
-- Description: Complete seeding for all LMS tables
-- =============================================

USE LMS;
GO

PRINT '??????????????????????????????????????????';
PRINT '?  LMS COMPLETE DATABASE SEEDING         ?';
PRINT '?  Loading all data... Please wait...    ?';
PRINT '??????????????????????????????????????????';
PRINT '';

-- =============================================
-- Execute Part 1: Basic Setup
-- =============================================
PRINT '?? Executing Part 1: Basic Setup...';
PRINT '   (Institutions, Terms, Users, Profiles, Courses)';
PRINT '';

:r COMPLETE_LMS_SEEDING_PART1.sql

PRINT '';
PRINT '? Part 1 Complete!';
PRINT '';
PRINT '? Waiting 2 seconds for database triggers...';
WAITFOR DELAY '00:00:02';
PRINT '';

-- =============================================
-- Execute Part 2: Content & Enrollments
-- =============================================
PRINT '?? Executing Part 2: Content & Enrollments...';
PRINT '   (Enrollments, Lectures, Assets, Quizzes)';
PRINT '';

:r COMPLETE_LMS_SEEDING_PART2.sql

PRINT '';
PRINT '? Part 2 Complete!';
PRINT '';

-- =============================================
-- Execute Part 3: Assessments & Data
-- =============================================
PRINT '?? Executing Part 3: Assessments & Data...';
PRINT '   (Questions, Attempts, Grades, Notifications, AI)';
PRINT '';

:r COMPLETE_LMS_SEEDING_PART3.sql

PRINT '';
PRINT '? Part 3 Complete!';
PRINT '';

-- =============================================
-- FINAL STATUS
-- =============================================
PRINT '??????????????????????????????????????????';
PRINT '?     ?? SEEDING COMPLETE! ??            ?';
PRINT '??????????????????????????????????????????';
PRINT '';
PRINT '?? Quick Stats:';

SELECT 
    'Users' AS Category, COUNT(*) AS Total FROM Users
UNION ALL
SELECT 'Courses', COUNT(*) FROM Courses
UNION ALL
SELECT 'Enrollments', COUNT(*) FROM CourseEnrollments
UNION ALL
SELECT 'Grades', COUNT(*) FROM Grades
UNION ALL
SELECT 'Quizzes', COUNT(*) FROM Quizzes
UNION ALL
SELECT 'Notifications', COUNT(*) FROM Notifications;

PRINT '';
PRINT '?? Test Credentials:';
PRINT '   ?? Admin: admin@lms.com';
PRINT '   ?? Instructor: dr.ahmed@lms.com';
PRINT '   ?? Student: mohamed.ahmed@student.lms.com';
PRINT '   Password for all: password123';
PRINT '';
PRINT '?? Test URLs:';
PRINT '   ?? Instructor Dashboard: /Instructor/Dashboard';
PRINT '   ?? Student Dashboard: /Student/Dashboard';
PRINT '   ?? Grading Page: /Instructor/Grading';
PRINT '   ?? Student Grades: /Student/Grades';
PRINT '';
PRINT '? Database is ready for testing!';
PRINT '';

GO
