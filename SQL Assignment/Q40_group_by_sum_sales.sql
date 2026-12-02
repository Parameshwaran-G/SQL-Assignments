select product_name, sum(amount) as total_sales
from sales
group by product_name;
