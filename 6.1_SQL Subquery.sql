# select a single value
select * from movies where imdb_rating=(select max(imdb_rating) from movies);
select * from movies where imdb_rating=(select min(imdb_rating) from movies);

# return a list of value
select * from movies where imdb_rating in ((select min(imdb_rating) from movies), (select max(imdb_rating) from movies));

# return a table 
# Select all actors whose age > 70 and < 85
select * from (select name, year(curdate())-birth_year as age from actors) as actor_age where age >70 and age<85;

	