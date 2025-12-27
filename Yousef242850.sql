Create database Yousef242850;


-- Seller Table
CREATE TABLE Seller (
    Seller_ID INT NOT NULL,
    Seller_Name VARCHAR(50) NOT NULL,
    First_Name VARCHAR(50),
    Middle_Name VARCHAR(50),
    Last_Name VARCHAR(50),
    Seller_Rating DECIMAL(3, 2),
    Seller_Email VARCHAR(50) NOT NULL,
    Seller_Address VARCHAR(50),
    City VARCHAR(100),
    State VARCHAR(100),
    Zip_Code VARCHAR(20),
    Country VARCHAR(50),
    Total_Sales INT DEFAULT 0,
    CONSTRAINT seller_pk PRIMARY KEY (Seller_ID)
);

CREATE TABLE SellerPhone (
    Seller_ID INT NOT NULL,
    Phone_No VARCHAR(20) NOT NULL,
    CONSTRAINT sellerphone_pk PRIMARY KEY (Seller_ID, Phone_No),
    CONSTRAINT sellerphone_seller_fk FOREIGN KEY (Seller_ID) REFERENCES Seller(Seller_ID) ON DELETE CASCADE
);

-- Product Table
CREATE TABLE Product (
    Product_ID INT NOT NULL,                    
    Product_Name VARCHAR(50) NOT NULL,                                 
    Price DECIMAL(10, 2) NOT NULL,              
    Quantity_In_Stock INT NOT NULL,             
    Quantity_On_Order INT NOT NULL,   
    Description TEXT,                                          
    Category VARCHAR(100),           

    CONSTRAINT product_pk PRIMARY KEY (Product_ID)
);

CREATE TABLE Product_Brand (
    Product_ID INT NOT NULL,
    Brand VARCHAR(25) NOT NULL,
    CONSTRAINT fk_product_brand FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID) ON DELETE CASCADE
);

CREATE TABLE Product_Shelf (
    Product_ID INT NOT NULL,
    Shelf_Location VARCHAR(55) NOT NULL,
    CONSTRAINT fk_product_shelf FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID) ON DELETE CASCADE
);


-- Listing Table
CREATE TABLE Listing (
    Listing_ID INT NOT NULL,                    
    Product_ID INT NOT NULL,                     
    Product_Name VARCHAR(50) NOT NULL,          
    Brand VARCHAR(25),                         
    Price DECIMAL(10, 2) NOT NULL,               
    Condition_Type VARCHAR(50),                  
    Condition_Notes TEXT,                        
    Discount DECIMAL(5, 2),                      
    Return_Policy TEXT,                          
    Status VARCHAR(50) NOT NULL,                
    Description TEXT,                           
                            
    Seller_ID INT NOT NULL,                     

    CONSTRAINT listing_pk PRIMARY KEY (Listing_ID),              
    CONSTRAINT listing_product_fk FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID), 
    CONSTRAINT listing_seller_fk FOREIGN KEY (Seller_ID) REFERENCES Seller(Seller_ID)
);

CREATE TABLE Review (
    Review_ID INT NOT NULL ,
    Listing_ID INT NOT NULL,
    Reviewer_Name VARCHAR(55),
    Reviewer_Rating DECIMAL(2, 1),
    Review_Text TEXT,
    Review_Date DATE,
    CONSTRAINT review_pk PRIMARY KEY (Review_ID),
    CONSTRAINT review_listing_fk FOREIGN KEY (Listing_ID) REFERENCES Listing(Listing_ID) ON DELETE CASCADE
);


-- Order Table
CREATE TABLE OrderTable (
    Order_ID INT NOT NULL,                      
    Transaction_ID INT NOT NULL,         
    Order_Date DATE NOT NULL,                    
    Delivery_Date DATE,                          
    Shipping_Street VARCHAR(55) NOT NULL,       
    Shipping_City VARCHAR(100) NOT NULL,        
    Shipping_State VARCHAR(100) NOT NULL,       
    Shipping_Zip_Code VARCHAR(20) NOT NULL,      
    Shipping_Country VARCHAR(100) NOT NULL,     
    Order_Cost DECIMAL(10, 2) NOT NULL,          
    Order_Status VARCHAR(50) NOT NULL,           

    CONSTRAINT order_pk PRIMARY KEY (Order_ID),                   
    
);

