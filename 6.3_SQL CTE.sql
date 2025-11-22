# Select all actors whose age > 70 and < 85

with actor_age as (
	select name as actor_name, year(curdate())-birth_year as age from actors
)
select actor_name, age from actor_age where age >75 and age <=85;

# movies that produce 500% or more profit and their rating is less than average rating of all movies
select *, ((revenue-budget)*100/budget) as pct_profit 
from financials
where ((revenue-budget)*100/budget) > 500;

select * from movies where imdb_rating < (select avg(imdb_rating) from movies);

# With subquery and join 

# create 2 seperate tables
select * from (
	select *, ((revenue-budget)*100/budget) as pct_profit 
	from financials
	where ((revenue-budget)*100/budget) > 500
) x
join (
	select * from movies 
    where imdb_rating < (select avg(imdb_rating) from movies)
) y
on x.movie_id = y.movie_id;

#With CTE
with 
profit as (
	select *, ((revenue-budget)*100/budget) as pct_profit 
	from financials
	where ((revenue-budget)*100/budget) > 500
),
rating as(
	select * from movies 
    where imdb_rating < (select avg(imdb_rating) from movies)
)
select * from profit x
join rating y
on x.movie_id = y.movie_id;

/* Task-8 */
EXPLAIN ANALYZE
select m.movie_id, title, release_year, (revenue-budget) as profit from movies m
join financials f
on m.movie_id = f.movie_id
where industry="Hollywood" and release_year > 2000 and (revenue-budget)>500;

EXPLAIN ANALYZE
with cte as (
	select m.movie_id, title, release_year, (revenue-budget) as profit 
    from movies m
	join financials f
	on m.movie_id = f.movie_id
	where industry="Hollywood" and release_year > 2000
)
select * from cte where profit>500;


/* Task 9 */

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
INSERT INTO employees (emp_id, name, department, salary) VALUES
(10, 'Virat Koli', 'Engineering', 10200),
(11, 'Bo Jiden', 'HR', 12500),
(12, 'Mariah Darey', 'Engineering', 23100),
(13, 'Babar Kazam', 'HR', 14200);

select * from employees;

WITH avg_salary_table as (SELECT department, AVG(salary) as avg_salary 
FROM employees GROUP BY department) 
SELECT * from employees s JOIN avg_salary_table a USING (department) WHERE s.salary > a.avg_salary;

with cte as (
	select department, avg(salary) as avg_salary 
    from employees 
    group by department
)
select * 
from employees e 
join cte c 
using(department)
where e.salary > c.avg_salary;



