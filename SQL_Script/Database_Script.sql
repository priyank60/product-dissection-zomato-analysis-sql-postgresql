create type rider_status as enum('Available', 'On Delivery', 'Inactive');
create type order_status as enum('Pending', 'Preparing', 'Out for Delivery', 'Delivered', 'Cancelled');
create type payment_method as enum('Credit Card', 'Debit Card', 'UPI', 'Cash on Delivery');
create type payment_status as enum('Pending', 'Completed', 'Failed');


create table users(
user_id int primary key,
name varchar(50) not null,
email varchar(60) unique,
phone varchar(15) unique,
password varchar(20) not null,
address varchar(100),
created_at timestamp default current_timestamp
);

create table restaurants(
restaurant_id int primary key,
name varchar(50) not null,
cuisine_type varchar(50),
rating decimal(2,1) check (rating between 0 and 5),
address varchar(100),
phone varchar(15),
open_time Time,
close_time time
);

create table menu(
menu_id int primary key,
restaurant_id int not null,
item_name varchar(50) not null,
price decimal(8,2) not null,
is_available boolean default True,
foreign key(restaurant_id) references restaurants(restaurant_id)
);

create table riders(
rider_id int primary key,
name varchar(50) not null,
phone varchar(15) unique not null,
vehicle_number varchar(20) unique not null,
status rider_status default 'Available',
created_at timestamp default current_timestamp
);

create table orders(
order_id int primary key,
user_id int not null,
restaurant_id int not null,
rider_id int not null,
total_amount decimal(10,2) not null,
order_status order_status default 'Pending',
created_at Timestamp default current_timestamp,
foreign key (user_id) references users(user_id),
foreign key (restaurant_id) references restaurants(restaurant_id),
foreign key(rider_id) references riders(rider_id)
);

create table order_items(
order_item_id int primary key,
order_id int not null,
menu_id int not null,
quantity int not null check(quantity >0),
price decimal(9,2) not null,
foreign key (order_id) references orders(order_id),
foreign key (menu_id) references menu(menu_id)
);

create table reviews(
review_id int primary key,
user_id int not null,
restaurant_id int not null,
rating decimal(2,1) check(rating between 0 and 5),
comment text,
created_at timestamp default current_timestamp,
foreign key (user_id) references users(user_id),
foreign key (restaurant_id) references restaurants(restaurant_id)
);

create table payment(
payment_id int primary key,
order_id int not null,
payment_method payment_method NOT NULL,
payment_status payment_status DEFAULT 'Pending',
amount DECIMAL(10,2) NOT NULL,
payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
foreign key (order_id) references orders(order_id)
);


