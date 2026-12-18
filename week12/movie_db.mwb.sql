use movie_db;
select producer_country_id as cid , producer_country_name
from denormalized 
union 
select star_country_id as cid,star_country_name
union
select directory_country_id as cid ,directory_country_name
from denormalized
order by cid ;

insert into  countries(country_id,country_name)
select producer_country_id as cid , cid producer_country_name
from denormalized 
union 
select star_country_id as cid,star_country_name
union
select directory_country_id as cid ,directory_country_name
from denormalized
order by cid ;