-- OrderListing Table
CREATE TABLE OrderListing (
    Order_ID INT NOT NULL,                      
    Listing_ID INT NOT NULL,                    
    Quantity INT NOT NULL,                       
    Subtotal DECIMAL(10, 2) NOT NULL,      

    CONSTRAINT orderlisting_pk PRIMARY KEY (Order_ID, Listing_ID), 
    CONSTRAINT orderlisting_order_fk FOREIGN KEY (Order_ID) REFERENCES OrderTable(Order_ID) ON DELETE CASCADE,
    CONSTRAINT orderlisting_listing_fk FOREIGN KEY (Listing_ID) REFERENCES Listing(Listing_ID) ON DELETE CASCADE
);

-- Transaction Table
CREATE TABLE TransactionTable (
    Transaction_ID INT NOT NULL,               
    Transaction_Date DATE NOT NULL,            
    Payment_Method VARCHAR(50) NOT NULL,        
    Bank_Reference VARCHAR(50),                
    Value DECIMAL(10, 2) NOT NULL,              
    Status VARCHAR(50) NOT NULL,              

    CONSTRAINT transaction_pk PRIMARY KEY (Transaction_ID)
);

-- Sale Table
CREATE TABLE Sale (
    Transaction_ID INT NOT NULL,
    Order_ID INT NOT NULL,
    Tax DECIMAL(10, 2) NOT NULL,

    CONSTRAINT sale_pk PRIMARY KEY (Transaction_ID),
    CONSTRAINT sale_order_fk FOREIGN KEY (Order_ID) REFERENCES OrderTable(Order_ID) ON DELETE CASCADE
);

ALTER TABLE Sale
ADD CONSTRAINT sale_transaction_fk FOREIGN KEY (Transaction_ID) REFERENCES TransactionTable(Transaction_ID) ON DELETE CASCADE;

ALTER TABLE TransactionTable 
ALTER COLUMN Bank_Reference VARCHAR(50)

ALTER TABLE Seller
ADD seller_nationality CHAR;

ALTER TABLE Seller
DROP COLUMN  seller_nationality;




--seller table

INSERT INTO Seller 
VALUES (1, 'Tech World', 'John', NULL, 'Doe', 4.5, 'john.doe@techworld.com', '123 Tech St', 'San Francisco', 'CA', '94105', 'USA', 200);
INSERT INTO Seller 
VALUES (2, 'Gadget Zone', 'Sarah', 'A', 'Smith', 4.7, 'sarah.smith@gadgetzone.com', '456 Gadget Rd', 'New York', 'NY', '10001', 'USA', 350);
INSERT INTO Seller
VALUES (3, 'Fashion Hub', 'Emily', NULL, 'Johnson', NULL, 'emily.j@fashionhub.com', NULL, 'Los Angeles', 'CA', NULL, 'USA', 150);
INSERT INTO Seller
VALUES (4, 'Home Essentials', 'Michael', 'B', 'Brown', 4.8, 'mick.j@homehub.com', '101 Home St', 'Chicago', 'IL', '60601', 'USA', NULL);
INSERT INTO Seller
VALUES (5, 'Grocery Store', 'Laura', NULL, 'Garcia', 4.6, 'laura.g@grocerystore.com', NULL, 'Houston', NULL, '77001', 'USA', 300);
INSERT INTO Seller 
VALUES (6, 'Denim Depot', 'Jack',NULL, 'Taylor', 4.2, 'jack.taylor@denimdepot.com', '25 Denim Ave', 'Los Angeles', 'CA', '90001', 'USA', 180);
INSERT INTO Seller 
VALUES (7, 'Warm Clothing Co.', 'Olivia', NULL,'Martinez', 4.9, 'olivia.martinez@warmclothingco.com', '12 Cozy St', 'Chicago', 'IL', '60601', 'USA', 400);
INSERT INTO Seller (Seller_ID, Seller_Name, First_Name, Last_Name, Seller_Email,Total_Sales)
VALUES (8, 'shoe shop', 'JJ', 'Ahmed', 'A.jj@shoeshop.com',50);
INSERT INTO Seller (Seller_ID, Seller_Name, First_Name, Last_Name, Seller_Email)
VALUES (9, 'Phone Store', 'olivia', 'Ahmed', 'oli.A@shoeshop.com');

