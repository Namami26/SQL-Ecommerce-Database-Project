create view customerordersummary as
select c.customername,
       o.orderid,
       o.totalamount
from customers c
join orders o
on c.customerid=o.customerid;