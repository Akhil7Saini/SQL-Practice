select * from food_db.variants;

select * from food_db.items;

select * from food_db.items
cross join food_db.variants; 

select 
	* , 
    concat(name, " - ", variant_name) as full_name , 
    (price+variant_price) as full_price
    from food_db.items
cross join food_db.variants; 

select * from financials;
select * from movies;

select
	m.movie_id, title, budget, revenue, currency, unit,
    case
		when unit="Thousands" then (revenue-budget)/1000
        when unit="Billions" then (revenue-budget)*1000 
        else (revenue-budget)
	end as profit_in_mlns
from movies m
join financials f
on m.movie_id = f.movie_id
where industry="bollywood"
order by profit_in_mlns desc;
    
    
    
    
    