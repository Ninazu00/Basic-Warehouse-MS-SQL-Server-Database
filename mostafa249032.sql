create database mostafa249032;

create table Supplier (
    Supplier_id int not null,
    Company_name varchar(100) not null,
    Region_served varchar(100),
    Email varchar(100) not null,
    Phone_num varchar(100),
    constraint Supplier_pk primary key (Supplier_id)
);

create table Address (
    Address_id int not null,
    Supplier_id int not null,
    Street varchar(100) not null,
    City varchar(100) not null,
    Country varchar(100) not null,
    constraint Address_pk primary key (Address_id),
    constraint Address_supplier_fk foreign key (Supplier_id) references Supplier(Supplier_id)
);

create table Supplier_Rating (
    Rating_id int not null,
    Supplier_id int not null,
    Reviewer_rating int,
    Reviewer_text varchar(100),
    Review_date date not null,
    constraint Supplier_Rating_pk primary key (Rating_id),
    constraint Supplier_rating_fk foreign key (Supplier_id) references Supplier(Supplier_id)
);

create table Shipment (
    Shipment_id int not null,
    Import_license varchar(100),
    Status varchar(100) not null,
    Tracking_number varchar(100),
    Shipment_placed date not null,
    Shipment_arrived date,
    Shipment_shipped date,
    constraint Shipment_pk primary key (Shipment_id)
);

create table Carrier (
    Carrier_id int not null,
    Shipment_id int not null,
    Name varchar(100) not null,
    Telephone_number varchar(100),
    constraint Carrier_pk primary key (Carrier_id),
    constraint Carrier_shipment_fk foreign key (Shipment_id) references Shipment(Shipment_id)
);

create table Brand (
    Brand_id int not null,
    Brand_name varchar(100) not null,
    constraint Brand_pk primary key (Brand_id)
);

create table Shelf_Location (
    Location_id int not null,
    Location varchar(100) not null,
    constraint Shelf_Location_pk primary key (Location_id)
);

create table Product (
    Product_id int not null,
    Product_name varchar(100) not null,
    Price int not null,
    Quantity_in_stock int not null,
    Quantity_on_order int not null,
    Description varchar(100),
    Category varchar(100),
    Brand_id int not null,
    Shelf_location_id int not null,
    constraint Product_pk primary key (Product_id),
    constraint Product_brand_fk foreign key (Brand_id) references Brand(Brand_id),
    constraint Product_shelf_location_fk foreign key (Shelf_location_id) references Shelf_Location(Location_id)
);

create table Listing (
    Listing_id int not null,
    Product_id int not null,
    Product_name varchar(100) not null,
    Price int not null,
    Discount int,
    Return_policy varchar(100),
    Condition_type varchar(100),
    Condition_notes varchar(100),
    Description varchar(100),
    Status varchar(100) not null,
    Seller_id int not null,
    Brand_id int not null,
    constraint Listing_pk primary key (Listing_id),
    constraint Listing_product_fk foreign key (Product_id) references Product(Product_id),
    constraint Listing_supplier_fk foreign key (Seller_id) references Supplier(Supplier_id),
    constraint Listing_brand_fk foreign key (Brand_id) references Brand(Brand_id)
);

create table Review (
    Review_id int not null,
    Listing_id int not null,
    Reviewer_name varchar(100) not null,
    Reviewer_rating int not null,
    Reviewer_text varchar(100),
    Review_date date not null,
    constraint Review_pk primary key (Review_id),
    constraint Review_listing_fk foreign key (Listing_id) references Listing(Listing_id)
);

ALTER table Supplier
add Contact_name varchar(100) not null;

ALTER table Supplier
drop column Contact_name;


insert into Supplier (Supplier_id, Company_name, Region_served, Email, Phone_num) 
values (1, 'Telecom Egypt', 'Egypt', 'info@telecomegypt.com', '01012345678');

