select d.department_name, sum(s.amount) as total_sales
from departments d
inner join employees e on d.department_id = e.department_id
inner join sales s on e.employee_id = s.employee_id
group by d.department_name
having sum(s.amount) > 50000;
