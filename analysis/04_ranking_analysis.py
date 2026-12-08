# Importing Tables
import pandas as pd

dim_employee = pd.read_csv("dim_employee.csv")
pd.set_option("display.max_columns", None)
print("-------------------------The dim_employee Table-------------------------\n")
print(dim_employee)
print("\n")

dim_job = pd.read_csv("dim_job.csv")
print("-------------------------The dim_job Table-------------------------\n")
print(dim_job)
print("\n")

fact_employee = pd.read_csv("fact_employee.csv")
print("-------------------------The fact_employee Table-------------------------\n")
print(fact_employee)
print("\n")

# Merging fact_employee and dim_employee Tables
fact_employee_dim_employee = pd.merge(
    fact_employee,
    dim_employee,
    how="left",
    on="key_employee"
)

# Merging fact_employee and dim_job Tables
fact_employee_dim_job = pd.merge(
    fact_employee,
    dim_job,
    how="left",
    on="key_job"
)

# Attrition ranking by gender.
print("-----------------------------------------------------------\n")
print("-- Attrition ranking by gender.")
print("\n")
emp_gender = fact_employee_dim_employee[["gender", "key_employee", "attrition"]].groupby("gender").agg(
    total_employees=("key_employee", "count"),
    attrited_employees=("attrition", lambda x:(x=="Yes").sum())
)
emp_gender ["attrition_rate"] = ((emp_gender["attrited_employees"] / emp_gender["total_employees"]) * 100).round(2)
emp_gender ["attrition_rank"] = emp_gender["attrition_rate"].rank(method="dense", ascending=False).astype(int)
emp_gender = emp_gender.sort_values(by="attrition_rank")
print(emp_gender)
print("\n")

# Attrition ranking by marital status.
print("-----------------------------------------------------------\n")
print("-- Attrition ranking by marital status.")
print("\n")
emp_marital_stat = fact_employee_dim_employee[["marital_status", "key_employee", "attrition"]].groupby("marital_status").agg(
    total_employees=("key_employee", "count"),
    attrited_employees=("attrition", lambda x:(x=="Yes").sum())
)
emp_marital_stat ["attrition_rate"] = ((emp_marital_stat["attrited_employees"] / emp_marital_stat["total_employees"]) * 100).round(2)
emp_marital_stat ["attrition_rank"] = emp_marital_stat["attrition_rate"].rank(method="dense", ascending=False).astype(int)
emp_marital_stat = emp_marital_stat.sort_values(by="attrition_rank")
print(emp_marital_stat)
print("\n")

# Attrition ranking by education degrees.
print("-----------------------------------------------------------\n")
print("-- Attrition ranking by education degrees.")
print("\n")
emp_edu = fact_employee_dim_employee[["education", "key_employee", "attrition"]].groupby("education").agg(
    total_employees=("key_employee", "count"),
    attrited_employees=("attrition", lambda x:(x=="Yes").sum())
)
emp_edu ["attrition_rate"] = ((emp_edu["attrited_employees"] / emp_edu["total_employees"]) * 100).round(2)
emp_edu ["attrition_rank"] = emp_edu["attrition_rate"].rank(method="dense", ascending=False).astype(int)
emp_edu = emp_edu.sort_values(by="attrition_rank")
print(emp_edu)
print("\n")

# Attrition ranking by education fields.
print("-----------------------------------------------------------\n")
print("-- Attrition ranking by education fields.")
print("\n")
emp_edu_field = fact_employee_dim_employee[["education_field", "key_employee", "attrition"]].groupby("education_field").agg(
    total_employees=("key_employee", "count"),
    attrited_employees=("attrition", lambda x:(x=="Yes").sum())
)
emp_edu_field ["attrition_rate"] = ((emp_edu_field["attrited_employees"] / emp_edu_field["total_employees"]) * 100).round(2)
emp_edu_field ["attrition_rank"] = emp_edu_field["attrition_rate"].rank(method="dense", ascending=False).astype(int)
emp_edu_field = emp_edu_field.sort_values(by="attrition_rank")
print(emp_edu_field)
print("\n")

# Attrition ranking by job roles in each department.
print("-----------------------------------------------------------\n")
print("-- Attrition ranking by job roles in each department.")
print("\n")
job_dep = fact_employee_dim_job[["key_job", "key_employee", "department", "job_role", "attrition"]].groupby(["department", "job_role", ]).agg(
    total_employees=("key_employee", "count"),
    total_attrition=("attrition", lambda x:(x=="Yes").sum())
)
job_dep ["attrition_rate"] = ((job_dep["total_attrition"] / job_dep["total_employees"]) * 100).round(2)
job_dep["attrition_rank"] = job_dep["attrition_rate"].rank(method="dense", ascending=False).astype(int)
job_dep = job_dep.sort_values(by="attrition_rank")
print(job_dep)
