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

# How many employees are included in the dataset?
print("-----------------------------------------------------------\n")
print("-- How many employees are included in the dataset?")
print("\n")
num_employee = dim_employee["key_employee"].count()
print(num_employee)
print("\n")

# How old are the youngest and oldest employees and what is their mean age?
print("-----------------------------------------------------------\n")
print("-- How old are the youngest and oldest employees and what are their mean and median ages?")
print("\n")
age_employee = dim_employee["age"].agg(["min", "max", "mean", "median"])
print(age_employee)
print("\n")

# How many departments does the company have?
print("-----------------------------------------------------------\n")
print("-- How many departments does the company have?")
print("\n")
num_departmnet = dim_job["department"].nunique()
print(num_departmnet)
print("\n")

# How many job roles do exist in the company?
print("-----------------------------------------------------------\n")
print("-- How many job roles do exist in the company?")
print("\n")
num_job = dim_job["job_role"].nunique()
print(num_job)
print("\n")

# How many employees are attrited?
print("-----------------------------------------------------------\n")
print("-- How many employees are attrited?")
print("\n")
num_attrited = fact_employee["attrition"].value_counts()["Yes"]
print(num_attrited)
print("\n")

