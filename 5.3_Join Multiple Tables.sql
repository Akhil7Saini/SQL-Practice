select
	m.movie_id, m.title, group_concat(a.name) as actors
from movies m
join movie_actor ma
on ma.movie_id = m.movie_id
join actors a
on a.actor_id = ma.actor_id
group by m.movie_id;

select m.movie_id, a.name, group_concat(m.title) as actor_movies, count(m.title) as total_movies
from movies m
join movie_actor ma 
on m.movie_id = ma.movie_id
join actors a
on a.actor_id = ma.actor_id
group by a.name
order by total_movies desc;

/* Task-6 */
select 
	m.movie_id, title, l.name, budget,revenue, unit,
    case
    when unit="Thousands" then (revenue-budget)/1000
    when unit="Billions" then (revenue-budget)*1000
    else (revenue-budget)
    end as profit_in_millions
 from movies m
 join financials f 
 on m.movie_id = f.movie_id
 join languages l 
 on m.language_id = l.language_id
 where l.name="Hindi"
 order by profit_in_millions desc;