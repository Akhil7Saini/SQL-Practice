select 
	m.movie_id, title, budget, revenue, currency, unit
from movies m
inner join financials f
on 
m.movie_id = f.movie_id;

select m.movie_id, title, budget, revenue, currency, unit
from movies m
left join financials f
on m.movie_id = f.movie_id;

select f.movie_id, title, budget, revenue, currency, unit
from movies m
right join financials f
on m.movie_id = f.movie_id;


select m.movie_id, title, budget, revenue, currency, unit
from movies m
left join financials f
on m.movie_id = f.movie_id
union
select f.movie_id, title, budget, revenue, currency, unit
from movies m
right join financials f
on m.movie_id = f.movie_id;

select movie_id, title, budget, revenue, currency, unit
from movies 
inner join financials
using(movie_id);

select movie_id, title, budget, revenue, currency, unit
from movies 
left join financials
using(movie_id);


/* Task-5*/

select 
	m.movie_id, title, l.name
from movies m
inner join languages l
on 
	m.language_id = l.language_id; 
    

select title as Telugu_movies
from movies m
inner join languages l
on 
m.language_id = l.language_id
where l.name = "Telugu";


select name, count(release_year) as no_of_movies
from movies m 
join languages l
on m.language_id = l.language_id
group by l.language_id
order by no_of_movies desc; 
