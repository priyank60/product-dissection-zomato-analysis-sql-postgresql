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


-- ============================
-- USERS (20)
-- ============================
insert into users (user_id, name, email, phone, password, address, created_at) values
(1, 'Priya Shrivas', 'priyankshri@gmail.com', '4564884898', 'Priya@456', 'Kareli, Madhya Pradesh', '2025-09-01 10:10:00'),
(2, 'Riya Verma', 'riya.verma@gmail.com', '9876543210', 'Riya@321', 'Bhopal, MP', '2025-09-02 09:20:00'),
(3, 'Aman Patel', 'aman.patel@gmail.com', '9812345678', 'Aman@2025', 'Indore, MP', '2025-09-03 12:15:00'),
(4, 'Sneha Gupta', 'sneha.gupta@gmail.com', '9123456789', 'Sneha@123', 'Jabalpur, MP', '2025-09-03 13:30:00'),
(5, 'Rahul Singh', 'rahul.singh@gmail.com', '9000011122', 'Rahul@456', 'Sagar, MP', '2025-09-04 10:10:00'),
(6, 'Vikas Jain', 'vikas.jain@gmail.com', '9111122233', 'Vikas@111', 'Gwalior, MP', '2025-09-04 11:45:00'),
(7, 'Anjali Mishra', 'anjali.m@gmail.com', '9445566778', 'Anjali@789', 'Rewa, MP', '2025-09-05 08:30:00'),
(8, 'Harshit Chauhan', 'harshit.c@gmail.com', '9898989898', 'Harshit@321', 'Bhopal, MP', '2025-09-06 14:00:00'),
(9, 'Tanya Sharma', 'tanya.s@gmail.com', '9800011111', 'Tanya@999', 'Indore, MP', '2025-09-07 16:45:00'),
(10, 'Arjun Mehta', 'arjun.mehta@gmail.com', '9700099999', 'Arjun@567', 'Jabalpur, MP', '2025-09-08 09:10:00'),
(11, 'Pooja Nair', 'pooja.nair@gmail.com', '9090909090', 'Pooja@111', 'Bhopal, MP', '2025-09-09 08:15:00'),
(12, 'Rohan Das', 'rohan.das@gmail.com', '9000099991', 'Rohan@123', 'Sagar, MP', '2025-09-09 09:30:00'),
(13, 'Divya Kapoor', 'divya.kapoor@gmail.com', '9876500000', 'Divya@2025', 'Bhopal, MP', '2025-09-10 18:10:00'),
(14, 'Kunal Joshi', 'kunal.joshi@gmail.com', '9812300001', 'Kunal@abc', 'Indore, MP', '2025-09-10 19:20:00'),
(15, 'Nisha Sen', 'nisha.sen@gmail.com', '9111100002', 'Nisha@123', 'Gwalior, MP', '2025-09-11 11:00:00'),
(16, 'Ravi Thakur', 'ravi.thakur@gmail.com', '9800022222', 'Ravi@777', 'Bhopal, MP', '2025-09-11 12:15:00'),
(17, 'Meena Paul', 'meena.paul@gmail.com', '9090901000', 'Meena@432', 'Sagar, MP', '2025-09-12 13:00:00'),
(18, 'Aditi Rao', 'aditi.rao@gmail.com', '9200000000', 'Aditi@567', 'Jabalpur, MP', '2025-09-12 13:30:00'),
(19, 'Deepak Bansal', 'deepak.bansal@gmail.com', '9900008888', 'Deepak@123', 'Indore, MP', '2025-09-13 14:00:00'),
(20, 'Simran Kaur', 'simran.kaur@gmail.com', '9887766554', 'Simran@222', 'Bhopal, MP', '2025-09-14 10:00:00');

