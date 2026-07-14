create table if not exists customers(
customerid int auto_increment primary key,
customername varchar(50) not null,
email varchar(100) unique,
phone varchar(15),
city varchar(50)
);
