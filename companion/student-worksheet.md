# SQL Workshop — Student Worksheet

Work through these exercises on **your own branch** so you can experiment freely
without affecting the shared workshop state.

```bash
# Get your own branch before starting
gfs checkout lesson-1          # or lesson-2 / lesson-3 depending on current lesson
gfs checkout -b student-yourname
```

---

## Lesson 1 Exercises — CREATE TABLE, INSERT, SELECT

**Setup:** Your branch should be at the `lesson-1` checkpoint.
Run `gfs query "SELECT * FROM students;"` to confirm Alice, Bob, and Carol are there.

1. Select only the `name` column from the `students` table.

2. Insert a new student with your own name and age.

3. Select all students who are older than 22.

4. Select all students and sort them by `age` in descending order.
   *(Hint: `ORDER BY age DESC`)*

5. **Challenge:** Count how many students are in the table using `COUNT(*)`.

---

## Lesson 2 Exercises — Foreign Keys and Related Tables

**Setup:** Your branch should be at the `lesson-2` checkpoint.
Run `gfs query "SELECT * FROM grades;"` to confirm the grades rows are there.

1. Insert a new grade for `student_id = 2` in the subject `'Science'` with a score of `83`.

2. Select all grades where `score` is above `85`.

3. Select all grades for student_id `1` only.

4. **Challenge:** Find the average score across all grades using `AVG(score)`.

5. **Break something on purpose:** Try inserting a grade with a `student_id` that does not
   exist (e.g. `student_id = 99`). What error do you get? Why does PostgreSQL reject it?

---

## Lesson 3 Exercises — ALTER TABLE and JOIN Queries

**Setup:** Your branch should be at the `lesson-3` checkpoint.
Run the JOIN query from `lesson-3.sql` to confirm it works.

1. Write a JOIN that shows only rows where `grades.score` is above `80`.
   *(Hint: add a `WHERE` clause after the `JOIN ... ON ...` line)*

2. Add a column called `city` to the `students` table and set it to a city of
   your choice for each student.

3. Extend the JOIN query to also display the `city` column.

4. **Challenge:** Write a query that shows each student's name alongside their
   *average* score across all subjects.
   *(Hint: `GROUP BY students.name` and `AVG(grades.score)`)*

---

## Instructor Reset Reference

If your branch is in a broken state at any point, run:

```bash
# Undo the last change
gfs checkout HEAD~1

# Or jump back to a specific lesson checkpoint
gfs log                        # find the hash you want
gfs checkout <commit-hash>
```

Your experiments on your own branch never affect the shared `main` branch.
To verify main is still clean:

```bash
gfs checkout main
gfs query "SELECT * FROM students;"   -- should show only Alice, Bob, Carol
```