-- `SellerPhone` table
INSERT INTO SellerPhone
VALUES (1, '123456789');
INSERT INTO SellerPhone
VALUES (2, '234567890');
INSERT INTO SellerPhone
VALUES (3, '111222333');
INSERT INTO SellerPhone
VALUES (4, '444555666');
INSERT INTO SellerPhone 
VALUES (5, '777888999');
INSERT INTO SellerPhone
VALUES (6, '321654987');
INSERT INTO SellerPhone
VALUES (7, '987654321');
INSERT INTO SellerPhone 
VALUES (8, '555666777'); 
INSERT INTO SellerPhone 
VALUES (9, '888999000');

--Product table

INSERT INTO Product
VALUES (1, 'Smartphone A', 699.99, 50, 10, 'High-performance smartphone with 128GB storage', 'Electronics');
INSERT INTO Product 
VALUES (2, 'Wireless Headphones', 199.99, 100, 20, NULL, 'Electronics');
INSERT INTO Product
VALUES (3, 'Leather Jacket', 129.99, 100, 5, 'Stylish genuine leather jacket', 'Clothing');
INSERT INTO Product 
VALUES (4, 'Blender', 40.99, 150, 8, NULL, 'Kitchen Appliances');
INSERT INTO Product 
VALUES (5, 'Organic Apples', 2.99, 200, 50, NULL, 'Groceries');
INSERT INTO Product 
VALUES (6, 'Denim Jeans', 79.99, 120, 15, 'Classic blue denim jeans', 'Clothing');
INSERT INTO Product 
VALUES (7, 'Winter Coat', 199.99, 80, 12, 'Insulated coat for cold weather', 'Clothing');

-- For Product_Brand
INSERT INTO Product_Brand
VALUES (1, 'TechBrand');
INSERT INTO Product_Brand
VALUES (2, 'SoundTech');
INSERT INTO Product_Brand 
VALUES (3, 'FashionBrand');
INSERT INTO Product_Brand 
VALUES (4, 'KitchenPro');
INSERT INTO Product_Brand
VALUES (5, 'FarmFresh');
INSERT INTO Product_Brand
VALUES (6, 'StyleBrand');
INSERT INTO Product_Brand
VALUES (7, 'WarmWear');

-- For Product_Shelf
INSERT INTO Product_Shelf 
VALUES (1, 'A1');
INSERT INTO Product_Shelf
VALUES (3, 'C3');
INSERT INTO Product_Shelf
VALUES (4, 'D4');
INSERT INTO Product_Shelf 
VALUES (6, 'C4');
INSERT INTO Product_Shelf 
VALUES (7, 'C5');

--listing table

