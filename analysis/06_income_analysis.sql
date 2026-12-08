/*
===============================================================================
Income Analysis
===============================================================================
Purpose:
        - To analyze the compensation metrics and other related metrics by 
          comparing attrited and non-attrited employees.
===============================================================================
*/

select
    job_role,
    job_level,
    avg_attrited_income,
    avg_income,
    cast((avg_attrited_income - avg_income) * 100.0  / avg_income as decimal(5,2)) as income_difference,
    avg_attrited_percent_salary_hike,
    avg_percent_salary_hike,
    cast((avg_attrited_percent_salary_hike - avg_percent_salary_hike) * 100.0  / avg_percent_salary_hike as decimal(5,2)) as percent_salary_hike_difference,
    avg_attrited_total_working_years,
    avg_total_working_years,
    cast((avg_attrited_total_working_years - avg_total_working_years) * 100.0  / avg_total_working_years as decimal(5,2)) as total_working_years_difference
from(
select
    job_role,
    job_level,
    avg(case
            when attrition = 'Yes' then monthly_income
        end) as avg_attrited_income,

    avg(case
            when attrition = 'No' then monthly_income
        end) as avg_income,

    avg(case
            when attrition = 'Yes' then percent_salary_hike
        end) as avg_attrited_percent_salary_hike,

    avg(case
        when attrition = 'No' then percent_salary_hike
    end) as avg_percent_salary_hike,

    avg(case
        when attrition = 'Yes' then total_working_years
    end) as avg_attrited_total_working_years,

    avg(case
            when attrition = 'No' then total_working_years
        end) as avg_total_working_years

from gold.v_attrition
group by job_role, job_level
having job_role = 'Sales Representative' or
       job_role = 'Laboratory Technician' or
       job_role = 'Human Resources'
)a
order by job_role desc, avg_income, job_level;
go

