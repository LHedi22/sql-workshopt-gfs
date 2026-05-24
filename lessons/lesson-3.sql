-- ============================================================
-- Lesson 3: ALTER TABLE and JOIN Queries
-- Goal: Extend an existing table and combine two tables
-- Prerequisite: lesson-2 checkpoint must be active
-- ============================================================

-- Add an email column to the existing students table
ALTER TABLE students ADD COLUMN email TEXT;

-- Populate the new column for each student
UPDATE students SET email = 'alice@workshop.dev' WHERE id = 1;
UPDATE students SET email = 'bob@workshop.dev'   WHERE id = 2;
UPDATE students SET email = 'carol@workshop.dev' WHERE id = 3;

-- Write a JOIN that combines both tables
SELECT
  students.name,
  students.email,
  grades.subject,
  grades.score
FROM students
JOIN grades ON students.id = grades.student_id
ORDER BY students.name;
