/*
===============================================================================
Performance Analysis
===============================================================================
Purpose:
        - To analyze the performance metrics and other related metrics by 
          comparing attrited and non-attrited employees.
===============================================================================
*/

select
	job_role,
	job_level,

	avg_attrited_performance_rating,
	avg_performance_rating,
	cast((avg_attrited_performance_rating - avg_performance_rating)*100 / avg_performance_rating as decimal(10,2)) as performance_rating_difference,

	avg_attrited_hourly_rate,
	avg_hourly_rate,
	cast((avg_attrited_hourly_rate - avg_hourly_rate)*100 / avg_hourly_rate as decimal(10,2)) as hourly_rate_difference,

	avg_attrited_daily_rate,
	avg_daily_rate,
	cast((avg_attrited_daily_rate - avg_daily_rate)*100 / avg_daily_rate as decimal(10,2)) as daily_rate_difference,

	avg_attrited_monthly_rate,
	avg_monthly_rate,
	cast((avg_attrited_monthly_rate - avg_monthly_rate)*100 / avg_monthly_rate as decimal(10,2)) as monthly_rate_difference,

	avg_attrited_monthly_income,
	avg_monthly_income,
	cast((avg_attrited_monthly_income - avg_monthly_income)*100 / avg_monthly_income as decimal(10,2)) as monthly_income_difference
from
(
	select
		job_role,
		job_level,

		cast(avg(cast(case
						  when attrition = 'Yes' then performance_rating
					  end as decimal(10,2)))
			 as decimal(10,2)) as avg_attrited_performance_rating,

		cast(avg(cast(case
						  when attrition = 'No' then performance_rating
					  end as decimal(10,2)))
			 as decimal(10,2)) as avg_performance_rating,


		cast(avg(cast(case
					  when attrition = 'Yes' then hourly_rate
				  end as decimal(10,2)))
			 as decimal(10,2)) as avg_attrited_hourly_rate,

		cast(avg(cast(case
					  when attrition = 'No' then hourly_rate
				  end as decimal(10,2)))
			 as decimal(10,2)) as avg_hourly_rate,


		 cast(avg(cast(case
					  when attrition = 'Yes' then daily_rate
				  end as decimal(10,2)))
			  as decimal(10,2)) as avg_attrited_daily_rate,

		 cast(avg(cast(case
					  when attrition = 'No' then daily_rate
				  end as decimal(10,2)))
			  as decimal(10,2)) as avg_daily_rate,


		 cast(avg(cast(case
					  when attrition = 'Yes' then monthly_rate
				  end as decimal(10,2)))
			  as decimal(10,2)) as avg_attrited_monthly_rate,

		 cast(avg(cast(case
					  when attrition = 'No' then monthly_rate
				  end as decimal(10,2)))
			  as decimal(10,2)) as avg_monthly_rate,


		 cast(avg(cast(case
					  when attrition = 'Yes' then monthly_income
				  end as decimal(10,2)))
			  as decimal(10,2)) as avg_attrited_monthly_income,

		 cast(avg(cast(case
					  when attrition = 'No' then monthly_income
				  end as decimal(10,2)))
			  as decimal(10,2)) as avg_monthly_income

	from gold.v_attrition
	group by job_role, job_level
	having job_role = 'Sales Representative' or
		   job_role = 'Laboratory Technician' or
		   job_role = 'Human Resources'
)a
order by job_role desc, job_level