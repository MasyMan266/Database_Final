USE [Business-Database-Project]
SELECT [Transaction].Total, Person.First_Name, Person.Last_Name, Service.Desciption
FROM Client INNER JOIN
     Employee ON Client.Client_ID = Employee.Client_ID INNER JOIN
     Invoice ON Client.Client_ID = Invoice.Client_ID INNER JOIN
     Person ON Client.Person_ID = Person.Person_ID INNER JOIN
     [Transaction] ON Client.Client_ID = [Transaction].Client_ID AND Invoice.Transaction_ID = [Transaction].Transaction_ID INNER JOIN
     Service ON [Transaction].Service_ID = Service.Service_ID