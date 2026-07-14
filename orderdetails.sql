create table if not exists orderdetails(
detailid int auto_increment primary key,
orderid int,
productid int,
quantity int,
price decimal(10,2),
foreign key (orderid)references orders(orderid),
foreign key (productid) references products(productid)
);