-- ============================
-- RESTAURANTS (10)
-- ============================
insert into restaurants (restaurant_id, name, cuisine_type, rating, address, phone, open_time, close_time)
values
(1, 'Spice Villa', 'Indian', 4.5, 'MP Nagar, Bhopal', '9822334455', '10:00', '22:00'),
(2, 'Pizza Hub', 'Italian', 4.2, 'DB Mall, Bhopal', '9823456789', '11:00', '23:00'),
(3, 'Sushi World', 'Japanese', 4.7, 'Vijay Nagar, Indore', '9812345677', '12:00', '22:30'),
(4, 'Burger Planet', 'Fast Food', 4.0, 'Civil Lines, Jabalpur', '9876123456', '10:00', '22:00'),
(5, 'Healthy Bowl', 'Vegan', 4.6, '10 No. Market, Bhopal', '9865432109', '09:00', '21:00'),
(6, 'Chaat Chowk', 'Street Food', 4.3, 'TT Nagar, Bhopal', '9811111111', '11:00', '22:00'),
(7, 'Tandoor Tales', 'North Indian', 4.4, 'Indrapuri, Bhopal', '9822222222', '10:00', '22:30'),
(8, 'Pasta Point', 'Italian', 4.1, 'Vijay Nagar, Indore', '9833333333', '12:00', '23:00'),
(9, 'The Biryani House', 'Hyderabadi', 4.6, 'MP Nagar, Bhopal', '9844444444', '10:00', '23:00'),
(10, 'Café Mocha', 'Cafe', 4.5, 'Lake View Road, Bhopal', '9855555555', '08:00', '22:00');

-- ============================
-- MENU ITEMS (9)
-- ============================
insert into menu (menu_id, restaurant_id, item_name, price, is_available)
values
(1, 1, 'Paneer Butter Masala', 220.00, true),
(2, 1, 'Butter Naan', 50.00, true),
(3, 2, 'Cheese Burst Pizza', 350.00, true),
(4, 3, 'California Sushi Roll', 400.00, true),
(5, 4, 'Chicken Burger', 180.00, true),
(6, 5, 'Quinoa Salad', 250.00, true),
(7, 6, 'Pani Puri', 60.00, true),
(8, 7, 'Tandoori Chicken', 300.00, true),
(9, 8, 'White Sauce Pasta', 280.00, true);

-- ============================
-- RIDERS (10)
-- ============================
insert into riders (rider_id, name, phone, vehicle_number, status)
values
(1, 'Rohan Mehta', '9998887771', 'MP09AB1234', 'Available'),
(2, 'Deepak Sharma', '9998887772', 'MP20CD4321', 'On Delivery'),
(3, 'Karan Joshi', '9998887773', 'MP04EF5678', 'Available'),
(4, 'Ankit Yadav', '9998887774', 'MP05GH6789', 'Inactive'),
(5, 'Neha Tiwari', '9998887775', 'MP19IJ9876', 'Available'),
(6, 'Rajesh Verma', '9998887776', 'MP20KL6543', 'Available'),
(7, 'Sahil Khan', '9998887777', 'MP09MN7654', 'On Delivery'),
(8, 'Suman Sahu', '9998887778', 'MP19OP1234', 'Available'),
(9, 'Vivek Dubey', '9998887779', 'MP05QR2222', 'Available'),
(10, 'Pawan Kumar', '9998887780', 'MP09ST3333', 'Available');

