/*
=================================================================
Stored Procedure: Loading The Gold Layer
=================================================================
Scrip Purpose:
	This script includes one stored procedure which deletes the
	existing dimesional and fact tables, then recreates them
	using the silver tables. Furthermore,it calculates the duration
	of tables deletion and insertion.

Parameters: 
	None.
		This stored procedure does not accept any parameters or 
		return any values.

Usage Example:
	Exec proc_load_gold
=================================================================
*/

create or alter procedure proc_load_gold as
begin
	declare @start_time datetime, @end_time datetime;
	begin try
		set @start_time = getdate();

		print '==================================================';
		print '>> Loading The Gold layer';
		print '==================================================';

		print '--------------------------------------------------';
		print '>> Deleting Tables';
		print '--------------------------------------------------';

		delete from gold.fact_employee;
		delete from gold.dim_job;
		delete from gold.dim_employee;

		print '--------------------------------------------------';
	    print '>> Loading The Tables';
	    print '--------------------------------------------------';
		insert into gold.dim_employee (
			employee_number,
			age,
			education,
			education_field,
			gender,
			marital_status
		)
		select
			employee_number,
			age,
			education,
			education_field,
			gender,
			marital_status
		from silver.ibm_hr


		insert into gold.dim_job (
			department,
			job_role
		)
		select distinct
			department,
			job_role
		from silver.ibm_hr as ibm


		insert into gold.fact_employee (
			key_employee ,
			key_job ,
			attrition ,
			business_travel ,
			environment_satisfaction ,
			job_involvement ,
			job_satisfaction ,
			overtime ,
			performance_rating ,
			relationship_satisfaction ,
			worklife_balance ,
			daily_rate ,
			distance_from_home ,
			hourly_rate ,
			job_level ,
			monthly_income ,
			monthly_rate ,
			num_companies_worked ,
			percent_salary_hike ,
			standard_hours ,
			stock_option_level ,
			total_working_years ,
			training_times_last_year ,
			years_at_company ,
			years_in_current_role ,
			years_since_last_promotion ,
			years_with_current_manager 
		)
		select
			de.key_employee ,
			dj.key_job ,
			attrition ,
			business_travel ,
			environment_satisfaction ,
			job_involvement ,
			job_satisfaction ,
			overtime ,
			performance_rating ,
			relationship_satisfaction ,
			worklife_balance ,
			daily_rate ,
			distance_from_home ,
			hourly_rate ,
			job_level ,
			monthly_income ,
			monthly_rate ,
			num_companies_worked ,
			percent_salary_hike ,
			standard_hours ,
			stock_option_level ,
			total_working_years ,
			training_times_last_year ,
			years_at_company ,
			years_in_current_role ,
			years_since_last_promotion ,
			years_with_current_manager 
		from silver.ibm_hr as ibm
		left join gold.dim_employee as de
		on de.employee_number = ibm.employee_number
		left join gold.dim_job as dj
		on dj.department = ibm.department and
		   dj.job_role = ibm.job_role

		set @end_time = getdate();
		print '-- Loading and Deletion Duration : ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + 'seconds';
	end try

	begin catch
		print '===========================================================';
		print 'An Error Has Ocurred During Loading The Gold Layer';
		print 'Error Message : ' + error_message();
		print 'Error Number : ' + cast(error_number() as nvarchar);
		print 'Error Line : ' + cast(error_line() as nvarchar);
		print '===========================================================';
	end catch
end