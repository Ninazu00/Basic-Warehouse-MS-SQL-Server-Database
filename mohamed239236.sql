create table customer
(
Fname varchar(20),
Minit varchar(20),
Lname varchar(20),
Customer_id INT IDENTITY(1,1),
email varchar(30),
Billing_address_street varchar(20),
Billing_address_zip varchar(20),
Billing_address_city varchar(20),
Billing_address_state varchar(20),
Billing_address_country varchar(20),
Shipping_address_street varchar(20),
Shipping_address_zip varchar(20),
Shipping_address_city varchar(20),
Shipping_address_state varchar(20),
Shipping_address_country varchar(20),
Date_joined date,
CONSTRAINT customer_pk
Primary key (Customer_id)
);

create table customer_phone_number
(
Customer_id INT,
phone_number varchar(30)
CONSTRAINT customer_phone_number_pk
Primary key (phone_number),
CONSTRAINT customer_phone_number_customer_fk
foreign key (Customer_id) references customer(Customer_id) ON DELETE CASCADE
);

create table _order
(
	Order_id INT IDENTITY(1,1),
	Shipping_address_street varchar(20),
	Shipping_address_zip varchar(20),
	Shipping_address_city varchar(20),
	Shipping_address_state varchar(20),
	Shipping_address_country varchar(20),
	Order_status varchar(20),
	placed_date date,
	delivered_date date,
	Customer_id INT,
	CONSTRAINT order_pk
	Primary key (Order_id),
	CONSTRAINT customer_order_fk
	foreign key (Customer_id) references customer(Customer_id) ON DELETE SET NULL
);

create table _transaction
(
	Transaction_id INT IDENTITY(1,1),
	bank_reference varchar(30),
	transaction_date date,
	transaction_value INT,
	transaction_status varchar(20),
	method varchar(20),
	CONSTRAINT transaction_pk
	Primary key (Transaction_id)
);

create table sale
(
	Transaction_id INT,
	Order_id INT,
	CONSTRAINT sale_pk
	Primary key (Transaction_id),
	CONSTRAINT sale_transaction_fk
	foreign key (Transaction_id) references _transaction(Transaction_id),
);

alter table sale
add CONSTRAINT sale_order_fk foreign key (Order_id) references _order(Order_id) ON DELETE CASCADE;
GO

create trigger sale_deleted_delete_transaction
on sale
after delete
as
begin
delete from _transaction
where Transaction_id IN (select Transaction_id from deleted);
end;

GO
insert into customer (Fname, Minit, Lname, email, Billing_address_street, Billing_address_zip, Billing_address_city, Billing_address_state, Billing_address_country, Shipping_address_street, Shipping_address_zip, Shipping_address_city, Shipping_address_state, Shipping_address_country, Date_joined)
values
('John', 'A', 'Doe', 'john.doe@email.com', '123 Main St', '12345', 'Springfield', 'IL', 'USA', '456 Oak St', '12345', 'Springfield', 'IL', 'USA', '2023-01-01'),
('Jane', 'B', 'Smith', 'jane.smith@email.com', '789 Elm St', '23456', 'Shelbyville', 'KY', 'USA', '123 Maple St', '23456', 'Shelbyville', 'KY', 'USA', '2023-02-01'),
('Tom', 'C', 'Johnson', 'tom.johnson@email.com', '321 Pine St', '34567', 'Cedar Rapids', 'IA', 'USA', '654 Birch St', '34567', 'Cedar Rapids', 'IA', 'USA', '2023-03-01'),
('Alice', 'D', 'Williams', 'alice.williams@email.com', '111 Willow St', '45678', 'Decatur', 'IL', 'USA', '222 Cedar St', '45678', 'Decatur', 'IL', 'USA', '2023-04-01'),
('Bob', 'E', 'Brown', 'bob.brown@email.com', '444 Birch St', '56789', 'Bloomington', 'IN', 'USA', '333 Oak St', '56789', 'Bloomington', 'IN', 'USA', '2023-05-01'),
('Charlie', 'F', 'Davis', 'charlie.davis@email.com', '555 Oak St', '67890', 'Champaign', 'IL', 'USA', '777 Pine St', '67890', 'Champaign', 'IL', 'USA', '2023-06-01'),
('Deborah', 'G', 'Martinez', 'deborah.martinez@email.com', '666 Pine St', '78901', 'Peoria', 'IL', 'USA', '888 Birch St', '78901', 'Peoria', 'IL', 'USA', '2023-07-01'),
('Edward', 'H', 'Garcia', 'edward.garcia@email.com', '777 Cedar St', '89012', 'Normal', 'IL', 'USA', '999 Oak St', '89012', 'Normal', 'IL', 'USA', '2023-08-01'),
('Fay', 'I', 'Hernandez', 'fay.hernandez@email.com', '888 Elm St', '90123', 'Urbana', 'IL', 'USA', '111 Pine St', '90123', 'Urbana', 'IL', 'USA', '2023-09-01'),
('George', 'J', 'Lopez', 'george.lopez@email.com', '999 Birch St', '01234', 'Champaign', 'IL', 'USA', '222 Oak St', '01234', 'Champaign', 'IL', 'USA', '2023-10-01');