INSERT INTO Listing
VALUES (1, 1, 'Smartphone A', 'TechBrand', 699.99, 'New', 'Latest model', 10.00, '30-day return policy', 'Active', 'High-performance smartphone', 1);
INSERT INTO Listing
VALUES (2, 2, 'Wireless Headphones', 'SoundTech', 199.99, NULL, NULL, 15.00, '15-day return policy', 'Active', NULL, 2);
INSERT INTO Listing
VALUES (3, 3, 'Leather Jacket', 'FashionWear', 129.99, 'New', NULL, NULL, NULL, 'Active', 'Stylish leather jacket', 3);
INSERT INTO Listing 
VALUES (4, 4, 'Blender', NULL, 89.99, 'New', NULL, 5.00, '7-day return policy', 'Active', NULL, 4);
INSERT INTO Listing
VALUES (5, 5, 'Organic Apples', 'FarmFresh', 2.99, 'Fresh', 'Locally sourced', NULL, NULL, 'Active', 'Pack of 6 organic apples', 5);
INSERT INTO Listing
VALUES (6, 6, 'Denim Jeans', 'StyleBrand', 79.99, 'New', 'Classic blue denim jeans', 10.00, '30-day return policy', 'Active', 'Comfortable and stylish jeans', 6);
INSERT INTO Listing
VALUES (7, 7, 'Winter Coat', 'WarmWear', 199.99, 'New', 'Insulated coat for cold weather', 15.00, '30-day return policy', 'Active', 'Warm and cozy winter coat', 7);

--riview tavle
INSERT INTO Review
VALUES (1, 1, 'John D.', 4.5, 'Great value for money', '2024-01-15');
INSERT INTO Review 
VALUES (2, 4, 'Michael B.', 4.8, NULL, '2024-04-20');
INSERT INTO Review 
VALUES (3, 6, 'Jack T.', 4.2, 'Great quality denim', '2024-12-06');
INSERT INTO Review 
VALUES (4, 7, 'Olivia M.', 4.9, 'Perfect for winter', '2024-12-06');

--order table

INSERT INTO OrderTable 
VALUES (1, 101, '2024-12-01', '2024-12-05', '500 Tech Ave', 'San Francisco', 'CA', '94105', 'USA', 749.99, 'Completed'); 
INSERT INTO OrderTable 
VALUES (2, 102, '2024-12-02', NULL, '300 Gadget Blvd', 'New York', 'NY', '10001', 'USA', 224.99, 'Pending'); 
INSERT INTO OrderTable
 VALUES (3, 103, '2024-12-03', '2024-12-08', '300 Gadget Blvd', 'San Francisco', 'CA', '94105', 'USA', 139.99, 'Processing'); 
INSERT INTO OrderTable 
VALUES (4, 104, '2024-12-04', '2024-12-09', '200 Home Ln', 'Chicago', 'IL', '5345', 'USA', 20.99, 'Pending'); 
INSERT INTO OrderTable 
VALUES (5, 105, '2024-12-05', '2024-12-10', '100 Grocery Rd', 'Houston', 'TX', '77001', 'USA', 17.94, 'Processing');
INSERT INTO OrderTable 
VALUES (6, 106, '2024-12-06', '2024-12-10', '25 Denim Ave', 'Los Angeles', 'CA', '90001', 'USA', 79.99, 'Completed');
INSERT INTO OrderTable 
VALUES (7, 107, '2024-12-07', '2024-12-12', '12 Cozy St', 'Chicago', 'IL', '60601', 'USA', 199.99, 'Completed');
INSERT INTO OrderTable 
VALUES (8, 108, '2024-12-08', '2024-12-15', '123 New St', 'Miami', 'FL', '33101', 'USA', 100.00, 'Pending');

--order listing table

INSERT INTO OrderListing 
VALUES (1, 1, 1, 699.99);
INSERT INTO OrderListing 
VALUES (2, 2, 2, 199.99);
INSERT INTO OrderListing 
VALUES (3, 3, 1, 10.99);
INSERT INTO OrderListing
VALUES (4, 4, 1, 89.99);
INSERT INTO OrderListing
VALUES (5, 5, 4, 17.94);
INSERT INTO OrderListing 
VALUES (6, 6, 1, 79.99);
INSERT INTO OrderListing 
VALUES (7, 7, 1, 199.99);


--transaction table