insert into Supplier (Supplier_id, Company_name, Region_served, Email, Phone_num) 
values (2, 'Elsewedy Electric', 'Egypt, Africa', 'contact@elsewedy.com', '01023456789');

insert into Supplier (Supplier_id, Company_name, Region_served, Email, Phone_num) 
values (3, 'Aramex', 'Egypt, GCC Countries', 'customer.service@aramex.com', '01034567890');

insert into Supplier (Supplier_id, Company_name, Region_served, Email, Phone_num) 
values (4, 'Middle East Investments', 'Egypt, Middle East', 'info@meinvest.com', '01045678901');

insert into Supplier (Supplier_id, Company_name, Region_served, Email, Phone_num) 
values (5, 'PepsiCo', 'Global', 'contact@pepsico.com', '01056789012');

insert into Supplier (Supplier_id, Company_name, Region_served, Email, Phone_num) 
values (6, 'Coca-Cola', 'Global', 'support@coca-cola.com', '01067890123');

insert into Supplier (Supplier_id, Company_name, Region_served, Email, Phone_num) 
values (7, 'Nestlé', 'Global', 'contact@nestle.com', '01078901234');


insert into Address (Address_id, Supplier_id, Street, City, Country)
values (1, 1, '123 Nile St.', 'Cairo', 'Egypt');

insert into Address (Address_id, Supplier_id, Street, City, Country)
values (2, 2, '456 Industrial Rd.', 'Cairo', 'Egypt');

insert into Address (Address_id, Supplier_id, Street, City, Country)
values (3, 3, '789 Logistics Blvd.', 'Dubai', 'UAE');

insert into Address (Address_id, Supplier_id, Street, City, Country)
values (4, 4, '101 Middle East Ave.', 'Beirut', 'Lebanon');

insert into Address (Address_id, Supplier_id, Street, City, Country)
values (5, 5, '202 Pepsi St.', 'New York', 'USA');

insert into Address (Address_id, Supplier_id, Street, City, Country)
values (6, 6, '303 Coca-Cola Dr.', 'Atlanta', 'USA');

insert into Address (Address_id, Supplier_id, Street, City, Country)
values (7, 7, '404 Nestlé Rd.', 'Vevey', 'Switzerland');


insert into Supplier_Rating (Rating_id, Supplier_id, Reviewer_rating, Reviewer_text, Review_date)
values (1, 1, 5, 'Excellent service', '2024-01-15');

insert into Supplier_Rating (Rating_id, Supplier_id, Reviewer_rating, Reviewer_text, Review_date)
values (2, 2, 4, 'Good quality products', '2024-02-20');

insert into Supplier_Rating (Rating_id, Supplier_id, Reviewer_rating, Reviewer_text, Review_date)
values (3, 3, 4, 'Fast delivery', '2024-03-10');

insert into Supplier_Rating (Rating_id, Supplier_id, Reviewer_rating, Reviewer_text, Review_date)
values (4, 4, 5, 'Highly reliable', '2024-04-05');

insert into Supplier_Rating (Rating_id, Supplier_id, Reviewer_rating, Reviewer_text, Review_date)
values (5, 5, 3, 'Price is a bit high', '2024-05-01');

insert into Supplier_Rating (Rating_id, Supplier_id, Reviewer_rating, Reviewer_text, Review_date)
values (6, 6, 5, 'Best global brand', '2024-06-15');

insert into Supplier_Rating (Rating_id, Supplier_id, Reviewer_rating, Reviewer_text, Review_date)
values (7, 7, 4, 'Great product variety', '2024-07-10');


insert into Supplier_Rating (Rating_id, Supplier_id, Reviewer_rating, Reviewer_text, Review_date)
values (8, 1, 5, 'Excellent service', '2024-01-15');

insert into Supplier_Rating (Rating_id, Supplier_id, Reviewer_rating, Reviewer_text, Review_date)
values (9, 2, 4, 'Good quality products', '2024-02-20');

