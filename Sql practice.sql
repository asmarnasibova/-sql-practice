1.
select
employee_id,
first_name || ' ' || last_name as Full_name,
hire_date,
department_id from hr.employees 
where hire_date >= add_months(sysdate,-12) 
order by hire_date desc ;
2
select
first_name,
salary,
commission_pct from hr.employees where commission_pct > 0.15 ;
3
select lower(first_name)||'.'||lower(last_name)||'@company.com' as email from hr.employees ;
4
select
first_name,
salary,
case when salary < 8000 then 'yes'
else 'no' end as 'Need_Raise' from hr.employees ;
5
select * from hr.employees where job_id in ('IT_PROG','SA_REP','FI_ACCOUN') ;
6
select * from hr.employees 
where first_name like 'S%'
and last_name like '%k' ;
7
select first_name,
hire_date,
trunc(sysdate-hire_date) as work_days from hr.employees;
8
select * from 
( select e.*, row_number() over (order by salary desc) rn from
 hr.employees e )
  where rn<=5 ;
9
select  department_id,
count(*) employee_count,
round(avg(salary)) as avg_salary,
min(salary) as min_salary,
max(salary) as max_salary from hr.employees
group by department_id ;
10
select department_id,
round(avg(salary)) 
from hr.employees 
group by department_id 
having round(avg(salary)) > 9000 ;

11
select e.first_name as employee,
m.first_name as amanger 
from hr.employees e 
left join hr.employees m on e.manager_id=m.employee_id;
12
select c.country_name,
count(d.department_id) as dep_count
from hr.countries c left join hr.locations l on c.country_id=l.country_id
left join hr.departments d on l.location_id=d.location_id 
group by c.country_name ;
13

14
select employee_id,
count(*) as change_count from hr.job_history 
group by employee_id 
having count(*) > 2 ;
15
select first_name,
salary,
job_id
from hr.employees t1 where salary > (select avg(salary) from hr.employees t2 where t1.job_id=t2.job_id) ;
16
select* from (select e.*,
dense_rank() over (partition by department_id order by salary desc) dr from hr.employees e ) where dr<=3 ;
17
select first_name,
salary,
avg(salary) over(partition by department_id) as dep_avg,
avg(salary) over() as company_avg,
salary - avg(salary) over() as difference from hr.employees ;
18
select department_id,
MAX(salary) as max_salary, 
MIN(salary) as min_salary,
MAX(salary)-MIN(salary) as difference from hr.employees
group by department_id ;
19
select e.employee_id,
e.first_name,
count(DISTINCT h.job_id) as total_job 
from hr.employees e
left join  hr.job_history h on e.employee_id=h.employee_id
group by e.employee_id,
e.first_name;
20**************************************************************************
21
select r.region_name, c.country_name,
l.city,
d.department_name,
count(e.employee_id) as employee_count,
ROUND(AVG(e.salary),2) as  avg_salary
from hr.regions r
JOIN hr.countries c
on r.region_id=c.region_id
JOIN hr.locations l
on c.country_id=l.country_id
JOIN hr.departments d
on l.location_id=d.location_id
LEFT JOIN hr.employees e
on d.department_id=e.department_id
group by r.region_name,
c.country_name,
l.city, d.department_name;
22
select department_id,
max(salary) as top_salary,
min(salary) as bottom_salary,
round(avg(salary),2) as average_salary from hr.employees group by department_id;
23
select first_name,salary,
avg(salary) over (partition by department_id) as dep_avg,
case 
    when salary >avg(salary) over (partition by department_id) then 'Above'
    when salary <avg(salary) over (partition by department_id) then 'Below'
    else 'equal' end status from hr.employees ;
24
?