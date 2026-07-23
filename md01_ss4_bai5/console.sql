create database "EmployeeDB";
create schema if not exists employee;
create table employee.employees (
                                    id serial primary key,
                                    full_name varchar(100),
                                    department varchar(50),
                                    position varchar(50),
                                    salary numeric(15,2),
                                    bonus numeric(15,2),
                                    join_year int
);

insert into employee.employees
(full_name, department, position, salary, bonus, join_year)
values
    ('Nguyễn Văn Huy', 'IT', 'Developer', 18000000, 1000000, 2021),
    ('Trần Thị Mai', 'HR', 'Recruiter', 12000000, null, 2020),
    ('Lê Quốc Trung', 'IT', 'Tester', 15000000, 800000, 2023),
    ('Nguyễn Văn Huy', 'IT', 'Developer', 18000000, 1000000, 2021),
    ('Phạm Ngọc Hân', 'Finance', 'Accountant', 14000000, null, 2019),
    ('Bùi Thị Lan', 'HR', 'HR Manager', 20000000, 3000000, 2018),
    ('Đặng Hữu Tài', 'IT', 'Developer', 17000000, null, 2022);

update employee.employees
set salary = salary * 1.10
where department = 'IT'
  and salary < 18000000;

update employee.employees
set bonus = 500000
where bonus is null;

select
    *,
    salary + bonus as total_income
from employee.employees
where department in ('IT', 'HR')
  and join_year > 2020
  and salary + bonus > 15000000
order by total_income desc
limit 3;

select *
from employee.employees
where full_name ilike 'Nguyễn%'
   or full_name ilike '%Hân';

select distinct department
from employee.employees
where bonus is not null;

select *
from employee.employees
where join_year between 2019 and 2022;