select* from categories;
select* from customers;
select* from products;
select* from orders;
select* from orderdetails;
select* from payments;

select* from products
where price <1000;

select * from products
order by price desc;

select * from products
order by price asc;

select avg(price) as averageprice
from products;

select count(*)as totalproducts
from products;