insert into customer_phone_number (Customer_id, phone_number)
values
(1, 5551234567),
(1, 5751244523),
(2, 5552345678),
(3, 5553456789),
(4, 5554567890),
(5, 5555678901),
(6, 5556789012),
(7, 5557890123),
(8, 5558901234),
(9, 5559012345),
(10, 5550123456);

insert into _order (Shipping_address_street, Shipping_address_zip, Shipping_address_city, Shipping_address_state, Shipping_address_country, Order_status, placed_date, delivered_date, Customer_id)
values
('123 Main St', '12345', 'Springfield', 'IL', 'USA', 'Shipped', '2023-01-01', '2023-01-05', 1),
('789 Elm St', '23456', 'Shelbyville', 'KY', 'USA', 'Pending', '2023-02-02', NULL, 1),
('321 Pine St', '34567', 'Cedar Rapids', 'IA', 'USA', 'Delivered', '2023-03-03', '2023-03-10', 3),
('111 Willow St', '45678', 'Decatur', 'IL', 'USA', 'Cancelled', '2023-04-04', '2023-04-08', 4),
('444 Birch St', '56789', 'Bloomington', 'IN', 'USA', 'Delivered', '2023-05-05', NULL, 3),
('555 Oak St', '67890', 'Champaign', 'IL', 'USA', 'Shipped', '2023-06-06', '2023-06-09', 3),
('666 Pine St', '78901', 'Peoria', 'IL', 'USA', 'Delivered', '2023-07-07', '2023-07-12', 7),
('777 Cedar St', '89012', 'Normal', 'IL', 'USA', 'Pending', '2023-08-08', NULL, 8),
('888 Elm St', '90123', 'Urbana', 'IL', 'USA', 'Shipped', '2023-09-09', '2023-09-13', 9),
('999 Birch St', '01234', 'Champaign', 'IL', 'USA', 'Delivered', '2023-10-10', '2023-10-15', 9),
('123 Oak St', '23456', 'Peoria', 'IL', 'USA', 'Shipped', '2023-11-01', '2023-11-05', 1),
('234 Maple St', '34567', 'Champaign', 'IL', 'USA', 'Pending', '2023-11-02', NULL, 1),
('345 Pine St', '45678', 'Bloomington', 'IN', 'USA', 'Shipped', '2023-11-03', '2023-11-07', 3),
('456 Birch St', '56789', 'Normal', 'IL', 'USA', 'Cancelled', '2023-11-04', NULL, 4),
('567 Cedar St', '67890', 'Shelbyville', 'KY', 'USA', 'Delivered', '2023-11-05', '2023-11-10', 5),
('678 Willow St', '78901', 'Decatur', 'IL', 'USA', 'Shipped', '2023-11-06', '2023-11-09', 10),
('789 Oak St', '89012', 'Champaign', 'IL', 'USA', 'Pending', '2023-11-07', NULL, 7),
('890 Maple St', '90123', 'Peoria', 'IL', 'USA', 'Shipped', '2023-11-08', '2023-11-12', 10),
('901 Birch St', '01234', 'Bloomington', 'IN', 'USA', 'Delivered', '2023-11-09', '2023-11-13', 9),
('123 Pine St', '12345', 'Springfield', 'IL', 'USA', 'Pending', '2023-11-10', NULL, 10);

