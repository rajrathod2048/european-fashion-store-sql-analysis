select c.customer_id, c.country, c.age_range, c.signup_date
from customers c 
left join
sales s
on c.customer_id=s.customer_id
where s.sale_id is null;