select min(imdb_rating) as min_rating from movies where industry = "Bollywood";
select max(imdb_rating) as max_rating from movies where industry = "Bollywood";
select avg(imdb_rating) as avg_rating from movies where industry = "Bollywood";
select round(avg(imdb_rating)) from movies where industry = "Bollywood";
select round(avg(imdb_rating),2) from movies where industry = "Bollywood";

select industry, studio as studio_name, count(*) as cnt from movies group by studio order by studio;
select industry, count(*) as cnt, avg(imdb_rating) as avg_rating from movies group by studio;
select studio, count(studio) as cnt, avg(imdb_rating) as avg_rating from movies group by studio order by avg_rating desc;
select studio, count(studio) as cnt, avg(imdb_rating) as avg_rating from movies where studio != "" group by studio order by avg_rating desc;


/* Task 3 */

select count(*) from movies where release_year between 2015 and 2022;

select max(release_year) as latest_release from movies;
select min(release_year) as latest_release from movies;

select release_year, count(*) as movies_count from movies group by release_year order by release_year desc;








