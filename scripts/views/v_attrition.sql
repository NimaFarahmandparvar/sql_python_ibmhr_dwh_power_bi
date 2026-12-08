/*
==============================================================================
Creating The Attrition View
==============================================================================
Purpose:
	This script creates a view of denormalized 'gold' tables in order to 
    further analyses.
==============================================================================
*/

if object_id ('gold.v_attrition', 'V') is not null
drop view gold.v_attrition;
go

create view gold.v_attrition as (
    select
	 [key_fact]
    ,fe.[key_employee]
    ,fe.[key_job]
    ,[department]
    ,[job_role]
    ,[education]
    ,[education_field]
    ,[gender]
    ,[marital_status]
    ,[age]
    ,[attrition]
    ,[business_travel]
    ,[overtime]
    ,[environment_satisfaction]
    ,[job_involvement]
    ,[job_satisfaction]
    ,[performance_rating]
    ,[relationship_satisfaction]
    ,[worklife_balance]
    ,[daily_rate]
    ,[distance_from_home]
    ,[hourly_rate]
    ,[job_level]
    ,[monthly_income]
    ,[monthly_rate]
    ,[num_companies_worked]
    ,[percent_salary_hike]
    ,[standard_hours]
    ,[stock_option_level]
    ,[total_working_years]
    ,[training_times_last_year]
    ,[years_at_company]
    ,[years_in_current_role]
    ,[years_since_last_promotion]
    ,[years_with_current_manager]
    
    from gold.fact_employee as fe
    left join gold.dim_employee as de
    on de.key_employee = fe.key_employee
    left join gold.dim_job as dj
    on dj.key_job = fe.key_job
)