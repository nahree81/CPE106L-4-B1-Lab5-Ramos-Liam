import sqlite3

DATABASE = "labactivity5.db"
SQL_FILE = "schema.sql"


def display_table(cursor, title, query):
    print("\n" + "=" * 60)
    print(title)
    print("=" * 60)

    cursor.execute(query)
    rows = cursor.fetchall()

    for row in rows:
        print(row)


def main():
    # Connect to SQLite database
    connection = sqlite3.connect(DATABASE)
    cursor = connection.cursor()

    # Enable foreign key constraints
    cursor.execute("PRAGMA foreign_keys = ON")

    # Read and execute schema.sql
    with open(SQL_FILE, "r") as file:
        sql_script = file.read()

    connection.executescript(sql_script)

    print("Database created and sample data inserted successfully.")

    # Test Case 1
    display_table(
        cursor,
        "TEST CASE 1: ALL STUDENTS",
        """
        SELECT student_id, first_name, last_name, program
        FROM students;
        """
    )

    # Test Case 2
    display_table(
        cursor,
        "TEST CASE 2: ALL COURSES",
        """
        SELECT course_code, course_name, units
        FROM courses;
        """
    )

    # Test Case 3
    display_table(
        cursor,
        "TEST CASE 3: STUDENT ENROLLMENTS",
        """
        SELECT
            students.first_name,
            students.last_name,
            courses.course_code,
            courses.course_name,
            enrollments.grade
        FROM enrollments
        JOIN students
            ON enrollments.student_id = students.student_id
        JOIN courses
            ON enrollments.course_id = courses.course_id
        ORDER BY students.student_id;
        """
    )

    connection.commit()
    connection.close()

    print("\nAll test cases completed successfully.")


if __name__ == "__main__":
    main()