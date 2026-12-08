/*
===============================================================================
Part-To-Whole Analysis
===============================================================================
Purpose:
        - To analyze the attrition rate of each job role.
        - To compare each job role's attrition to the total attrition.

Note:
     Job roles with an attrition rate of more than 20 percents are considered 
     for atrition analyses.
===============================================================================
*/

select
    job_role,
    total_employees,
    attrited,
    attrition_rate,
    sum(attrited) over() as total_attrited,
    cast(attrited * 100.0/ sum(attrited) over() as decimal(10,2)) as total_attrition_rate
from
(
    select
        job_role,
        count(key_employee) as total_employees,
        sum(case when attrition = 'Yes' then 1 else 0 end) as attrited,
        cast(sum(case when attrition = 'Yes' then 1 else 0 end * 100.0) / count(key_employee) as decimal(5,2)) as attrition_rate
    from gold.v_attrition
    group by  job_role
)a
order by  attrition_rate desc;
go


select
    job_role,
    job_level,
    total_employees,
    attrited,
    attrition_rate,
    sum(attrited) over() as total_attrited,
    cast(attrited * 100.0/ sum(attrited) over() as decimal(10,2)) as total_attrition_rate
from
(
    select
        job_role,
        job_level,
        count(key_employee) as total_employees,
        sum(case when attrition = 'Yes' then 1 else 0 end) as attrited,
        cast(sum(case when attrition = 'Yes' then 1 else 0 end * 100.0) / count(key_employee) as decimal(5,2)) as attrition_rate
    from gold.v_attrition
    group by  job_role, job_level
    having job_role = 'Sales Representative' or
           job_role = 'Laboratory Technician' or
           job_role = 'Human Resources'
)b
order by  job_role desc, attrition_rate desc