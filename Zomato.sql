create database Zomato;
use Zomato;
create table Customer (Cust_id integer auto_increment primary key, Name varchar(30), Email varchar(50),Phone bigint,Address varchar(30));
create table Restaurant(Rest_id int auto_increment primary key, Rest_name varchar(20), Location varchar(20), Rating decimal(2,1));
create table Menu(Menu_id int auto_increment primary key, Rest_id int, foreign key (Rest_id) references Restaurant(Rest_id) on update cascade on delete cascade, Item_name varchar(30), Price mediumint, Stock int, Product bigint);
create table Orders (Order_id int auto_increment primary key, Cust_id integer, foreign key (Cust_id) references Customer(Cust_id) on update cascade on delete cascade, Rest_id int, foreign key (Rest_id) references Restaurant(Rest_id) on update cascade on delete cascade, Order_date date, Total_amount bigint);
create table Order_details(Order_detail_id int auto_increment primary key, Order_id int, foreign key (Order_id) references Orders(Order_id), Menu_id int, foreign key (Menu_id) references Menu(Menu_id), Quantity int, Price int);
create table Gig(Gig_id int auto_increment primary key, Gig_name varchar(20), Contact bigint, Email varchar(40), Address varchar(30));
create table Delivery(Delivery_id int auto_increment primary key, Order_id int, foreign key (Order_id) references Orders(Order_id), Delivery_boy_id int, foreign key (Delivery_boy_id) references Gig(Gig_id),Status varchar(30));
create table Payment(Payment_id int auto_increment primary key, Order_id int,foreign key (Order_id) references Orders(Order_id), Amount bigint, Payment_date date,Payment_Status varchar(20),Payment_Mode varchar(20));


delimiter //
create trigger Stock_trigger
after insert on Order_details
for each row
begin
update Menu set Stock = Stock - new.Quantity where Menu_id = new.Menu_id;
update Menu set Product = Price * Stock where Menu_id = new.Menu_id;
end //
delimiter ;




select * from customer;
select * from Restaurant;
select * from Menu;
select * from Orders;
select * from Order_details;
select * from Gig;
select * from Delivery;
select * from Payment;


INSERT INTO Customer (Name, Email, Phone, Address)
VALUES
("PENELOPE","MARY.SMITH@sakilacustomer.org",9876543210,"Alberta"),
("NICK","PATRICIA.JOHNSON@sakilacustomer.org",8765432109,"QLD"),
("ED","LINDA.WILLIAMS@sakilacustomer.org",7654321098,"Alberta"),
("JENNIFER","BARBARA.JONES@sakilacustomer.org",6543210987,"QLD"),
("JOHNNY","ELIZABETH.BROWN@sakilacustomer.org",5432109876,"Nagasaki"),
("BETTE","JENNIFER.DAVIS@sakilacustomer.org",4321098765,"California"),
("GRACE","MARIA.MILLER@sakilacustomer.org",3210987654,"Attika"),
("MATTHEW","SUSAN.WILSON@sakilacustomer.org",2109876543,"Mandalay"),
("JOE","MARGARET.MOORE@sakilacustomer.org",1098765432,"Nantou"),
("CHRISTIAN","DOROTHY.TAYLOR@sakilacustomer.org",9988776655,"Texas"),
("ZERO","LISA.ANDERSON@sakilacustomer.org",8899776655,"Central Serbia"),
("KARL","NANCY.THOMAS@sakilacustomer.org",7788996655,"Hamilton"),
("UMA","KAREN.JACKSON@sakilacustomer.org",6677885544,"Masqat"),
("VIVIEN","BETTY.WHITE@sakilacustomer.org",5566774433,"Esfahan"),
("CUBA","HELEN.HARRIS@sakilacustomer.org",4455663322,"Kanagawa"),
("FRED","SANDRA.MARTIN@sakilacustomer.org",3344552211,"Haryana"),
("HELEN","DONNA.THOMPSON@sakilacustomer.org",2233441100,"Osmaniye"),
("DAN","CAROL.GARCIA@sakilacustomer.org",1122334455,"California"),
("BOB","RUTH.MARTINEZ@sakilacustomer.org",2233445566,"Madhya Pradesh"),
("LUCILLE","SHARON.ROBINSON@sakilacustomer.org",3344556677,"England"),
("KIRSTEN","MICHELLE.CLARK@sakilacustomer.org",4455667788,"Kalmykia"),
("ELVIS","LAURA.RODRIGUEZ@sakilacustomer.org",5566778899,"Kaduna"),
("SANDRA","SARAH.LEWIS@sakilacustomer.org",6677889900,"Northern Cape"),
("CAMERON","KIMBERLY.LEE@sakilacustomer.org",7788990011,"Nothwest Border Prov"),
("KEVIN","DEBORAH.WALKER@sakilacustomer.org",8899001122,"Dhaka");
select * from customer;

insert into Restaurant(Rest_name,Location,Rating)
values("A","Jaipur",4.5),("B","Jaipur",4),("C","Jodhpur",4.3),("D","Delhi",4.7),("E","Bengluru",5);
select * from Restaurant;

INSERT INTO Menu (Rest_id,Item_name, Price, Stock)
VALUES("1","Margherita Pizza",1000,110),
("2","Pepperoni Pizza",500, 85),
("3","Garlic Bread",100, 97),
("4","Veggie Burger",200, 80),
("5","Chocolate Shake",500, 80),
("3","Paneer Butter Masala",100, 50),
("5","Paneer Butter Masala",500, 80),
("5","Chocolate Bar",500,50);
update Menu set Product = Price * Stock;
select * from Menu;

