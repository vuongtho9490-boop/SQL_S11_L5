create database TrangThaiDonHang;
use TrangThaiDonHang;
create table orders(
order_id int primary key auto_increment,
customer_name varchar(100),
total_amount decimal(10,2),
order_date datetime default current_timestamp,
status varchar(50)
);
create table order_logs(
log_id int primary key auto_increment,
order_id int not null,
old_status varchar(50),
new_status varchar(50),
log_date datetime default current_timestamp,
foreign key (order_id) references orders(order_id)
);
delimiter //
create trigger after_order_status_update
after update on orders
for each row
begin
if old.status <> new.status then
insert into order_logs(order_id,old_status,new_status)
values (old.order_id,old.status,new.status);
end if ;
end //
delimiter ;
insert into orders(customer_name,total_amount,status) values
('Nguyen Van A', 500000.00, 'Pending');
update orders set status = 'shipping' where order_id = 1;
update orders set customer_name = 'nguyen thi b' where order_id= 1;
select*from orders;
select*from order_logs;