# select actors who acted in any of these movies_id 101, 110, 121

select ma.movie_id, group_concat(ma.actor_id) as acotrs_id, group_concat(a.name) as actors_name
from movie_actor ma
join actors a on a.actor_id = ma.actor_id 
where ma.movie_id in (101, 110, 121)
group by ma.movie_id;

select * from actors where actor_id in (
	select actor_id from movie_actor where movie_id in (101, 110, 121)
);


# Select all movies  whose rating is greater than any of the marvel movies (i.e select movies whose rating are greater than min rating of marvel movies)

select * from movies where imdb_rating = any (
	select imdb_rating from movies where studio = "Marvel Studios" 
);

select * from movies where imdb_rating > (
	select min(imdb_rating) from movies where studio = "Marvel Studios"
);

# Select actor_id, actor_name, and number of movies they acted in

select actor_id, name , (select count(title) as movie_count from movies group by movie_id) from actors;

select a.actor_id, a.name, count(m.movie_id) as movie_count from actors a
join movie_actor ma on a.actor_id = ma.actor_id
join movies m on m.movie_id = ma.movie_id
group by a.actor_id , a.name
order by movie_count desc;

select a.actor_id, a.name, count(*) as movies_count from actors a
join movie_actor ma on a.actor_id = ma.actor_id
group by a.actor_id
order by movies_count desc;

select 
	actor_id, name, 
	(select count(*) 
		from movie_actor 
			where actor_id = actors.actor_id
	) as movies_count
from actors 
order by movies_count desc;
    
    
/* Task-7 */

select title, release_year from movies where release_year in ((select min(release_year) from movies),(select max(release_year) from movies));  
    
select * from movies where imdb_rating > (select avg(imdb_rating) from movies);