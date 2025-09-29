CREATE TABLE Flights (
    FlightID INT primary key,
    Airline VARCHAR(50),
    Source VARCHAR(50),
    Destination VARCHAR(50),
    DepartureTime TIME
);


INSERT INTO Flights VALUES
(1, 'IndiGo', 'Delhi', 'Mumbai', '08:00:00'),
(2, 'Air India', 'Chennai', 'Kolkata', '09:30:00'),
(3, 'SpiceJet', 'Bangalore', 'Hyderabad', '11:15:00'),
(4, 'Vistara', 'Pune', 'Delhi', '13:45:00'),
(5, 'GoAir', 'Mumbai', 'Ahmedabad', '15:00:00'),
(6, 'IndiGo', 'Jaipur', 'Chennai', '17:20:00'),
(7, 'Air India', 'Hyderabad', 'Pune', '19:00:00'),
(8, 'SpiceJet', 'Delhi', 'Bangalore', '21:10:00'),
(9, 'Vistara', 'Kolkata', 'Jaipur', '22:30:00'),
(10, 'GoAir', 'Ahmedabad', 'Delhi', '23:55:00');
select * from Flights

CREATE TABLE Passengers (
    PassengerID INT primary key,
    Name VARCHAR(50),
    Age INT,
    FlightID INT,
    SeatNumber VARCHAR(10),
foreign key(FlightID) references Flights(FlightID)
);

INSERT INTO Passengers VALUES
(1, 'Ravi', 34, 1, '12A'),
(2, 'Meena', 29, 2, '14B'),
(3, 'Ali', 45, 3, '10C'),
(4, 'Sara', 31, 4, '15D'),
(5, 'John', 38, 5, '9A'),
(6, 'Priya', 26, 6, '11B'),
(7, 'Tom', 50, 7, '13C'),
(8, 'Raj', 42, 8, '8D'),
(9, 'Nina', 36, 9, '7A'),
(10, 'Amit', 33, 10, '6B');
select * from Passengers

select * from Flights
join Passengers
on Flights.FlightID = Passengers.PassengerID