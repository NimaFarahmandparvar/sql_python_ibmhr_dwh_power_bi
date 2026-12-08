/*
====================================================================
DDL Script: Creating The Bronze Layer Table
====================================================================
Purpose:
	This script creates tables in the 'bronze' schema after it 
	ensures there is not the same table and if there is a table, 
	it will drop it.
====================================================================
*/

use IbmHrDW;
go

if object_id ('bronze.ibm_hr', 'U') is not null
drop table bronze.ibm_hr;
go

create table bronze.ibm_hr (
	age int,
	attrition nvarchar(50),
	business_travel nvarchar(50),
	daily_rate int,
	department nvarchar(50),
	distance_from_home int,
	education int,
	education_field nvarchar(50),
	employee_count int,
	employee_number int,
	environment_satisfaction int,
	gender nvarchar(50),
	hourly_rate int,
	job_involvement int,
	job_level int,
	job_role nvarchar(50),
	job_satisfaction int,
	marital_status nvarchar(50),
	monthly_income int,
	monthly_rate int,
	num_companies_worked int,
	over18 nvarchar(50),
	overtime nvarchar(50),
	percent_salary_hike int,
	performance_rating int,
	relationship_satisfaction int,
	standard_hours int,
	stock_option_level int,
	total_working_years int,
	training_times_last_year int,
	worklife_balance int,
	years_at_company int,
	years_in_current_role int,
	years_since_last_promotion int,
	years_with_current_manager int
)