SELECT c.CategoryName,
       p.ProductName,
       cu.State,
       o.OrderDate,
       oi.Quantity,
       oi.Quantity * p.UnitPrice AS LineTotal
FROM OrderItems oi
JOIN Orders o     ON oi.OrderID = o.OrderID
JOIN Products p   ON oi.ProductID = p.ProductID
JOIN Categories c ON p.CategoryID = c.CategoryID
JOIN Customers cu ON o.CustomerID = cu.CustomerID;