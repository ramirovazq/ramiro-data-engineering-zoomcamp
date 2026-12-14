-- Find Product Prices
-- Using the table playground.product_prices, create a SQL query to find all products 
-- and their prices on 2023-08-17, assuming the initial price of all products was 10 before any price changes. 
-- Order the results in ascending order of product_id.
-- These are the tables to query for this question:
-- playground.product_prices

--     product_id int
--     new_price int
--     change_date date

-- Your answer should include these columns:

--     product_id integer
--     price integer

with all_products as (
	select 
		distinct product_id
	from product_prices 
	order by 1
), all_products_in_order as (
	select
		product_id,
		new_price,
		change_date,
		ROW_NUMBER() OVER(partition by product_id order by change_date desc) as rn
	from product_prices
	where change_date <= '2023-08-17'
	order by product_id, change_date desc
)

select 
	ap.product_id,
	apo.product_id,
	coalesce(apo.new_price, 10) as price,
	apo.change_date,
	apo.rn
from all_products ap
left join all_products_in_order apo
on ap.product_id = apo.product_id
and apo.rn = 1


--WITH all_product_ids AS (                            
--    SELECT                                           
--        DISTINCT PRODUCT_ID                          
--    FROM playground.product_prices                   
--),                                                   
--changes_in_specific_date AS (                        
--  SELECT                                             
--  *,                                                 
--  dense_rank() over(                                 
--    partition by product_id                          
--    order by change_date desc                        
--  ) as rank_last                                     
--  FROM playground.product_prices                     
--  WHERE change_date <= '2023-08-17'                  
--),                                                   
--last_price_products AS (                             
--SELECT                                               
-- product_id,                                         
-- new_price                                           
--FROM changes_in_specific_date                        
--WHERE rank_last = 1                                  
--)                                                    
--SELECT                                               
--a.product_id,                                        
--case                                                 
--    when l.new_price is not NULL then l.new_price    
--    else 10                                          
--end as price                                         
--FROM all_product_ids a                               
--left join last_price_products l                      
--on a.product_id = l.product_id                       
--order by a.product_id asc                            