INSERT INTO Orders (Cust_id,Rest_id, Order_date, Total_Amount) 
VALUES(1,2, '2025-09-01',1000),
(1,1, '2025-09-06',1000),
(1,3, '2025-09-10',400),
(1,5, '2025-09-12',300),
(2,2, '2025-09-01',500),
(2,1, '2025-09-06',5000),
(2,4, '2025-09-08',1600),
(2,1, '2025-09-10',4000),
(3,5, '2025-09-02',2000),
(4,2, '2025-09-02',500),
(5,3, '2025-09-03',600),
(5,1, '2025-09-11',3000),
(5,1, '2025-09-13',7000),
(6,5, '2025-09-03',100),
(7,4, '2025-09-04',1000),
(8,4, '2025-09-04',1600),
(17,1, '2025-09-05',1000),
(10,5, '2025-09-05',200),
(11,1, '2025-09-02',1000),
(12,2, '2025-09-03',500),
(15,5, '2025-09-03',300),
(17,1, '2025-09-04',8000),
(20,4, '2025-09-04',600),
(17,1, '2025-09-03',9000),
(17,2, '2025-09-11',500);
select * from Orders;

insert into Order_details(order_id,Menu_id,Quantity,Price)
values(1,2,2,1000),
(2,1,1,1000),
(3,3,4,400),
(4,5,3,300),
(5,2,1,500),
(6,1,5,5000),
(7,4,8,1600),
(8,1,4,4000),
(9,5,20,2000),
(10,2,1,500),
(11,3,6,600),
(12,1,3,3000),
(13,1,7,7000),
(14,5,1,100),
(15,4,5,1000),
(16,4,8,1600),
(17,1,1,1000),
(18,5,2,200),
(19,1,1,1000),
(20,2,1,500),
(21,5,3,300),
(22,1,8,8000),
(23,4,3,600),
(24,1,9,9000),
(25,2,1,500);
select * from Order_details;

insert into Gig (Gig_name,Email,Contact,Address)
values("KIRSTEN","MICHELLE.CLARK@sakilacustomer.org",4455667788,"Kalmykia"),
("ELVIS","LAURA.RODRIGUEZ@sakilacustomer.org",5566778899,"Kaduna"),
("SANDRA","SARAH.LEWIS@sakilacustomer.org",6677889900,"Northern Cape"),
("CAMERON","KIMBERLY.LEE@sakilacustomer.org",7788990011,"Nothwest Border Prov"),
("KEVIN","DEBORAH.WALKER@sakilacustomer.org",8899001122,"Dhaka");
select * from Gig;

insert into Delivery (Order_id,Delivery_boy_id,Status)
values(1,1,"Delivered"),
(2,2,"Delivered"),
(3,3,"Delivered"),
(4,4,"Delivered"),
(5,5,"Delivered"),
(6,1,"Delivered"),
(7,2,"Delivered"),
(8,3,"Delivered"),
(9,4,"Delivered"),
(10,5,"Delivered"),
(11,1,"Delivered"),
(12,2,"Delivered"),
(13,3,"Delivered"),
(14,4,"Delivered"),
(15,5,"Delivered"),
(16,1,"Delivered"),
(17,2,"Delivered"),
(18,3,"Delivered"),
(19,4,"Delivered"),
(20,5,"Delivered"),
(21,1,"Delivered"),
(22,2,"Delivered"),
(23,3,"Delivered"),
(24,4,"Delivered"),
(25,5,"Delivered");
select * from Delivery;

insert into Payment (order_id,Payment_date,Payment_mode,Amount,Payment_Status)
values(1,'2025-09-01','Card',1000,"Paid"),
(2,'2025-09-06','UPI',1000,"Paid"),
(3,'2025-09-01','Cash',400,"Paid"),
(4,'2025-09-06','Card',300,"Paid"),
(5,'2025-09-01','UPI',500,"Paid"),
(6,'2025-09-06','Cash',5000,"Unpaid"),
(7,'2025-09-01','Card',1600,"Paid"),
(8,'2025-09-06','UPI',4000,"Paid"),
(9,'2025-09-01','Cash',2000,"Paid"),
(10,'2025-09-06','Card',500,"Paid"),
(11,'2025-09-01','UPI',600,"Paid"),
(12,'2025-09-06','Cash',3000,"Unpaid"),
(13,'2025-09-01','Card',7000,"Paid"),
(14,'2025-09-06','UPI',100,"Paid"),
(15,'2025-09-01','Cash',1000,"Paid"),
(16,'2025-09-06','Card',1600,"Unpaid"),
(17,'2025-09-01','UPI',1000,"Paid"),
(18,'2025-09-06','Cash',200,"Paid"),
(19,'2025-09-01','Card',1000,"Paid"),
(20,'2025-09-06','UPI',500,"Paid"),
(21,'2025-09-01','Cash',300,"Unpaid"),
(22,'2025-09-06','Card',8000,"Paid"),
(23,'2025-09-01','UPI',600,"Paid"),
(24,'2025-09-06','Cash',9000,"Paid"),
(25,'2025-09-01','Card',500,"Paid");
select * from Payment;

select * from customer;
select * from Restaurant;
select * from Menu;
select * from Orders;
select * from Order_details;
select * from Gig;
select * from Delivery;
select * from Payment;




