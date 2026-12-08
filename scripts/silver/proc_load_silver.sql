/*
=================================================================
Stored Procedure: Loading The Silver Layer
=================================================================
Scrip Purpose:
	This script includes one stored procedure which performs
	ELT (Exract, Load, Transformation) process to populate
	'silver' schema tables from the 'bronze' schema. 
	Furthermore, it calculates the duration of tables 
	truncation and insertion.

Parameters and Variables:
	- No pararmeters.
	- Two variables are used to calculate the loading duration of 
	  the table (@start_time, @end_time).

Usage Example:
	Exec proc_load_silver
=================================================================
*/

create or alter procedure proc_load_silver as 
begin
    declare @start_time datetime, @end_time datetime
    begin try
        print '==================================================';
	    print '>> Loading The Silver layer';
	    print '==================================================';
        print '--------------------------------------------------';
	    print '>> Loading The silver.ibm_hr Table';
	    print '--------------------------------------------------';
        truncate table silver.ibm_hr;
        set @start_time = getdate();
        insert into silver.ibm_hr (
	           [age]
              ,[attrition]
              ,[business_travel]
              ,[daily_rate]
              ,[department]
              ,[distance_from_home]
              ,[education]
              ,[education_field]
              ,[employee_count]
              ,[employee_number]
              ,[environment_satisfaction]
              ,[gender]
              ,[hourly_rate]
              ,[job_involvement]
              ,[job_level]
              ,[job_role]
              ,[job_satisfaction]
              ,[marital_status]
              ,[monthly_income]
              ,[monthly_rate]
              ,[num_companies_worked]
              ,[over18]
              ,[overtime]
              ,[percent_salary_hike]
              ,[performance_rating]
              ,[relationship_satisfaction]
              ,[standard_hours]
              ,[stock_option_level]
              ,[total_working_years]
              ,[training_times_last_year]
              ,[worklife_balance]
              ,[years_at_company]
              ,[years_in_current_role]
              ,[years_since_last_promotion]
              ,[years_with_current_manager]
        )
        select 
            age,
            attrition,
            business_travel,
            daily_rate,
            department,
            distance_from_home,
            case 
                when education = 1 then 'Below College'
                when education = 2 then 'College'
                when education = 3 then 'Bachelor'
                when education = 4 then 'Master'
                when education = 5 then 'Doctor'
                else cast(education as nvarchar(50))
            end as education,
            education_field,
            employee_count,
            employee_number,
            environment_satisfaction,
            gender,
            hourly_rate,
            job_involvement,
            job_level,
            job_role,
            job_satisfaction,
            marital_status,
            monthly_income,
            monthly_rate,
            num_companies_worked,
            case
                when over18 = 'Y' then 'Yes'
                when over18 = 'N' then 'No'
                else over18 
            end as over18,
            overtime,
            percent_salary_hike,
            performance_rating,
            relationship_satisfaction,
            standard_hours,
            stock_option_level,
            total_working_years,
            training_times_last_year,
            worklife_balance,
            years_at_company,
            years_in_current_role,
            years_since_last_promotion,
            years_with_current_manager
        from bronze.ibm_hr
        set @end_time = getdate();
        print '-- Loading Duration : ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + 'seconds';
    end try
    begin catch
        print '===========================================================';
		print 'An Error Has Ocurred During Loading The Silver Layer';
		print 'Error Message : ' + error_message();
		print 'Error Number : ' + cast(error_number() as nvarchar);
		print 'Error Line : ' + cast(error_line() as nvarchar);
		print '===========================================================';
    end catch
end