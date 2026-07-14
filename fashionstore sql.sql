DROP DATABASE IF EXISTS FashionStore;
CREATE DATABASE FashionStore;
USE FashionStore;

create table if not exists categories(
categoryid int auto_increment primary key,
categoryname varchar(50) not null
);

create table if not exists customers(
customerid int auto_increment primary key,
customername varchar(50) not null,
email varchar(100) unique,
phone varchar(15),
city varchar(50)
);

create table if not exists products(
productid int auto_increment primary key,
productname varchar(50),
brand varchar(50),
price decimal(10,2),
stock int,
categoryid int,
foreign key(categoryid) references categories(categoryid)
);

create table if not exists orders(
orderid int auto_increment primary key,
customerid int,
orderdate date,
totalamount decimal(10,2),
foreign key(customerid) references customers(customerid)
);

create table if not exists orderdetails(
detailid int auto_increment primary key,
orderid int,
productid int,
quantity int,
price decimal(10,2),
foreign key (orderid)references orders(orderid),
foreign key (productid) references products(productid)
);

create table if not exists payments(
paymentid int auto_increment primary key,
orderid int,
paymentmethod varchar(50),
paymentstatus varchar(50),
paymentdate date,
foreign key(orderid) references orders(orderid)
);

insert into categories(categoryname)
values
("men"),
("women"),
("kids");


insert into customers(customername,email,phone,city)
values
("nama","nama@gmail.com","9424934510","indore"),
("tarun","tarun@gmail.com","9424934522","uk"),
("yash","yash@gmail.com","9424934511","delhi"),
("ananya","ana@gmail.com","9424934523","bhopal");

insert into products(productname,brand,price,stock, categoryid)
values
("casual tee","nike",800,50,1),
("halter neck tops","zara",1200,30,2),
("skim dupe","levis",900,50,2),
("kids hoddie","puma",500,100,3);

insert into orders(customerid,orderdate,totalamount)
values
(1,"2026-07-01",2200),
(2,"2026-07-22",4000),
(3,"2026-07-26",2300),
(4,"2026-07-10",6000);

insert into orderdetails(orderid,productid,quantity,price)
values
(1,1,1,900),
(1,2,1,800),
(2,3,1,500),
(3,4,1,200);

insert into payments (orderid, paymentmethod,paymentstatus,paymentdate)
values
(1,"upi","paid","2026-07-01"),
(2,"cash","pending","2026-07-04"),
(1,"card","paid","2026-09-01"),
(1,"upi","paid","2026-10-01");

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

delimiter $$

create procedure getallproducts()
begin
     select* from products;
end $$ 
call getallproducts();  
       
	
DELIMITER $$

CREATE TRIGGER ReduceStock
AFTER INSERT ON OrderDetails
FOR EACH ROW
BEGIN
    UPDATE Products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;
END $$

DELIMITER ;






