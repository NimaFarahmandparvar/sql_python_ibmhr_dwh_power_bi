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

# What is the total number of employees and attrition by their gender?
print("-----------------------------------------------------------\n")
print("-- What is the total number of employees and attrition by their gender?")
print("\n")
emp_gender = fact_employee_dim_employee[["gender", "key_employee", "attrition"]].groupby("gender").agg(
    total_employees=("key_employee", "count"),
    attrited_employees=("attrition", lambda x:(x=="Yes").sum())
)
print(emp_gender)
print("\n")

# What is the total number of employees and attrition by their marital status?
print("-----------------------------------------------------------\n")
print("-- What is the total number of employees and attrition by their marital status?")
print("\n")
emp_marital_stat = fact_employee_dim_employee[["marital_status", "key_employee", "attrition"]].groupby("marital_status").agg(
    total_employees=("key_employee", "count"),
    attrited_employees=("attrition", lambda x:(x=="Yes").sum())
)
print(emp_marital_stat)
print("\n")

# What is the total number of employees and attrition by their education degrees?
print("-----------------------------------------------------------\n")
print("-- What is the total number of employees and attrition by their education degrees?")
print("\n")
emp_edu = fact_employee_dim_employee[["education", "key_employee", "attrition"]].groupby("education").agg(
    total_employees=("key_employee", "count"),
    attrited_employees=("attrition", lambda x:(x=="Yes").sum())
)
print(emp_edu)
print("\n")

# What is the total number of employees and attrition by their education fields?
print("-----------------------------------------------------------\n")
print("-- What is the total number of employees and attrition by their education fields?")
print("\n")
emp_edu_field = fact_employee_dim_employee[["education_field", "key_employee", "attrition"]].groupby("education_field").agg(
    total_employees=("key_employee", "count"),
    attrited_employees=("attrition", lambda x:(x=="Yes").sum())
)
print(emp_edu_field)
print("\n")

# What is the total number of job roles in each department and their attrition?
print("-----------------------------------------------------------\n")
print("-- What is the total number of job roles in each department and their attrition?")
print("\n")
job_dep = fact_employee_dim_job[["key_job", "key_employee", "department", "job_role", "attrition"]].groupby(["department", "job_role", ]).agg(
    total_employees=("key_employee", "count"),
    total_attrition=("attrition", lambda x:(x=="Yes").sum())
)
print(job_dep)
