/*
==========================================================
-- Creating Gold Tables
==========================================================
-- Script Purpose:
	This script checks whether these tables exist, and if
	they exist, it will drop them. Then, recreates the 
	tables.

--Note:
	Drop order:
		gold.fact_employee (child table)
		gold.dim_employee (parent table)
		gold.dim_job (parent table)

	Create order:
		gold.dim_job (parent table)
		gold.dim_product (parent table)
		gold.fact_sales (child table)
-----------------------------------------------------------
*/

if object_id ('gold.fact_employee', 'U') is not null
drop table gold.fact_employee;
go

if object_id ('gold.dim_employee', 'U') is not null
drop table gold.dim_employee;
go

if object_id ('gold.dim_job', 'U') is not null
drop table gold.dim_job;
go

create table gold.dim_employee (
	key_employee int identity(1, 1) not null,
	employee_number int,
	age int,
	education nvarchar(50),
	education_field nvarchar(50),
	gender nvarchar(50),
	marital_status nvarchar(50)

	constraint PK_dim_employee
	primary key (key_employee)
);
go

create table gold.dim_job (
	key_job int identity(1, 1) not null,
	department nvarchar(50),
	job_role nvarchar(50)

	constraint PK_dim_job
	primary key (key_job)
);
go

create table gold.fact_employee (
	key_fact int identity(1, 1) not null,
	key_employee int,
	key_job int,
	attrition nvarchar(50),
	business_travel nvarchar(50),
	environment_satisfaction int,
	job_involvement int,
	job_satisfaction int,
	overtime nvarchar(50),
	performance_rating int,
	relationship_satisfaction int,
	worklife_balance int,
	daily_rate int,
	distance_from_home int,
	hourly_rate int,
	job_level int,
	monthly_income int,
	monthly_rate int,
	num_companies_worked int,
	percent_salary_hike int,
	standard_hours int,
	stock_option_level int,
	total_working_years int,
	training_times_last_year int,
	years_at_company int,
	years_in_current_role int,
	years_since_last_promotion int,
	years_with_current_manager int

	constraint PK_fact_job
	primary key (key_fact)

	constraint FK_fact_employee_dim_employee
	foreign key (key_employee)
	references gold.dim_employee(key_employee),

	constraint FK_fact_employee_dim_job
	foreign key (key_job)
	references gold.dim_job(key_job)
)