insert into Supplier_Rating (Rating_id, Supplier_id, Reviewer_rating, Reviewer_text, Review_date)
values (10, 3, 4, 'Fast delivery', '2024-03-10');

insert into Supplier_Rating (Rating_id, Supplier_id, Reviewer_rating, Reviewer_text, Review_date)
values (11, 4, 5, 'Highly reliable', '2024-04-05');

insert into Supplier_Rating (Rating_id, Supplier_id, Reviewer_rating, Reviewer_text, Review_date)
values (12, 5, 3, 'Price is a bit high', '2024-05-01');

insert into Supplier_Rating (Rating_id, Supplier_id, Reviewer_rating, Reviewer_text, Review_date)
values (13, 6, 5, 'Best global brand', '2024-06-15');

insert into Supplier_Rating (Rating_id, Supplier_id, Reviewer_rating, Reviewer_text, Review_date)
values (14, 7, 4, 'Great product variety', '2024-07-10');


insert into Shipment (Shipment_id, Import_license, Status, Tracking_number, Shipment_placed, Shipment_arrived, Shipment_shipped)
values (1, 'IMPL12345', 'Shipped', 'TN12345', '2024-01-10', '2024-01-12', '2024-01-14');

insert into Shipment (Shipment_id, Import_license, Status, Tracking_number, Shipment_placed, Shipment_arrived, Shipment_shipped)
values (2, 'IMPL12346', 'Delivered', 'TN12346', '2024-02-05', '2024-02-07', '2024-02-09');

insert into Shipment (Shipment_id, Import_license, Status, Tracking_number, Shipment_placed, Shipment_arrived, Shipment_shipped)
values (3, 'IMPL12347', 'Pending', 'TN12347', '2024-03-01', null, null);

insert into Shipment (Shipment_id, Import_license, Status, Tracking_number, Shipment_placed, Shipment_arrived, Shipment_shipped)
values (4, 'IMPL12348', 'Shipped', 'TN12348', '2024-04-01', '2024-04-03', '2024-04-05');

insert into Shipment (Shipment_id, Import_license, Status, Tracking_number, Shipment_placed, Shipment_arrived, Shipment_shipped)
values (5, 'IMPL12349', 'Delivered', 'TN12349', '2024-05-01', '2024-05-03', '2024-05-05');

insert into Shipment (Shipment_id, Import_license, Status, Tracking_number, Shipment_placed, Shipment_arrived, Shipment_shipped)
values (6, 'IMPL12350', 'Shipped', 'TN12350', '2024-06-01', '2024-06-03', '2024-06-05');

insert into Shipment (Shipment_id, Import_license, Status, Tracking_number, Shipment_placed, Shipment_arrived, Shipment_shipped)
values (7, 'IMPL12351', 'Pending', 'TN12351', '2024-07-01', null, null);


insert into Carrier (Carrier_id, Shipment_id, Name, Telephone_number)
values (1, 1, 'Aramex', '01012345678');

insert into Carrier (Carrier_id, Shipment_id, Name, Telephone_number)
values (2, 2, 'DHL', '01023456789');

insert into Carrier (Carrier_id, Shipment_id, Name, Telephone_number)
values (3, 3, 'FedEx', '01034567890');

insert into Carrier (Carrier_id, Shipment_id, Name, Telephone_number)
values (4, 4, 'TNT', '01045678901');

insert into Carrier (Carrier_id, Shipment_id, Name, Telephone_number)
values (5, 5, 'UPS', '01056789012');

insert into Carrier (Carrier_id, Shipment_id, Name, Telephone_number)
values (6, 6, 'EMS', '01067890123');

insert into Carrier (Carrier_id, Shipment_id, Name, Telephone_number)
values (7, 7, 'Aramex', '01078901234');


insert into Brand (Brand_id, Brand_name)
values (1, 'Apple');

