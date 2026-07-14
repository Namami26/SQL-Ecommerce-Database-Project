create table if not exists orders(
orderid int auto_increment primary key,
customerid int,
orderdate date,
totalamount decimal(10,2),
foreign key(customerid) references customers(customerid)
);