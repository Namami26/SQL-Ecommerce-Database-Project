select c.customername,
       o.orderdate
from customers c
join orders o
on c.customerid=o.customerid;

select c.customername,
      sum(o.totalamount) as totalspent
from customers c
join orders o
on c.customerid =o.customerid
group by c.customername
order by totalspent desc;

create view customerordersummary as
select c.customername,
       o.orderid,
       o.totalamount
from customers c
join orders o
on c.customerid=o.customerid;