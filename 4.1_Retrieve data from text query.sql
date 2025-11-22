SELECT * FROM movies;
select title, imdb_rating from movies;
select title, imdb_rating from movies where industry = "bollywood";

select count(*) from movies;
select count(*) from movies where imdb_rating >= 7;
select count(*) from movies where imdb_rating < 7;

select distinct industry from movies;

/* Task-1 */

select title, release_year from movies where studio like "Marvel Studios";

select * from movies where title like "%avenger%";

select release_year from movies where title = "The Godfather";

select distinct studio from movies where industry = "Bollywood";