-- ============================
-- ORDERS (25)
-- ============================
insert into orders (order_id, user_id, restaurant_id, rider_id, total_amount, order_status, created_at)
values
(1, 1, 1, 2, 270.00, 'Delivered', '2025-10-10 12:00:00'),
(2, 2, 2, 1, 470.00, 'Delivered', '2025-10-10 13:00:00'),
(3, 3, 3, 3, 400.00, 'Delivered', '2025-10-11 14:30:00'),
(4, 4, 4, 5, 270.00, 'Out for Delivery', '2025-10-11 15:20:00'),
(5, 5, 5, 6, 450.00, 'Delivered', '2025-10-12 11:45:00'),
(6, 6, 6, 7, 120.00, 'Cancelled', '2025-10-12 12:10:00'),
(7, 7, 7, 8, 300.00, 'Preparing', '2025-10-12 13:30:00'),
(8, 8, 8, 9, 280.00, 'Delivered', '2025-10-12 14:45:00'),
(9, 9, 9, 10, 320.00, 'Delivered', '2025-10-13 10:30:00'),
(10, 10, 10, 1, 180.00, 'Delivered', '2025-10-13 12:10:00'),
(11, 11, 2, 2, 350.00, 'Delivered', '2025-10-13 13:40:00'),
(12, 12, 3, 3, 400.00, 'Delivered', '2025-10-13 15:00:00'),
(13, 13, 4, 4, 270.00, 'Pending', '2025-10-14 10:30:00'),
(14, 14, 5, 5, 300.00, 'Delivered', '2025-10-14 11:00:00'),
(15, 15, 6, 6, 150.00, 'Delivered', '2025-10-14 12:20:00'),
(16, 16, 7, 7, 310.00, 'Delivered', '2025-10-14 13:10:00'),
(17, 17, 8, 8, 280.00, 'Delivered', '2025-10-15 14:20:00'),
(18, 18, 9, 9, 450.00, 'Delivered', '2025-10-15 15:10:00'),
(19, 19, 10, 10, 250.00, 'Delivered', '2025-10-15 16:00:00'),
(20, 20, 1, 1, 220.00, 'Delivered', '2025-10-16 10:00:00'),
(21, 3, 2, 2, 350.00, 'Delivered', '2025-10-16 11:00:00'),
(22, 4, 3, 3, 400.00, 'Preparing', '2025-10-16 12:00:00'),
(23, 5, 4, 4, 270.00, 'Out for Delivery', '2025-10-16 13:00:00'),
(24, 6, 5, 5, 300.00, 'Delivered', '2025-10-16 14:00:00'),
(25, 7, 6, 6, 120.00, 'Cancelled', '2025-10-16 15:00:00');

-- ============================
-- ORDER ITEMS (Matching Orders)
-- ============================
insert into order_items (order_item_id, order_id, menu_id, quantity, price)
values
(1, 1, 1, 1, 220.00), (2, 1, 2, 1, 50.00),
(3, 2, 3, 1, 350.00),
(4, 3, 4, 1, 400.00),
(5, 4, 5, 1, 180.00),
(6, 5, 6, 1, 250.00),
(7, 6, 7, 2, 120.00),
(8, 7, 8, 1, 300.00),
(9, 8, 9, 1, 280.00),
(10, 9, 1, 1, 220.00),
(11, 10, 5, 1, 180.00),
(12, 11, 3, 1, 350.00),
(13, 12, 4, 1, 400.00),
(14, 13, 5, 1, 180.00),
(15, 14, 6, 1, 250.00),
(16, 15, 7, 2, 120.00),
(17, 16, 8, 1, 300.00),
(18, 17, 9, 1, 280.00),
(19, 18, 1, 1, 220.00),
(20, 19, 2, 1, 50.00),
(21, 20, 1, 1, 220.00),
(22, 21, 3, 1, 350.00),
(23, 22, 4, 1, 400.00),
(24, 23, 5, 1, 180.00),
(25, 24, 6, 1, 250.00);

-- ============================
-- REVIEWS (20)
-- ============================
insert into reviews (review_id, user_id, restaurant_id, rating, comment)
values
(1, 1, 1, 4.8, 'Amazing Indian food, loved the paneer!'),
(2, 2, 2, 4.6, 'Crispy crust pizza, quick delivery!'),
(3, 3, 3, 4.4, 'Sushi was fresh and nicely packed.'),
(4, 4, 4, 3.8, 'Burger was okay, fries were soggy.'),
(5, 5, 5, 4.9, 'Super healthy and tasty salad.'),
(6, 6, 6, 4.2, 'Great taste, authentic chaat!'),
(7, 7, 7, 4.4, 'Perfectly grilled chicken.'),
(8, 8, 8, 4.1, 'Creamy pasta and on time delivery.'),
(9, 9, 9, 4.7, 'Best biryani in town!'),
(10, 10, 10, 4.5, 'Nice coffee and calm ambiance.'),
(11, 11, 1, 4.6, 'Loved the naan and gravy combo.'),
(12, 12, 2, 4.3, 'Cheesy pizza, but could be hotter.'),
(13, 13, 3, 4.8, 'Excellent presentation and taste.'),
(14, 14, 4, 3.9, 'Burger decent, could be better.'),
(15, 15, 5, 4.5, 'Delicious smoothie bowl!'),
(16, 16, 6, 4.2, 'Crispy and flavorful pani puri.'),
(17, 17, 7, 4.4, 'Tandoori chicken was well-cooked.'),
(18, 18, 8, 4.1, 'Good quality pasta.'),
(19, 19, 9, 4.8, 'Loved the spicy biryani.'),
(20, 20, 10, 4.6, 'Good coffee, nice ambiance.');

