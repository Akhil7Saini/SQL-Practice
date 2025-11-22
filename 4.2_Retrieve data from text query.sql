select * from movies;

select * from movies where imdb_rating >= 9;
select * from movies where release_year > 2010 and imdb_rating > 8;
select * from movies where release_year > 2010 or imdb_rating < 8;

select * from movies where imdb_rating > 6 and imdb_rating < 9 ;
select * from movies where imdb_rating between 7 and 9;

select * from movies where release_year between 2010 and 2020 or imdb_rating < 8;
select * from movies where release_year between 2010 and 2020 and imdb_rating < 8;

select * from movies where release_year in (2011, 2013, 2015, 2017, 2020);
select * from movies where release_year in (2011, 2013, 2015, 2017, 2020) and studio in ("Marvel Studios", "Zee Studios", "Salman Khan Films");
select * from movies where release_year not in (2011, 2013, 2015, 2017, 2020) and studio in ("Marvel Studios", "Zee Studios", "Salman Khan Films");
select * from movies where release_year in (2011, 2013, 2015, 2017, 2020) and studio not in ("Marvel Studios", "Zee Studios", "Salman Khan Films");

select * from movies where imdb_rating is null;
select count(*) from movies where studio is not null;
select count(*) from movies where studio is null;

select * from movies where studio = "Marvel Studios" order by imdb_rating;
select * from movies where industry = "Bollywood" order by title desc;

select * from movies where release_year in (2011, 2013, 2015, 2017, 2020) limit 4;
select * from movies where studio = "Marvel Studios" order by imdb_rating limit 7;

select * from movies where release_year in (2011, 2013, 2015, 2017, 2020) limit 4;
select * from movies where studio = "Marvel Studios" order by imdb_rating limit 7;

select * from movies where industry="Bollywood" order by imdb_rating desc limit 5 offset 3;


/* Task 2 */

select * from movies order by release_year desc;

select * from movies where release_year = 2022;
select * from movies where release_year > 2020;
select * from movies where release_year > 2020 and imdb_rating > 8;

select * from movies where studio in ("Marvel Studios", "Homable Films");

select * from movies where title like "%thor%" order by release_year;

select * from movies where studio != "Marvel Studios";