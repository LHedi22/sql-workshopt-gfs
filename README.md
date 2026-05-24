# SQL Workshop with GFS

A 3-lesson live SQL workshop that uses [GFS](https://github.com/Guepard-Corp/gfs) — Git for
database Systems — as its checkpoint engine. Each lesson is a committed database state.
Instructors can reset to any lesson in one command. Students get their own branch to
experiment without breaking shared state.

---

## What This Demonstrates

| GFS Feature | How It's Used |
|---|---|
| `gfs commit` | Saves each lesson as a named checkpoint |
| `gfs checkout <hash>` | Instructor resets the database between sessions |
| `gfs checkout -b` | Each student works on an isolated branch |
| `gfs checkout HEAD~1` | Instant recovery when something breaks |

---

## Repository Structure

```
sql-workshop/
├── lessons/
│   ├── lesson-1.sql        # CREATE TABLE, INSERT, SELECT
│   ├── lesson-2.sql        # Foreign keys, related tables
│   └── lesson-3.sql        # ALTER TABLE, JOIN queries
├── companion/
│   └── student-worksheet.md  # Exercises for each lesson
└── README.md
```

---

## Requirements

- **Docker Desktop** installed and running — verify with `docker ps`
- **GFS** installed:

```bash
curl -fsSL https://gfs.guepard.run/install | bash
```

After install, restart your terminal and verify:

```bash
gfs --version
```

---

## Run the Workshop Locally

### Step 1 — Create and initialize the project

```bash
mkdir sql-workshop
cd sql-workshop
gfs init --database-provider postgres --database-version 17
```

This starts a PostgreSQL 17 container via Docker and creates a `.gfs/` directory.

Check it is running:

```bash
gfs status
```

### Step 2 — Create the initial empty commit

```bash
gfs commit -m "initial-empty-state"
```

### Step 3 — Build each lesson checkpoint

```bash
# Lesson 1: students table
gfs query < lessons/lesson-1.sql
gfs commit -m "lesson-1"

# Lesson 2: grades table with foreign key
gfs query < lessons/lesson-2.sql
gfs commit -m "lesson-2"

# Lesson 3: ALTER TABLE + JOIN
gfs query < lessons/lesson-3.sql
gfs commit -m "lesson-3"
```

### Step 4 — Verify the full history

```bash
gfs log
```

You should see four commits:

```
lesson-3
lesson-2
lesson-1
initial-empty-state
```

---

## Replay Any Checkpoint

```bash
gfs log                        # find the hash of the lesson you want
gfs checkout <commit-hash>     # restore the database to that exact state
```

Or use relative references:

```bash
gfs checkout HEAD~1            # go back one commit
gfs checkout HEAD~3            # go back three commits
```

---

## Create a Student Branch

Students should always work on their own branch so they cannot break the shared state.

```bash
# Instructor sets the starting point (e.g. lesson-2)
gfs checkout lesson-2

# Student creates their own branch
gfs checkout -b student-yourname
```

The student can now run any query, drop tables, or experiment freely. `main` stays clean.

To verify `main` is untouched at any time:

```bash
gfs checkout main
gfs query "SELECT * FROM students;"    -- always shows Alice, Bob, Carol only
```

---

## The Rescue Moment (Instructor Demo)

This is the most important moment to show in a live session.

```bash
# Simulate a student accidentally destroying data on main
gfs query "DROP TABLE grades;"

# Confirm the damage
gfs query "SELECT * FROM grades;"      -- error: table does not exist

# Fix it in one command
gfs checkout HEAD~1

# Confirm recovery
gfs query "SELECT * FROM grades;"      -- all five rows are back
```

With a shared database or a Docker dump, this recovery takes 5–10 minutes.
With GFS, it takes one command and a few seconds.

---

## Student Exercises

See [`companion/student-worksheet.md`](companion/student-worksheet.md) for per-lesson
exercises students work through on their own branch.

---

## Links

- **Blog post:** https://dev.to/hedi22/how-i-built-a-live-sql-workshop-where-students-cant-break-anything-2i84
- **GFS project:** https://github.com/Guepard-Corp/gfs
- **GFS docs:** https://gfs.guepard.run/
