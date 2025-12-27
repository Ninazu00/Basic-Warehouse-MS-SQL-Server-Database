------Table Seller-----
CREATE TABLE Seller (
    seller_ID INT PRIMARY KEY,                  
    seller_email VARCHAR(255) NOT NULL,           
    seller_rating int,                  
    seller_phone_no VARCHAR(11),                 
    total_sales INT,                              
    seller_name_first_name VARCHAR(30),           
    seller_name_middle_name VARCHAR(30),          
    seller_name_last_name VARCHAR(30),            
    seller_address_country VARCHAR(30),           
    seller_address_city VARCHAR(30),
	(supplier_ID) REFERENCES Seller(seller_ID)
);   

INSERT INTO Seller (seller_ID, seller_email, seller_rating, seller_phone_no, total_sales, seller_name_first_name, seller_name_middle_name, seller_name_last_name, seller_address_country, seller_address_city) 
VALUES 
    (105, 'amr245474@bue.edu.eg', 10, '0106652182', 120, 'Amr', 'Abdellatif', 'Mohamed', 'Egypt', 'Cairo'),
    (106, 'ansmekky2004@gmail.com', 4, '01148569234', 33, 'Ans', 'Abdellatif', 'Mekky', 'Palestine', 'Gaza'),
    (107, 'adam249213@bue.edu.eg', 8, '01004839234', 22, 'Adam', 'Hatem', 'Mohamed', 'China', 'Shanghai'),
    (108, 'ahmed248123@bue.edu.eg', 7, '01254266553', 300, 'Ahmed', 'Hossam', 'Awdallah', 'America', 'Calafornia'),
    (109, 'magdy2004@yahoo.com', 6, '015193934321', 122, 'Abdelrahman', 'Magdy', 'Ahmed', 'Saudi Arabia', 'Mecca'),
    (110, 'morezk11@gmail.com', 9, '01169346421', 180, 'Mohamed', 'Mahmoud', 'Rezk', 'UK', 'London');

	SELECT seller_ID, seller_email, seller_rating, total_sales, seller_name_first_name, seller_name_last_name, seller_address_country, seller_address_city
FROM Seller
WHERE seller_rating >= 4;

SELECT seller_address_country, SUM(total_sales) AS total_sales
FROM Seller
WHERE seller_address_country = 'Egypt'
GROUP BY seller_address_country;

----------Table listing-----------
CREATE TABLE Listing (
    listing_ID INT PRIMARY KEY,       
    description TEXT NOT NULL,                  
    brand VARCHAR(30),                         
    return_policy VARCHAR(30),                         
    supplier_ID INT,                          
    status VARCHAR(30),                         
    product_name VARCHAR(30),                 
    condition_type VARCHAR(30),                
    condition_notes VARCHAR(30),                       
    reviewer_rating INT,            
    reviewer_text VARCHAR(100),                         
    reviewer_date VARCHAR(20)
);


INSERT INTO Listing (listing_ID, description, brand, return_policy, supplier_ID, status, product_name, condition_type, condition_notes, reviewer_rating, reviewer_text, reviewer_date) 
VALUES
    (12, 'A high-quality laptop with powerful performance', 'Victus by HP', '30-day return', 101, 'Active', 'Inspiron 15', 'New', 'No issues', 10, 'Amazing product', '1/12/2024'),
    (13, 'A stylish Smartphone', 'Apple', '30 days return', 109, 'Active', 'Iphone 16 pro max', 'New', 'No issues', 8, 'Good value for money.', '6/3/2024'),
    (14, 'Kitchen tissues with high quality', 'Fine', 'No returns', 103, 'Inactive', 'Kitchen tissue', 'New', 'No issues', 8, 'Super comfortable!', '21/7/2024'),
    (15, 'Playstaion 5 pro with storage 1024GB', 'Sony', '7-day return', 104, 'Active', 'PlayStation 5 pro', 'New', 'No issues', 7, 'Amazing gaming experience.', '1/6/2024'),
    (16, 'A reliable and efficient coffee maker', 'Nespresso', '30-day return', 105, 'Active', 'Essenza Mini', 'New', 'No issues', 6, 'Great coffee machine!', '7/10/2024'),
    (17, 'A lightweightcamera with high resolution', 'Canon', '15-day return', 106, 'Active', 'EOS Rebel T7', 'Renewed', 'Lens cover missing', 2, 'Decent for the price.', '2/1/2024');

--------------------------------------------
SELECT 
    L.listing_ID, 
    L.product_name, 
    L.brand, 
    L.status, 
    L.reviewer_rating, 
    S.seller_name_first_name, 
    S.seller_name_last_name, 
    S.seller_email
FROM 
    Listing L
JOIN 
    Seller S
ON 
    L.supplier_ID = S.seller_ID
WHERE 
    L.status = 'Active';

----------------------------
SELECT 
    L.listing_ID, 
    L.product_name, 
    L.brand, 
    L.status, 
    S.ID AS shipment_ID, 
    S.status AS shipment_status, 
    S.tracking_number, 
    S.date
FROM 
    Listing L
JOIN 
    Shipment S
ON 
    L.listing_ID = S.ID
WHERE 
    S.status = 'Delivered';

--------------------------------

SELECT seller_name_first_name, seller_name_last_name
FROM Seller
WHERE seller_ID IN (
    SELECT supplier_ID
    FROM Listing
    WHERE reviewer_rating = (
        SELECT MAX(reviewer_rating)
        FROM Listing
    )
);
