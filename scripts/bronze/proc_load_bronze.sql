/*
====================================================================
Stored Procedure: Loading The Bronze Layer
====================================================================
Purpose:
	This script creates a stored procedure to insert data from CSV
	files into the 'bronze' tables. Additionally, it calculates
	the loading duration.

Parameters and Variables:
	- No pararmeters.
	- Two variables are used to calculate the loading duration of 
	  the table (@start_time, @end_time).

Usage:
	exec proc_load_bronze
====================================================================
*/

create or alter procedure proc_load_bronze as 
begin
	declare @start_time datetime, @end_time datetime
	begin try
		print '===========================================================';
		print '>> Loading The Bronze Layer';
		print '===========================================================';
		print '-----------------------------------------------------------';
		print '>> Loading the bronze.ibm_hr table';
		print '-----------------------------------------------------------';

		set @start_time = getdate();
		print '>> Truncating the bronze.ibm_hr table';
		truncate table bronze.ibm_hr;
		
		print '>> Inserting Data into bronze.ibm_hr table';
		bulk insert bronze.ibm_hr
			from 'D:\Projects\ibm_hr_employee_attrition\dataset\ibm_hr_employee_attrition\ibm_hr_employee_attrition.csv'
			with (
				  format = 'CSV',
				  firstrow = 2,
				  fieldterminator = ',',
				  rowterminator = '0x0a',
				  tablock
			);
		set @end_time = getdate();
		print '>> Loading Duration : ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + 'seconds';
	end try
	begin catch
		print '===========================================================';
		print 'An Error Has Ocurred During Loading The Bronze Layer';
		print 'Error Message : ' + error_message();
		print 'Error Number : ' + cast(error_number() as nvarchar);
		print 'Error Line : ' + cast(error_line() as nvarchar);
		print '===========================================================';
	end catch
end
