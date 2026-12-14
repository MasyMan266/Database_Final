USE [Business-Database-Project]
SELECT Person.First_Name, Person.Last_Name, Role.Role_Title, Employee.Client_ID, Address.Building_Num, Address.Street, Address.City
FROM Employee INNER JOIN
     Person ON Employee.Person_ID = Person.Person_ID INNER JOIN
     Role ON Employee.Role_ID = Role.Role_ID AND Person.Role_ID = Role.Role_ID INNER JOIN
     Client ON Employee.Client_ID = Client.Client_ID INNER JOIN
     Address ON Client.Address_ID = Address.Address_ID