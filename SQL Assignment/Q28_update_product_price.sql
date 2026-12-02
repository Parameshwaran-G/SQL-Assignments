-- 8% increase = multiply by 1.08
update products
set price = price * 1.08
where category = 'Laptop';
