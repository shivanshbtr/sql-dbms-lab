-- 4.2
select created_by, min(cost) as "Minimum Cost", max(cost) as "Maximum Cost" from product group by created_by;
-- 4.3
select last_modified_by, sum(cost) as "Sum of cost", avg(cost) as "Average of cost" from product group by last_modified_by;
-- 4.4
select created_by, count(*) as "No. of Created Products" from product where created_by in ('Indiana D', 'Ohio D') group by created_by;
-- 4.5
select last_modified_by, count(*) as "No. of Created Products" from product where last_modified_by in ('Michigan R','Illinois M') 
group by last_modified_by;
-- 4.6
select sum(salary) as "Sum of all Salaries" from job;
--4.7
select avg(salary) as "Average Salary(Non-Null bonus)" from job where bonus is not null;
--4.8
select avg(cost) as "Average Cost", max(cost) as "Highest Cost", min(cost) as "Lowest cost" from product;
--4.9
select count(*) as "No. of Jobs (with Null Bonus)" from job where bonus is null;
--4.10
select id,
extract(year from created_date) as "Created Year", extract(month from created_date) as "Created Month",
extract(year from last_modified_date) as "Last Modified Year", extract(month from last_modified_date) as "Last Modified Month"
from product;
--4.11
select name,title,
case
    when salary > 100000 then 'HIGH'
    when salary between 50000 and 100000 then 'MEDIUM'
    else 'LOW'
end as Salary_category
from job;
--4.12
select name||' , '||description||' , '||created_date||' , '||last_modified_date as "Details Of Product" from product 
where status='Available';