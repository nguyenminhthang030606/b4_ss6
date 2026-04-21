drop database if exists hotel_awards;
create database hotel_awards;
use hotel_awards;

create table hotels (
    hotel_id int auto_increment primary key,
    hotel_name varchar(100) not null
);

create table booking (
    booking_id int auto_increment primary key,
    hotel_id int not null,
    total_price decimal(18,2) not null,
    status varchar(50) not null,
    foreign key (hotel_id) references hotels(hotel_id)
);

insert into hotels (hotel_name) values
('Khách sạn Hoa Sen'),
('Khách sạn Biển Xanh'),
('Khách sạn Núi Rừng');

insert into booking (hotel_id, total_price, status) values
(1, 4000000, 'COMPLETED'),
(1, 5000000, 'COMPLETED'),
(1, 3500000, 'COMPLETED'),
(1, 6000000, 'COMPLETED'),
(1, 4500000, 'COMPLETED'),
(2, 2000000, 'COMPLETED'),
(2, 2500000, 'COMPLETED'),
(2, 1800000, 'CANCELLED'),
(3, 1000000, 'COMPLETED'),
(3, 1200000, 'COMPLETED');
select 
    b.hotel_id,
    h.hotel_name,
    count(*) as total_completed_orders,
    avg(b.total_price) as avg_revenue_per_order
from booking b
join hotels h on h.hotel_id = b.hotel_id
where b.status = 'completed'
group by b.hotel_id, h.hotel_name
having count(*) >= 50
   and avg(b.total_price) > 3000000;
