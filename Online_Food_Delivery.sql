create database onlinefooddelivery;
use onlinefooddelivery;
create table customers(
customer_id int primary key not null,
full_name varchar(60) not null,
phone_no varchar(10) unique,
email varchar(40) unique ,
city varchar(20),
registered_on date);
describe customers;
insert into customers(customer_id,full_name,phone_no,email,city,registered_on)
values(10,'priya kumar','5467878743','priya4@gmail.com','kozhikode','2026-8-18'),
      (20,'Arun M','9865676213','arun24@gmail.com','Kannur','2026-7-23'),
      (30,'Anees Muhammed','9876353290','anees908@gmail.com','Chennai','2026-4-7'),
      (40,'Anamika T ','6764786902','anu12@gmail.com','mumbai','2026-11-4'),
      (50,'muhammed','8967578043','muhammed56@gmail.com','kochi','2026-1-11');
      
      select *from customers;
      
 create table restaurants(
 restaurant_id int primary key auto_increment,
 restaurant_name varchar(50) not null,
 phone varchar(10),
 city varchar(60),
 cuisine_type varchar(50) not null,
 rating decimal(2,1) check(rating between 0 and 5 ),
 is_open boolean default true);
 select *from restaurants;
 insert into restaurants(restaurant_id,restaurant_name,phone,city,cuisine_type,rating,is_open)
 values (1001,'Paragon Biryani','6536532888','kozhikode','malabar',4.5,1),
		(1002,'Thalassery Dum Corner','9088692888','thalassery','biriyani',4,0),
        (1003,'Kannur Spice Kitchen','1542789280','kannur','kerala',3.0,default),
		(1004,'Dragon Wok Express','7689654323','kochi','chinese',4,default),
		(1005,'Sree Annapoorna Meals','7689785323','chennai','south indian',2.6,0);
 
 SET SQL_SAFE_UPDATES = 0;
 delete from restaurants;
 
 create table menu_items(
 item_id int primary key auto_increment,
 restaurant_id int  not null,
 item_name varchar(60) not null ,
 category varchar(70) not null ,
 price decimal(8,2) ,
 is_available boolean default true,
 foreign key (restaurant_id) references restaurants(restaurant_id)
 );
 
 insert into menu_items(restaurant_id,item_name,category,price,is_available)
 values(1003,'Chicken Biryani','biriyani',180,default),
        (1002,'beef Biryani','biriyani',230,0),
        (1001,'masala dosa','break fast',100,0),
        (1001,'fried rice','chinese',220,default),
        (1005,'porotta beef','breakfast',70,default);
        select*from menu_items;
        delete from menu_items where item_id=2;
        
 create table orders(
 order_id int primary key not null,
 customer_id int not null,
foreign key(customer_id) references customers(customer_id),
restaurant_id int not null,
foreign key (restaurant_id) references restaurants(restaurant_id),
order_datetime date  not null,
order_status enum('placed','preparing','out for delivery','delivered','cancelled')  not null default 'placed'
 );
 describe orders;
 alter table orders modify column order_datetime DATETIME;
 insert into orders(order_id,customer_id,restaurant_id,order_datetime,order_status)
 values(1,20,1003,'2026-11-1 9:15:00','delivered'),
       (2,30,1001,'2026-1-23 1:15:00','cancelled'),
       (3,10,1005,'2026-8-11 3:43:00','out for delivery'),
       (4,20,1002,'2026-6-7 2:25:00','placed'),
       (5,40,1003,'2026-11-9 8:45:00','delivered');
 select*from orders;
 
 create table order_items(
 order_item_id int primary key not null,
 order_id int not null,
 foreign key(order_id) references orders(order_id),
 item_id int not null,
 foreign key(item_id) references menu_items(item_id),
 quantity int not null);
 describe order_items;
 alter table order_items modify column order_item_id int not null;
  insert into order_items(order_item_id,order_id,item_id,quantity)
  values(1,3,3,2),
        (2,4,3,4),
        (3,5,6,1),
        (4,5,5,10),
        (5,4,4,6);
        select *from order_items;
        truncate order_items;