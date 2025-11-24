create database HotelManagement ;
use HotelManagement ;
create table Customers (
CustomerId VARCHAR(10) primary key ,
FullName VARCHAR(100) not null ,
IdentityCard VARCHAR(20) unique ,
PhoneNumber VARCHAR(15)
);

create table Rooms (
RoomId VARCHAR (10) primary key ,
RoomType ENUM ('Standard', 'VIP', 'Suite') default 'Standard',
Price DECIMAL(10, 2) ,
Capacity INT 
);

create table Bookings (
CustomerId VARCHAR(10) ,
foreign key (CustomerId) references Customers (CustomerId),
RoomId VARCHAR(10) ,
foreign key (RoomId) references Rooms (RoomId), 
primary key (CustomerId , RoomId),
CheckInDate DATE,
CheckOutDate DATE,
Deposit DECIMAL(10, 2) 
);

Insert into Customers  values 
('KH001', 'Nguyen Van Hung', '123456789', '0901111111') ,
('KH002', 'Tran Thi Mai', '987654321', '0902222222') ,
('KH003', 'Le Van Long', '111222333', '0903333333') ,
('KH004', 'Pham Thi Lan', '444555666', '0904444444') ,
('KH005', 'Hoang Van Dat', '777888999', '0905555555') ; 

Insert into Rooms  values  
('P101', 'Standard', 500.00, 2),
('P102', 'Standard', 500.00, 2),
('P201', 'VIP', 1000.00, 4) ; 

Insert into Bookings  values 
('KH001', 'P101', '2023-12-01', '2023-12-05', 200.00),
('KH001', 'P201', '2023-12-10', '2023-12-12', 500.00),
('KH002', 'P102', '2023-12-05', '2023-12-08', 200.00),
('KH003', 'P201', '2023-12-15', '2023-12-20', 500.00),
('KH004', 'P101', '2023-12-20', '2023-12-25', 100.00),
('KH004', 'P102', '2023-12-25', '2023-12-28', 100.00),
('KH005', 'P201', '2023-12-28', '2024-01-02', 600.00) ;

Update Rooms 
Set Price = 1200.00
where RoomId = 'P201';

Update Bookings 
Set CheckOutDate = '2023-12-06'
Where CustomerId ='KH001' AND RoomId ='P101' ;

Delete from Bookings 
Where CustomerId ='KH004' AND RoomId ='P102' ;

SELECT RoomId, Price, Capacity
FROM Rooms
WHERE RoomType = 'Standard';

Select FullName, PhoneNumber
FROM Customers
Where Phonenumber LIKE '009%';

SELECT CustomerId, RoomId, Deposit
FROM Bookings
WHERE Deposit > 400;

SELECT *FROM Customers
WHERE FullName LIKE '%Van%';

SELECT CustomerId,RoomId ,CheckOutDate,CheckInDate,Deposit 
FROM Bookings 
ORDER BY CheckInDate ASC;

SELECT *
FROM Rooms
ORDER BY Price DESC
LIMIT 1;

SELECT RoomId, SUM(Deposit) AS TotalDeposit
FROM Bookings
GROUP BY RoomId; 

SELECT CustomerId, COUNT(*) AS NumberOfBookings
FROM Bookings
GROUP BY CustomerId;


