INSERT INTO TransactionTable 
VALUES (101, '2024-12-01', 'Credit Card', 'REF12345', 749.99, 'Completed');
INSERT INTO TransactionTable 
VALUES (102, '2024-12-02', 'PayPal', NULL, 224.99, 'Completed');
INSERT INTO TransactionTable
VALUES (103, '2024-12-03', 'COD', 'REF34567', 139.99, 'Completed');
INSERT INTO TransactionTable 
VALUES (104, '2024-12-04', 'Bank Transfer', 'REF45678', 10.99, 'Pending');
INSERT INTO TransactionTable
VALUES (105, '2024-12-05', 'COD' , NULL, 17.94, 'Processing');
INSERT INTO TransactionTable 
VALUES (106, '2024-12-06', 'Credit Card', 'REF67890', 79.99, 'Completed');
INSERT INTO TransactionTable 
VALUES (107, '2024-12-07', 'PayPal', NULL, 199.99, 'Completed');
INSERT INTO TransactionTable 
VALUES (108, '2024-12-08', 'Credit Card', 'REF78901', 100.00, 'Completed');


--Sale table

INSERT INTO Sale 
VALUES (101, 1, 50.00);
INSERT INTO Sale 
VALUES (102, 2, 9.00);
INSERT INTO Sale
VALUES (103, 3, 18.00);
INSERT INTO Sale 
VALUES (104, 4, 8.50);
INSERT INTO Sale
VALUES (105, 5, 5.00);
INSERT INTO Sale 
VALUES (106, 6, 3.00);
INSERT INTO Sale 
VALUES (107, 7, 15.00);
INSERT INTO Sale
VALUES (108, 8, 12.00); 



SELECT *  
FROM Seller  
WHERE First_Name IN ('John', 'Sarah');

UPDATE OrderTable
SET Order_Status = 'Pending'
WHERE Order_ID = 2;

SELECT Order_ID, Order_Date, Order_Status 
FROM OrderTable 
WHERE Delivery_Date IS NULL;

SELECT First_Name 
FROM Seller 
WHERE First_Name LIKE '_a%';

UPDATE Product
SET Quantity_In_Stock = 10
WHERE Product_ID = 3;

SELECT Product_Name, Quantity_In_Stock
FROM Product
WHERE Quantity_In_Stock < 20;

SELECT Seller_ID, SUM(Total_Sales) AS Total_Sales
FROM Seller
GROUP BY Seller_ID
HAVING SUM(Total_Sales) > 50;


SELECT Product_Name, Price, Category
FROM Product p1
WHERE Price > ALL (
    SELECT Price
    FROM Product p2
    WHERE p2.Category = p1.Category
      AND p2.Product_ID != p1.Product_ID);


SELECT 
    Sale.Order_ID, SUM(Sale.Tax) AS Total_Tax
FROM 
    Sale
GROUP BY 
    Sale.Order_ID
ORDER BY 
    Total_Tax DESC;


SELECT Seller.Seller_Name, Listing.Product_Name, Listing.Price
FROM Seller
LEFT OUTER JOIN Listing
ON Seller.Seller_ID = Listing.Seller_ID;


	UPDATE Listing
SET Status = 'Inactive'
WHERE Listing_ID = 7;

SELECT s.Seller_Name, s.City, s.Country
FROM Seller s
WHERE EXISTS (
    SELECT 1
    FROM Listing l
    WHERE l.Seller_ID = s.Seller_ID
      AND l.Status = 'Active'
);

SELECT Seller.First_Name, Seller.Last_Name, OrderTable.Shipping_City 
FROM Seller 
FULL OUTER JOIN OrderTable 
ON Seller.City = OrderTable.Shipping_City;


SELECT s.First_Name, s.Last_Name
FROM Seller s
WHERE s.City IN (
    SELECT o.Shipping_City
    FROM OrderTable o
    WHERE s.City = o.Shipping_City
);


SELECT OrderListing.Order_ID, OrderTable.Order_Status
FROM OrderListing
RIGHT OUTER JOIN OrderTable
ON OrderListing.Order_ID = OrderTable.Order_ID;




	DROP DATABASE jooee33;
