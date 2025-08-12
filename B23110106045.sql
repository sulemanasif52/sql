
CREATE TABLE Customers (
    CustomerID SERIAL PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    City VARCHAR(50),
    State VARCHAR(50),
    JoinDate DATE
);


CREATE TABLE Cars (
    CarID SERIAL PRIMARY KEY,
    Model VARCHAR(50),
    Brand VARCHAR(50),
    Year INT,
    Price NUMERIC(12,2),
    Color VARCHAR(30),
    InventoryCount INT
);


CREATE TABLE Salespersons (
    SalespersonID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Department VARCHAR(50),
    HireDate DATE
);


CREATE TABLE Sales (
    SaleID SERIAL PRIMARY KEY,
    CustomerID INT,
    CarID INT,
    SaleDate DATE,
    SalePrice NUMERIC(12,2),
    SalespersonID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (CarID) REFERENCES Cars(CarID),
    FOREIGN KEY (SalespersonID) REFERENCES Salespersons(SalespersonID)
);


CREATE TABLE ServiceRecords (
    RecordID SERIAL PRIMARY KEY,
    CarID INT,
    ServiceDate DATE,
    ServiceType VARCHAR(50),
    Cost NUMERIC(12,2),
    TechnicianID INT,
    FOREIGN KEY (CarID) REFERENCES Cars(CarID)
);







INSERT INTO Customers (CustomerName, City, State, JoinDate) VALUES
('Ali Khan', 'Lahore', 'Punjab', '2023-05-10'),
('Sara Ahmed', 'Karachi', 'Sindh', '2023-06-15'),
('Usman Malik', 'Islamabad', 'Capital', '2023-07-01'),
('Ayesha Noor', 'Faisalabad', 'Punjab', '2023-08-20');


INSERT INTO Cars (Model, Brand, Year, Price, Color, InventoryCount) VALUES
('Corolla Altis', 'Toyota', 2023, 4500000.00, 'White', 5),
('Civic Turbo', 'Honda', 2024, 6500000.00, 'Black', 3),
('Sportage AWD', 'Kia', 2023, 7200000.00, 'Silver', 4),
('City Aspire', 'Honda', 2022, 3800000.00, 'Blue', 6);


INSERT INTO Salespersons (Name, Department, HireDate) VALUES
('Imran Qureshi', 'Sales', '2021-02-15'),
('Maria Khan', 'Sales', '2022-04-10'),
('Zain Ali', 'Finance', '2020-08-01');


INSERT INTO Sales (CustomerID, CarID, SaleDate, SalePrice, SalespersonID) VALUES
(1, 1, '2023-09-10', 4400000.00, 1),  
(2, 2, '2023-10-05', 6450000.00, 2),  
(3, 3, '2023-11-12', 7150000.00, 1),  
(4, 4, '2023-12-01', 3750000.00, 3);  


INSERT INTO ServiceRecords (CarID, ServiceDate, ServiceType, Cost, TechnicianID) VALUES
(1, '2024-02-15', 'Oil Change', 8000.00, 101),
(2, '2024-03-10', 'Engine Check', 15000.00, 102),
(3, '2024-04-05', 'Tire Replacement', 60000.00, 103),
(4, '2024-05-01', 'Brake Service', 20000.00, 101);

select count(*) as TotalCustomers from customers; 
select avg(salePrice) as average_Salesprice from sales;
select max(salePrice) HighestSalePrice from Sales;
select sum(inventorycount) as totAL_CARS from cars;
select min(saledate) as earliestsale, max(saledate) as mostrecentsale from sales;






select brand, count(model) as totalmodels from cars group by brand;
select salespersonid, sum(saleprice) as totalsales from sales group by salespersonid;
select carid, avg(saleprice) as averagesaleprice from sales group by carid;
select servicetype, avg(cost) as averageservicecost from servicerecords group by servicetype;
select brand, color, count(*) as totalcars from cars group by brand, color;



select brand from cars group by brand having count(model) > 5;
select carid from sales group by carid having count(*) > 10;
select salespersonid from sales group by salespersonid having avg(saleprice) > 50000;
select extract(month from saledate) as salemonth from sales group by salemonth having count(*) > 20;
select servicetype from servicerecords group by servicetype having avg(cost) > 500;














