/*
===============================================================================
Promotion Analysis
===============================================================================
Purpose:
        - To analyze the related metrics to promotion by comparing attrited and
		  non-attrited employees.
===============================================================================
*/

select
	job_role,
	job_level,

	avg_attrited_years_at_company,
	avg_years_at_company,
	cast((avg_attrited_years_at_company - avg_years_at_company)*100 / avg_years_at_company as decimal(10,2)) as years_at_company_difference,

	avg_attrited_years_in_current_role,
	avg_years_in_current_role,
	cast((avg_attrited_years_in_current_role - avg_years_in_current_role)*100 / avg_years_in_current_role as decimal(10,2)) as years_in_current_role_difference,

	avg_attrited_years_since_last_promotion,
	avg_years_since_last_promotion,
	cast((avg_attrited_years_since_last_promotion - avg_years_since_last_promotion)*100 / avg_years_since_last_promotion as decimal(10,2)) as years_since_last_promotion_difference,

	avg_attrited_training_times_last_year,
	avg_training_times_last_year,
	cast((avg_attrited_training_times_last_year - avg_training_times_last_year)*100 / avg_training_times_last_year as decimal(10,2)) as training_times_last_year_difference
from
(
select
	job_role,
	job_level,

	cast(avg(cast(case
					  when attrition = 'Yes' then years_at_company
				  end as decimal(10,2)))
		 as decimal(10,2)) as avg_attrited_years_at_company,

	cast(avg(cast(case
					  when attrition = 'No' then years_at_company
				  end as decimal(10,2)))
		 as decimal(10,2)) as avg_years_at_company,


	cast(avg(cast(case
				 	  when attrition = 'Yes' then years_in_current_role
				  end as decimal(10,2)))
		 as decimal(10,2)) as avg_attrited_years_in_current_role,

	cast(avg(cast(case
					  when attrition = 'No' then years_in_current_role
				  end as decimal(10,2)))
		 as decimal(10,2)) as avg_years_in_current_role,


	cast(avg(cast(case
					  when attrition = 'Yes' then years_since_last_promotion
		 		  end as decimal(10,2))) 
		 as decimal(10,2)) as avg_attrited_years_since_last_promotion,

	cast(avg(cast(case
					  when attrition = 'No' then years_since_last_promotion
				  end as decimal(10,2)))
		 as decimal(10,2)) as avg_years_since_last_promotion,


	cast(avg(cast(case
					  when attrition = 'Yes' then training_times_last_year
		 		  end as decimal(10,2)))
		 as decimal(10,2)) as avg_attrited_training_times_last_year,

	cast(avg(cast(case
					  when attrition = 'No' then training_times_last_year
	 			  end as decimal(10,2)))
		 as decimal(10,2)) as avg_training_times_last_year

from gold.v_attrition
group by job_role, job_level
having job_role = 'Sales Representative' or
       job_role = 'Laboratory Technician' or
       job_role = 'Human Resources'
)a
order by job_role desc, job_level