insert into _transaction (bank_reference, transaction_date, transaction_value, transaction_status, method)
values
('TRX001', '2023-01-02', 10, 'Completed', 'Credit Card'),
('TRX002', '2023-02-02', 12, 'Pending', 'PayPal'),
('TRX003', '2023-03-04', 250, 'Completed', 'Bank Transfer'),
('TRX004', '2023-04-05', 100, 'Failed', 'Credit Card'),
('TRX005', '2023-05-06', 120, 'Completed', 'PayPal'),
('TRX006', '2023-06-07', 180, 'Pending', 'Credit Card'),
('TRX007', '2023-07-08', 90, 'Completed', 'Bank Transfer'),
('TRX008', '2023-08-09', 130, 'Pending', 'Credit Card'),
('TRX009', '2023-09-10', 170, 'Completed', 'PayPal'),
('TRX010', '2023-10-11', 155, 'Completed', 'Bank Transfer'),
('TRX011', '2023-11-01', 141, 'Shipped', 'Credit Card'),
('TRX012', '2023-11-02', 222, 'Pending', 'PayPal'),
('TRX013', '2023-11-03', 217, 'Completed', 'Bank Transfer'),
('TRX014', '2023-11-04', 80, 'Failed', 'Credit Card'),
('TRX015', '2023-11-05', 171, 'Completed', 'PayPal'),
('TRX016', '2023-11-06', 122, 'Pending', 'Credit Card'),
('TRX017', '2023-11-07', 132, 'Completed', 'Bank Transfer'),
('TRX018', '2023-11-08', 2422, 'Pending', 'Credit Card'),
('TRX019', '2023-11-09', 2540, 'Completed', 'PayPal'),
('TRX020', '2023-11-10', 3000, 'Completed', 'Bank Transfer');

insert into sale (Transaction_id, Order_id)
values
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20);

-- This query returns a list of all customers and how many orders they have
Select a.Customer_id AS 'ID',a.Fname + ' ' + a.Minit + ' ' + a.Lname AS 'Customer Name', Date_joined AS 'Date Joined',count(b.Order_id) AS 'Order Count'
from customer a
left join _order b on a.customer_id = b.customer_id
group by a.Customer_id,a.Fname,a.Minit,a.Lname, Date_joined;

-- This query returns a customer's pending orders based on their First and Last name
Select Order_id AS 'Order ID', Shipping_address_street + ', ' + Shipping_address_city + ', ' + Shipping_address_state + ', ' + Shipping_address_zip + ', ' + Shipping_address_country AS ' Shipping Address', Order_status AS 'Status', placed_date AS 'Order Date' 
from _order
where Customer_id IN (select customer.Customer_id
						from customer
						where Fname = 'John' AND Lname = 'Doe'
						)
AND Order_status = 'Pending';

-- This query calculates the average sale value by cities
Select Shipping_address_city AS 'City', 
       avg(t.transaction_value) AS 'Average Transaction Value'
from _order
join sale ON _order.Order_id = sale.Order_id
JOIN (
    select Transaction_id, transaction_value
    from _transaction
) t on sale.Transaction_id = t.Transaction_id
group by Shipping_address_city;

-- This query calculates the taxes to be paid in a given quarter
Select Sum(transaction_value)*0.15 AS 'Taxes'
from _transaction
where transaction_date>='2023-8-1' AND transaction_date<'2024-1-1' AND transaction_status = 'Completed';

--This query returns all orders with failed transaction for a given customer
Select _order.Order_id AS 'Order ID', Shipping_address_street + ', ' + Shipping_address_city + ', ' + Shipping_address_state + ', ' + Shipping_address_zip + ', ' + Shipping_address_country AS ' Shipping Address', Order_status AS 'Status', placed_date AS 'Order Date',transaction_status AS 'Transaction Status.',method As 'Transaction Method', transaction_date As 'Transaction Date'
from _order join sale on _order.Order_id = sale.Order_id join _transaction on sale.Transaction_id = _transaction.Transaction_id
where Customer_id = 4 AND transaction_status = 'Failed';