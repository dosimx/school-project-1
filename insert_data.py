import pandas as pd
from sqlalchemy import create_engine

engine = create_engine(
    "postgresql+psycopg2://postgres:f0zlpkJ64MOGfMj@localhost/student_analytics"
)

students = pd.read_csv("students.csv")
subjects = pd.read_csv("subjects.csv")
attendance = pd.read_csv("attendance.csv")
grades = pd.read_csv("grades.csv")

students.to_sql("students", engine, if_exists="append", index=False)
subjects.to_sql("subjects", engine, if_exists="append", index=False)
attendance.to_sql("attendance", engine, if_exists="append", index=False)
grades.to_sql("grades", engine, if_exists="append", index=False)

print("Data inserted successfully!")