CREATE DATABASE RestaurantDB
USE RestaurantDB
CREATE TABLE Meals
(
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(100),
    Price DECIMAL(18,2)
)

INSERT INTO Meals (Name, Price) VALUES 
('Pizza', 12.50),
('Burger', 8.00),
('Pasta', 10.00)

CREATE TABLE [Tables]
(
    Id INT PRIMARY KEY IDENTITY,
    TableNumber INT 
)
INSERT INTO [Tables] (TableNumber) VALUES
(1),
(2),
(3),
(4),
(5)

CREATE TABLE Orders
(
    Id INT PRIMARY KEY IDENTITY(1,1),
    MealId INT,
    TableId INT,
    OrderDate DATETIME,

    FOREIGN KEY (MealId) REFERENCES Meals(Id),
    FOREIGN KEY (TableId) REFERENCES [Tables](Id)
)

INSERT INTO Orders (MealId, TableId, OrderDate)
VALUES
(1,1,'2026-03-10 11:00'),
(2,1,'2026-03-10 12:20'),
(3,2,'2026-03-10 14:40'),
(1,3,'2026-03-10 18:00')

SELECT [Tables].Id AS TableId, [Tables].TableNumber, (SELECT COUNT(Orders.Id)
FROM Orders WHERE Orders.TableId = [Tables].Id) OrderSum
FROM [Tables]

SELECT Meals.Id AS MealId, Meals.Name, (SELECT COUNT(Orders.Id)
FROM Orders WHERE Orders.MealId = Meals.Id) OrderSum
FROM Meals

SELECT Orders.Id, Orders.OrderDate, Orders.TableId, Meals.Name
FROM Orders
LEFT JOIN Meals
ON Orders.MealId = Meals.Id;

SELECT Orders.Id, Orders.OrderDate, Orders.TableId, Meals.Name, [Tables].TableNumber
FROM Orders
LEFT JOIN Meals
ON Orders.MealId = Meals.Id
LEFT JOIN [Tables]
ON Orders.TableId = [Tables].Id;

SELECT [Tables].Id, [Tables].TableNumber,(SELECT SUM(Meals.Price)FROM Orders JOIN Meals ON Orders.MealId = Meals.Id
WHERE Orders.TableId = [Tables].Id) OrderSum
FROM [Tables]

SELECT [Tables].Id, [Tables].TableNumber
FROM [Tables]

SELECT DATEDIFF(HOUR, (SELECT MIN(OrderDate) FROM Orders WHERE TableId = 1), 
(SELECT MAX(OrderDate) FROM Orders WHERE TableId = 1)) AS FirstOrderLastOrder

SELECT *
FROM Orders
WHERE OrderDate < DATEADD(MINUTE, -30, GETDATE())

SELECT * 
FROM [Tables]
LEFT JOIN Orders
ON [Tables].Id = Orders.Id
WHERE Orders.Id IS NULL