-- ============================
-- PAYMENTS (20)
-- ============================
insert into payment (payment_id, order_id, payment_method, payment_status, amount)
values
(1, 1, 'UPI', 'Completed', 270.00),
(2, 2, 'Credit Card', 'Completed', 470.00),
(3, 3, 'UPI', 'Completed', 400.00),
(4, 4, 'Cash on Delivery', 'Pending', 270.00),
(5, 5, 'Debit Card', 'Completed', 450.00),
(6, 6, 'UPI', 'Failed', 120.00),
(7, 7, 'Credit Card', 'Completed', 300.00),
(8, 8, 'UPI', 'Completed', 280.00),
(9, 9, 'UPI', 'Completed',200.00)

-- updating users
UPDATE users
SET name = 'Aarav Mehta',
    email = 'aarav.mehta@example.com',
    phone = '9123456789',
    address = 'Indore, Madhya Pradesh'
	email='aarav@123' WHERE user_id = 1;

-- updating menu available items
update menu set is_available='false' where menu_id in (1,3,5,7)

--Fetching all records of users table
select * from users;
--Fetching all records of restaurants table
select * from restaurants;
--Fetching all records of orders table
select * from orders;
--Fetching all records of order_items table
select * from order_items;
--Fetching all records of payment table
select * from payment;
--Fetching all records of reviews table
select * from reviews;
--Fetching all records of riders table
select * from riders;
--Fetching all records of menu table
select * from menu;


--Get all restaurants with rating > 4.5
select name,rating from restaurants where rating>4.5;

--Get all available menu items
select * from menu where is_available='true';

--Orders sorted by total amount greater then 400 and descending order
select * from payment where amount>400 order by amount desc;

-- find total orders by payment status
select payment_status,count(*) from payment group by payment_status

-- find details of users with failed and pending payment
select * from users as u inner join orders as o on u.user_id=o.user_id where 
order_id in (select order_id from payment where payment_status in ('Pending','Failed'))

-- Number of orders per restaurant
SELECT r.restaurant_id,name,address,count(*) from orders as o inner join restaurants as r on r.restaurant_id=o.restaurant_id group by r.restaurant_id,name,address order by count(*) desc;

--Restaurants by city
select split_part(address,',',2) as city,count(*) from restaurants group by city

-- Total revenue per restaurant
SELECT r.restaurant_id,name,sum(total_amount) from orders as o inner join restaurants as r on r.restaurant_id=o.restaurant_id group by r.restaurant_id,name order by sum(total_amount) desc;

-- Average rating for each restaurant
select restaurant_id,name,round(avg(rating),2) from restaurants group by restaurant_id,name;

-- Total revenue per restaurant for delivered orders only
select restaurant_id,sum(total_amount) from orders where order_status='Delivered' group by restaurant_id order by sum(total_amount) desc;

-- Full customer order summary
select u.name as user, r.name as restaurant, sum(oi.price*oi.quantity) as total_spent from orders o
join users u on o.user_id = u.user_id join restaurants r on o.restaurant_id = r.restaurant_id
join order_items oi on o.order_id = oi.order_id group by u.name, r.name;

-- Find restaurants with highest average rating
select name,round(rating,2) from restaurants where rating=
(select max(rating) from restaurants);

--Reviews with user and restaurant names
select rv.review_id, u.name as user_name, r.name as restaurant_name, rv.rating, rv.comment
from reviews rv join users u on rv.user_id = u.user_id join restaurants r on rv.restaurant_id = r.restaurant_id;

--User details who spent the most
select * from users where user_id in
(select user_id from orders group by user_id order by sum(total_amount) desc limit 1
)

--Rank restaurants by revenue
select restaurant_id,sum(total_amount),row_number() over(order by sum(total_amount) desc) 
as revenue_rank from orders group by restaurant_id

--Users who ordered from multiple restaurants
select u.user_id,name from orders as o join users as u on o.user_id=u.user_id
group by u.user_id,name having count(restaurant_id)>1


