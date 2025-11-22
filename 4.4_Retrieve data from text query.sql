select * from movies;

select release_year, count(*) as movies_count from movies group by release_year having movies_count > 2 order by movies_count desc;

select * from actors;

select *, year(curdate())-birth_year as age from actors;

select * from financials;
select *, revenue-budget as profit from financials;

select *, if(currency = "USD", revenue*82, revenue) as revenue_inr, if(currency="USD", budget*82, budget) as budget_inr from financials group by movie_id; 

select 
*,
case
when unit="Billions" then budget*1000
when Unit="Thousands" then budget/1000
else budget
end
as budget_millions from financials;

SELECT 
    *,
    CASE 
        WHEN currency = 'USD' THEN revenue * 82 
        ELSE revenue 
    END AS revenue_inr,
    CASE 
        WHEN currency = 'USD' THEN budget * 82 
        ELSE budget 
    END AS budget_inr,
    (CASE 
        WHEN currency = 'USD' THEN revenue * 82 
        ELSE revenue 
    END) - (CASE 
        WHEN currency = 'USD' THEN budget * 82 
        ELSE budget 
    END) AS profit_inr
FROM financials
GROUP BY movie_id;


/* Task 4 */

select *, (revenue-budget) as profit ,((revenue-budget)*100/budget) as profit_precent from financials;

   