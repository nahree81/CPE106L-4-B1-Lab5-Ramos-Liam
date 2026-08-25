# Lab Activity 5: Data Modeling and Introduction to SQL

## CPE106L-4 Software Design Laboratory

### Description

This activity demonstrates basic relational database design and SQL operations using SQLite and Python.

The database contains three related tables:

- `students`
- `courses`
- `enrollments`

The `enrollments` table connects students with the courses they are enrolled in.

## Database Relationships

The database follows this relationship:

- One student can have many enrollments.
- One course can have many enrollments.
- The `enrollments` table connects students and courses.

### Tables

#### Students

| Column | Type | Description |
|---|---|---|
| student_id | INTEGER | Primary key |
| first_name | TEXT | Student first name |
| last_name | TEXT | Student last name |
| program | TEXT | Student program |

#### Courses

| Column | Type | Description |
|---|---|---|
| course_id | INTEGER | Primary key |
| course_code | TEXT | Course code |
| course_name | TEXT | Course name |
| units | INTEGER | Number of units |

#### Enrollments

| Column | Type | Description |
|---|---|---|
| enrollment_id | INTEGER | Primary key |
| student_id | INTEGER | Foreign key to students |
| course_id | INTEGER | Foreign key to courses |
| grade | REAL | Student grade |

## Requirements

- Python
- SQLite
- Python `sqlite3` module

The `sqlite3` module is included with Python.

## How to Run

Open a terminal in the project folder and run:

```bash
python main.py