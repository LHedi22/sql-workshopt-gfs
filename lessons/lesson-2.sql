-- ============================================================
-- Lesson 2: Foreign Keys and Related Tables
-- Goal: Create a grades table linked to students via FK
-- Prerequisite: lesson-1 checkpoint must be active
-- ============================================================

-- Create the grades table with a foreign key to students
CREATE TABLE grades (
  id         SERIAL PRIMARY KEY,
  student_id INT REFERENCES students(id),
  subject    TEXT NOT NULL,
  score      INT
);

-- Insert grades for each student
INSERT INTO grades (student_id, subject, score) VALUES
  (1, 'Math',    88),
  (1, 'English', 92),
  (2, 'Math',    75),
  (3, 'English', 95),
  (3, 'Math',    80);

-- Verify the data
SELECT * FROM grades;
