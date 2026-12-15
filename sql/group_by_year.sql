with group_by_year_month as (                            
    SELECT                                               
        SUM(sales_amount) as sum_per_month,              
        --date_trunc('year', sale_date) as date_year,    
        date_trunc('month', sale_date) as date_month     
    FROM playground.monthly_sales                        
group by date_trunc('month', sale_date)                  
)                                                        
select                                                   
to_char(date_month, 'YYYY-MM') as year_month,            
sum_per_month                                            
from group_by_year_month                                 
order by year_month                                              