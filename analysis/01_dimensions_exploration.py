# Importing Tables
import pandas as pd

dim_employee = pd.read_csv("dim_employee.csv")
print("-------------------------Sample of The dim_employee Table-------------------------\n")
print(dim_employee.sample(8).to_string())
print("\n")

dim_job = pd.read_csv("dim_job.csv")
print("-------------------------Sample of The dim_job Table-------------------------\n")
print(dim_job.sample(8).to_string())
print("\n")

# What are the employees' education degrees?
print("-----------------------------------------------------------\n")
print("-- What are the employees' education degrees?")
print("\n")
edu_degree = dim_employee["education"].drop_duplicates().sort_values()
print(edu_degree)
print("\n")

# What are the employees' education fields?
print("-----------------------------------------------------------\n")
print("-- What are the employees' education fields?")
print("\n")
edu_fields = dim_employee["education_field"].drop_duplicates().sort_values()
print(edu_fields)
print("\n")

# What departments do exist?
print("-----------------------------------------------------------\n")
print("-- What departments do exist?")
print("\n")
department = dim_job["department"].drop_duplicates()
print(department)
print("\n")

# What job roles do exist?
print("-----------------------------------------------------------\n")
print("-- What job roles do exist?")
print("\n")
job_role = dim_job["job_role"].drop_duplicates()
print(job_role)
print("\n")

# What job roles does each department have?
print("-----------------------------------------------------------\n")
print("-- What job roles does each department have?")
print("\n")
dep_job = dim_job[["department", "job_role"]].drop_duplicates().sort_values(by=["department", "job_role"])
print(dep_job)
