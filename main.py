import pandas as pd
import matplotlib.pyplot as plt
from sqlalchemy import create_engine

# -----------------------------
# CONNECT TO DATABASE
# -----------------------------

engine = create_engine(
    "postgresql+psycopg2://postgres:f0zlpkJ64MOGfMj@localhost/student_analytics"
)

# -----------------------------
# LOAD DATA
# -----------------------------

query = """
SELECT
    a.lesson_date,
    a.status,
    s.full_name,
    s.group_name,
    g.final_grade
FROM attendance a
JOIN students s
ON a.student_id = s.student_id
LEFT JOIN grades g
ON a.student_id = g.student_id
"""

df = pd.read_sql(query, engine)

# -----------------------------
# CLEANING
# -----------------------------

df["lesson_date"] = pd.to_datetime(df["lesson_date"])

df["final_grade"] = df["final_grade"].fillna(
    df["final_grade"].mean()
)

# -----------------------------
# DAILY ABSENCES
# -----------------------------

absent_df = df[df["status"] == "Absent"]

daily_absences = absent_df.resample(
    "D",
    on="lesson_date"
).size()

print(daily_absences)

# -----------------------------
# ROLLING MEAN
# -----------------------------

rolling_mean = daily_absences.rolling(
    window=7
).mean()

# -----------------------------
# PERCENT CHANGE
# -----------------------------

pct_change = daily_absences.pct_change()

# -----------------------------
# PIVOT TABLE
# -----------------------------

pivot = pd.pivot_table(
    df,
    values="final_grade",
    index="group_name",
    aggfunc="mean"
)

print(pivot)

# -----------------------------
# CORRELATION
# -----------------------------

attendance_counts = (
    df[df["status"] == "Absent"]
    .groupby("full_name")
    .size()
)

grades_avg = (
    df.groupby("full_name")["final_grade"]
    .mean()
)

correlation_df = pd.concat(
    [attendance_counts, grades_avg],
    axis=1
)

correlation_df.columns = [
    "attendance_count",
    "avg_grade"
]

print(correlation_df.corr())

# =====================================================
# VISUALIZATION
# =====================================================

# 1 LINE CHART

plt.figure(figsize=(10, 5))

daily_absences.plot()

plt.title("Daily Absences")

plt.xlabel("Date")
plt.ylabel("Absences")

plt.savefig("charts/line_chart.png")

# 2 BAR CHART

top_students = (
    df.groupby("full_name")["final_grade"]
    .mean()
    .sort_values(ascending=False)
    .head(5)
)

plt.figure(figsize=(10, 5))

top_students.plot(kind="bar")

plt.title("Top 5 Students")

plt.ylabel("Average Grade")

plt.savefig("charts/bar_chart.png")

# 3 PIE CHART

status_counts = df["status"].value_counts()

plt.figure(figsize=(7, 7))

status_counts.plot(kind="pie", autopct="%1.1f%%")

plt.title("Attendance Status Distribution")

plt.ylabel("")

plt.savefig("charts/pie_chart.png")

# 4 SCATTER PLOT

plt.figure(figsize=(8, 5))

plt.scatter(
    correlation_df["attendance_count"],
    correlation_df["avg_grade"]
)

plt.xlabel("Absence Count")
plt.ylabel("Average Grade")

plt.title("Absence vs Grade")

plt.savefig("charts/scatter_plot.png")

# 5 HISTOGRAM

plt.figure(figsize=(8, 5))

plt.hist(df["final_grade"], bins=10)

plt.title("Grade Distribution")

plt.xlabel("Grade")
plt.ylabel("Frequency")

plt.savefig("charts/histogram.png")

plt.show()