from faker import Faker
import random
import pandas as pd

fake = Faker()

# -------------------------
# STUDENTS
# -------------------------

students = []

for i in range(200):
    students.append({
        "full_name": fake.name(),
        "group_name": f"CS-{random.randint(101, 105)}",
        "enrollment_year": random.randint(2021, 2024)
    })

students_df = pd.DataFrame(students)

# -------------------------
# SUBJECTS
# -------------------------

subjects = [
    {"subject_name": "Mathematics"},
    {"subject_name": "Physics"},
    {"subject_name": "Programming"},
    {"subject_name": "Databases"},
    {"subject_name": "English"}
]

subjects_df = pd.DataFrame(subjects)

# -------------------------
# ATTENDANCE
# -------------------------

attendance = []

for _ in range(1000):

    status = random.choices(
        ["Present", "Absent", "Late"],
        weights=[70, 20, 10]
    )[0]

    attendance.append({
        "student_id": random.randint(1, 200),
        "subject_id": random.randint(1, 5),
        "lesson_date": fake.date_between(
            start_date="-1y",
            end_date="today"
        ),
        "status": status
    })

attendance_df = pd.DataFrame(attendance)

# -------------------------
# GRADES
# -------------------------

absence_counts = (
    attendance_df[attendance_df["status"] == "Absent"]
    .groupby("student_id")
    .size()
    .to_dict()
)

grades = []

for _ in range(1000):

    student_id = random.randint(1, 200)

    absences = absence_counts.get(student_id, 0)

    base_grade = random.randint(75, 100)

    penalty = absences * random.uniform(0.5, 1.5)

    final_grade = max(50, int(base_grade - penalty))

    grades.append({
        "student_id": student_id,
        "subject_id": random.randint(1, 5),
        "exam_date": fake.date_between(
            start_date="-1y",
            end_date="today"
        ),
        "final_grade": final_grade
    })

grades_df = pd.DataFrame(grades)

# -------------------------
# SAVE CSV
# -------------------------

students_df.to_csv("students.csv", index=False)
subjects_df.to_csv("subjects.csv", index=False)
attendance_df.to_csv("attendance.csv", index=False)
grades_df.to_csv("grades.csv", index=False)

print("CSV files created successfully!")