-- Online Food Ordering: database schema
-- MySQL DDL as it appears in "online food ordering.docx" (section 4.1 Database Creation).
-- Tables, keys and foreign keys are reproduced from the document; nothing is added.

create database restaurant_delivery;
use restaurant_delivery;

CREATE TABLE City (
    Postal_code INT PRIMARY KEY,
    C_Name VARCHAR(100) NOT NULL
);

CREATE TABLE Area (
    Area_ID INT AUTO_INCREMENT PRIMARY KEY,
    Area_Name VARCHAR(100) NOT NULL,
    Postal_code INT,
    FOREIGN KEY (Postal_code)
    REFERENCES City(Postal_code)
);

CREATE TABLE Restaurant (
    Res_ID INT AUTO_INCREMENT PRIMARY KEY,
    Phone VARCHAR(20),
    Rateing DECIMAL(3,2),
    Name VARCHAR(100)
);

CREATE TABLE In_Area (
    Area_ID INT,
    Res_ID INT,
    PRIMARY KEY (Area_ID, Res_ID),
    FOREIGN KEY (Area_ID)
    REFERENCES Area(Area_ID),
    FOREIGN KEY (Res_ID)
    REFERENCES Restaurant(Res_ID)
);

CREATE TABLE Food_Item (
    Item_ID INT AUTO_INCREMENT PRIMARY KEY,
    Res_ID INT,
    Name VARCHAR(100),
    Kind VARCHAR(50),
    FOREIGN KEY (Res_ID)
    REFERENCES Restaurant(Res_ID)
);

CREATE TABLE Item_Price (
    Price_ID INT AUTO_INCREMENT PRIMARY KEY,
    Item_ID INT,
    Size VARCHAR(20),
    Price DECIMAL(10,2),
    FOREIGN KEY (Item_ID)
    REFERENCES Food_Item(Item_ID)
);

CREATE TABLE Customer (
    Mail VARCHAR(100) PRIMARY KEY,
    Phone VARCHAR(20),
    F_Name VARCHAR(50),
    M_Name VARCHAR(50),
    L_Name VARCHAR(50)
);

CREATE TABLE Orders (
    Ord_ID INT AUTO_INCREMENT PRIMARY KEY,
    Mail VARCHAR(100),
    Bill DECIMAL(10,2),
    Date DATETIME,
    No_item INT,
    Payment_way VARCHAR(50),
    FOREIGN KEY (Mail)
    REFERENCES Customer(Mail)
);

CREATE TABLE Order_Details (
    Details_ID INT AUTO_INCREMENT PRIMARY KEY,
    Item_ID INT,
    Ord_ID INT,
    Quantity INT,
    FOREIGN KEY (Item_ID)
    REFERENCES Food_Item(Item_ID),
    FOREIGN KEY (Ord_ID)
    REFERENCES Orders(Ord_ID)
);

CREATE TABLE Delivery_Info (
    Res_ID INT PRIMARY KEY,
    Min_cost DECIMAL(10,2),
    Fees DECIMAL(10,2),
    Time VARCHAR(50),
    FOREIGN KEY (Res_ID)
    REFERENCES Restaurant(Res_ID)
);
