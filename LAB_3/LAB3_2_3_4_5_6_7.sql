-- 3.2
select count(*) as "Count 1" from job where title = 'Associate Professor';
-- 3.3
select count(*) as "Count 2" from job where title = 'Associate Professor' and salary between 80000 and 100000;
-- 3.4
select * from job where (salary+bonus) between 80000 and 100000;
-- 3.5
select avg(salary) as "Average Salary" from job;
-- 3.6
select max(bonus) as "Maximum Bonus" from job;
-- 3.7
select id,description from product where created_by in ('Indiana D', 'Ohio D', 'Michigan R', 'Illinois M')
order by description;

