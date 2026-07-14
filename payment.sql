
create table if not exists payments(
paymentid int auto_increment primary key,
orderid int,
paymentmethod varchar(50),
paymentstatus varchar(50),
paymentdate date,
foreign key(orderid) references orders(orderid)
);