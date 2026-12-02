-- ifnull so customers with no orders show 0 instead of NULL
select c.customer_name,
       count(o.order_id) as order_count,
       ifnull(sum(o.amount), 0) as total_spending
from customers c
left join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name;