insert into Brand (Brand_id, Brand_name)
values (2, 'Samsung');

insert into Brand (Brand_id, Brand_name)
values (3, 'Sony');

insert into Brand (Brand_id, Brand_name)
values (4, 'Huawei');

insert into Brand (Brand_id, Brand_name)
values (5, 'LG');

insert into Brand (Brand_id, Brand_name)
values (6, 'Nokia');

insert into Brand (Brand_id, Brand_name)
values (7, 'Motorola');


insert into Shelf_Location (Location_id, Location)
values (1, 'Aisle 1');

insert into Shelf_Location (Location_id, Location)
values (2, 'Aisle 2');

insert into Shelf_Location (Location_id, Location)
values (3, 'Aisle 3');

insert into Shelf_Location (Location_id, Location)
values (4, 'Aisle 4');

insert into Shelf_Location (Location_id, Location)
values (5, 'Aisle 5');

insert into Shelf_Location (Location_id, Location)
values (6, 'Aisle 6');

insert into Shelf_Location (Location_id, Location)
values (7, 'Aisle 7');

insert into Product (Product_id, Product_name, Price, Quantity_in_stock, Quantity_on_order, Description, Category, Brand_id, Shelf_location_id)
values (1, 'iPhone 12', 800, 100, 50, 'Latest model', 'Electronics', 1, 1);

insert into Product (Product_id, Product_name, Price, Quantity_in_stock, Quantity_on_order, Description, Category, Brand_id, Shelf_location_id)
values (2, 'Samsung Galaxy S21', 750, 150, 60, 'High-performance smartphone', 'Electronics', 2, 2);

insert into Product (Product_id, Product_name, Price, Quantity_in_stock, Quantity_on_order, Description, Category, Brand_id, Shelf_location_id)
values (3, 'Sony Xperia 5', 700, 120, 70, 'Flagship smartphone', 'Electronics', 3, 3);

insert into Product (Product_id, Product_name, Price, Quantity_in_stock, Quantity_on_order, Description, Category, Brand_id, Shelf_location_id)
values (4, 'Huawei Mate 40', 650, 80, 40, 'Advanced smartphone', 'Electronics', 4, 4);

insert into Product (Product_id, Product_name, Price, Quantity_in_stock, Quantity_on_order, Description, Category, Brand_id, Shelf_location_id)
values (5, 'LG Velvet', 600, 90, 50, 'Stylish smartphone', 'Electronics', 5, 5);

insert into Product (Product_id, Product_name, Price, Quantity_in_stock, Quantity_on_order, Description, Category, Brand_id, Shelf_location_id)
values (6, 'Nokia 8.3', 500, 110, 60, 'Affordable 5G phone', 'Electronics', 6, 6);

insert into Product (Product_id, Product_name, Price, Quantity_in_stock, Quantity_on_order, Description, Category, Brand_id, Shelf_location_id)
values (7, 'Motorola Edge 20', 550, 130, 65, 'Mid-range smartphone', 'Electronics', 7, 7);

select Supplier_id, Company_name, Email
from Supplier;

select Category, count(Product_id) as Total_Products
from Product
group by Category;

select s.Company_name, avg(sr.Reviewer_rating) as Average_Rating, count(sr.Rating_id) as Number_of_Reviews
from Supplier s
join Supplier_Rating sr on s.Supplier_id = sr.Supplier_id
group by s.Company_name
order by Average_Rating desc;

select s.Supplier_id, s.Company_name, sh.Shipment_id, sh.Shipment_placed
from Supplier s
join Shipment sh on s.Supplier_id = sh.Shipment_id
where sh.Shipment_placed = (
    select max(Shipment_placed) 
    from Shipment 
    where Supplier_id = s.Supplier_id
);

select b.Brand_name, avg(p.Price) as Average_Price
from Product p
join Brand b on p.Brand_id = b.Brand_id
group by b.Brand_name;




