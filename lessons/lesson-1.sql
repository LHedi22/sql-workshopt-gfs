-- ============================================================
-- Lesson 1: CREATE TABLE, INSERT, SELECT
-- Goal: Create the students table and populate it with data
-- ============================================================

-- Create the students table
CREATE TABLE students (
  id   SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  age  INT
);

-- Insert three students
INSERT INTO students (name, age) VALUES
  ('Alice', 22),
  ('Bob',   25),
  ('Carol', 21);

-- Verify the data
SELECT * FROM students;
