create table if not exists products(
productid int auto_increment primary key,
productname varchar(50),
brand varchar(50),
price decimal(10,2),
stock int,
categoryid int,
foreign key(categoryid) references categories(categoryid)
);