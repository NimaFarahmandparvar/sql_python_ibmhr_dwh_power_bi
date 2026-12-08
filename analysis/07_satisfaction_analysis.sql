/*
===============================================================================
Satisfaction Analysis
===============================================================================
Purpose:
        - To analyze the satisfaction metrics and other related metrics by 
          comparing attrited and non-attrited employees.
===============================================================================
*/

select
    job_role,
    job_level,

    avg_attrited_business_travel,
    avg_business_travel,
    cast((avg_attrited_business_travel - avg_business_travel) * 100.0 / avg_business_travel as decimal(5,2)) as business_travel_difference,

    avg_attrited_environment_satisfaction,
    avg_environment_satisfaction,
    cast((avg_attrited_environment_satisfaction - avg_environment_satisfaction) * 100.0 / avg_environment_satisfaction as decimal(5,2)) as environment_satisfaction_difference,

    avg_attrited_job_satisfaction,
    avg_job_satisfaction,
    cast((avg_attrited_job_satisfaction - avg_job_satisfaction) * 100.0 / avg_job_satisfaction as decimal(5,2)) as job_satisfaction_difference,

    avg_attrited_relationship_satisfaction,
    avg_relationship_satisfaction,
    cast((avg_attrited_relationship_satisfaction - avg_relationship_satisfaction) * 100.0 / avg_relationship_satisfaction as decimal(5,2)) as relationship_satisfaction_difference,

    attrited_overtime,
    total_overtime,
    cast((attrited_overtime) * 100.0 / total_overtime as decimal(5,2)) as attrirted_overtime_percentage,


    avg_attrited_job_involvement,
    avg_job_involvement,
    cast((avg_attrited_job_involvement - avg_job_involvement) * 100.0 / avg_job_involvement as decimal(5,2)) as job_involvement_difference,


    avg_attrited_worklife_balance,
    avg_worklife_balance,
    cast((avg_attrited_worklife_balance - avg_worklife_balance) * 100.0 / avg_worklife_balance as decimal(5,2)) as worklife_balance_difference

from(
    select
        job_role,
        job_level,

        cast(avg(case 
                       when attrition = 'Yes' then
                                                    case when business_travel = 'Non-Travel' then 1.0
                                                        when business_travel = 'Travel_Rarely' then 2.0
                                                        when business_travel = 'Travel_Frequently' then 3.0
                                                        else 0 end
                 end) 
             as decimal(5,2)) as avg_attrited_business_travel,

        cast(avg(case 
                        when attrition = 'No' then
                                                    case when business_travel = 'Non-Travel' then 1.0
                                                        when business_travel = 'Travel_Rarely' then 2.0
                                                        when business_travel = 'Travel_Frequently' then 3.0
                                                        else 0 end
                 end) 
             as decimal(5,2)) as avg_business_travel,


        cast(avg(cast(case 
                           when attrition = 'Yes' then environment_satisfaction
                      end as decimal(5,2)))
             as decimal(5,2)) as avg_attrited_environment_satisfaction,

        cast(avg(cast(case 
                           when attrition = 'No' then environment_satisfaction
                      end as decimal(5,2)))
             as decimal(5,2)) as avg_environment_satisfaction,


        cast(avg(cast(case 
                           when attrition = 'Yes' then job_satisfaction
                      end as decimal(5,2)))
             as decimal(5,2)) as avg_attrited_job_satisfaction,

        cast(avg(cast(case 
                           when attrition = 'No' then job_satisfaction
                      end as decimal(5,2)))
             as decimal(5,2)) as avg_job_satisfaction,


        cast(avg(cast(case 
                           when attrition = 'Yes' then relationship_satisfaction
                      end as decimal(5,2)))
             as decimal(5,2)) as avg_attrited_relationship_satisfaction,

        cast(avg(cast(case 
                           when attrition = 'No' then relationship_satisfaction
                      end as decimal(5,2)))
             as decimal(5,2)) as avg_relationship_satisfaction,


        sum(case
                when attrition = 'Yes' then 
                                            case when overtime = 'Yes' then 1 else 0 end
            end) as attrited_overtime,

        sum(case when overtime = 'Yes' then 1 else 0 end) as total_overtime,


        cast(avg(cast(case 
                           when attrition = 'Yes' then job_involvement
                      end as decimal(5,2)))
             as decimal(5,2)) as avg_attrited_job_involvement,

        cast(avg(cast(case 
                   when attrition = 'No' then job_involvement
              end as decimal(5,2)))
     as decimal(5,2)) as avg_job_involvement,


        cast(avg(cast(case 
                   when attrition = 'Yes' then worklife_balance
              end as decimal(5,2)))
     as decimal(5,2)) as avg_attrited_worklife_balance,

        cast(avg(cast(case 
                   when attrition = 'No' then worklife_balance
              end as decimal(5,2)))
     as decimal(5,2)) as avg_worklife_balance

    from gold.v_attrition 
    group by job_role, job_level
    having job_role = 'Sales Representative' or
           job_role = 'Laboratory Technician' or
           job_role = 'Human Resources'
)a
order by job_role desc