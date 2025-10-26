CREATE DATABASE MovieTicketBooking;
USE MovieTicketBooking;


CREATE TABLE User (                                                               # Users Table
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15) UNIQUE NOT NULL
);
desc User;
INSERT INTO User(Name, Email, Phone) VALUES 
('Chandrika', 'chandrika@gmail.com', '9876543210'),
('Vijay', 'vijay@gmail.com', '8765432109'),
('Arjun', 'arjun@gmail.com', '7654321098'),
('Chikku', 'chikku@gmail.com', '6543210987'),
('Bhaskar', 'bhaskar@gmail.com', '5432109876'),
('Pinky', 'pinky@gmail.com', '4321098765'),
('Chintu', 'chintu@gmail.com', '3210987654'),
('Uditha', 'uditha@gmail.com', '2109876543'),
('Komali', 'komali@gmail.com', '1098765432'),
('Rahul', 'rahul@gmail.com', '1987654321');
SELECT * FROM User; 

CREATE TABLE Movies (                                                             # Movies Table
    MovieID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Genre VARCHAR(50),
    Duration INT CHECK (Duration > 0), 
    ReleaseDate DATE
);
DESC Movies;

INSERT INTO Movies (Title, Genre, Duration, ReleaseDate) VALUES 
('Mr. Perfect', 'Romance', 145, '2011-04-22'),
('Orange', 'Romance', 160, '2010-11-26'),
('July', 'Thriller', 152, '2012-07-04'),
('Seethama Vakitlo Sirimalle Chettu', 'Family', 159, '2013-01-11'),
('Devara', 'Action', 170, '2024-10-10'),
('Dear Comrade', 'Romance', 169, '2019-07-26'),
('Geetha Govindam', 'Romance', 142, '2018-08-15'),
('Dragon', 'Sci-Fi', 180, '2025-05-30'),
('Love Today', 'Drama', 154, '2022-11-04'),
('Joe', 'Drama', 136, '2023-12-15');
DELETE FROM Movies WHERE MovieID > 10;
SELECT * FROM Movies;



CREATE TABLE Theaters (                                                      # Theaters Table
    TheaterID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Location VARCHAR(255) NOT NULL,
    Capacity INT CHECK (Capacity > 0)
);
DESC Theaters;

INSERT INTO Theaters (Name, Location, Capacity) VALUES 
('Siva Theater', 'Nandyal', 250),
('Lakshmi Cinemas', 'Nandyal', 300),
('Raghavendra Theater', 'Nandyal', 280),
('Raj Cinemas', 'Kurnool', 350),
('Prasanna 70MM', 'Kurnool', 400),
('PVR Cinemas', 'Hyderabad', 500),
('INOX GVK Mall', 'Hyderabad', 450),
('Sudarshan 35MM', 'Hyderabad', 320),
('Asian Cineplex', 'Hyderabad', 480),
('AMB Cinemas', 'Hyderabad', 600);
DELETE FROM Theaters WHERE TheaterID > 10;
SELECT * FROM Theaters;



CREATE TABLE Booking (                                                          #Bookings Table
    BookingID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT,
    MovieID INT,
    TheaterID INT,
    BookingDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    SeatsBooked INT CHECK (SeatsBooked > 0),
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    FOREIGN KEY (MovieID) REFERENCES Movies(MovieID) ON DELETE CASCADE,
    FOREIGN KEY (TheaterID) REFERENCES Theaters(TheaterID) ON DELETE CASCADE
);
DESC Booking;

INSERT INTO Booking (UserID, MovieID, TheaterID, SeatsBooked) VALUES 
(1, 5, 2, 3),  
(2, 3, 4, 2),  
(3, 7, 1, 4),  
(4, 2, 3, 1),  
(5, 9, 5, 2),  
(6, 1, 6, 5),  
(7, 8, 7, 3),  
(8, 10, 8, 6),  
(9, 4, 9, 2),  
(10, 6, 10, 4);
SELECT * FROM Booking;

CREATE TABLE Showtimes (
    ShowtimeID INT AUTO_INCREMENT PRIMARY KEY,
    MovieID INT,
    TheaterID INT,
    ShowDate DATE NOT NULL,
    ShowTime TIME NOT NULL,
    FOREIGN KEY (MovieID) REFERENCES Movies(MovieID) ON DELETE CASCADE,
    FOREIGN KEY (TheaterID) REFERENCES Theaters(TheaterID) ON DELETE CASCADE
);
DESC Showtimes;

INSERT INTO Showtimes (MovieID, TheaterID, ShowDate, ShowTime) VALUES 
(1, 2, '2024-03-15', '18:30:00'),  -- Mr. Perfect at Lakshmi Cinemas (Nandyal)
(2, 3, '2024-03-15', '20:00:00'),  -- Orange at Raghavendra Theater (Nandyal)
(3, 4, '2024-03-16', '19:45:00'),  -- July at Raj Cinemas (Kurnool)
(4, 5, '2024-03-16', '22:00:00'),  -- SVSC at Prasanna 70MM (Kurnool)
(5, 6, '2024-03-17', '16:00:00'),  -- Devara at PVR Cinemas (Hyderabad)
(6, 7, '2024-03-17', '18:15:00'),  -- Dear Comrade at INOX GVK Mall (Hyderabad)
(7, 8, '2024-03-18', '20:30:00'),  -- Geetha Govindam at Sudarshan 35MM (Hyderabad)
(8, 9, '2024-03-18', '21:00:00'),  -- Dragon at Asian Cineplex (Hyderabad)
(9, 10, '2024-03-19', '17:45:00'), -- Love Today at AMB Cinemas (Hyderabad)
(10, 1, '2024-03-19', '19:00:00'); -- Joe at Siva Theater (Nandyal)
DELETE FROM Showtimes WHERE ShowtimeID > 10;
SELECT * FROM Showtimes;

CREATE TABLE Reviews (
    ReviewID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT,
    MovieID INT,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    ReviewText TEXT,
    ReviewDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users1(UserID) ON DELETE CASCADE,
    FOREIGN KEY (MovieID) REFERENCES Movies(MovieID) ON DELETE CASCADE
);
DESC Reviews;

INSERT INTO Reviews (UserID, MovieID, Rating, ReviewText) VALUES 
(1, 5, 5, 'Amazing action scenes and great story!'),
(2, 3, 4, 'Good thriller, but a bit slow in the middle.'),
(3, 7, 5, 'Loved the romance and music!'),
(4, 2, 3, 'Decent movie, but expected a better climax.'),
(5, 9, 4, 'Very emotional and well-acted.'),
(6, 1, 5, 'A perfect family entertainer.'),
(7, 8, 2, 'Did not like the sci-fi elements.'),
(8, 10, 5, 'One of the best dramas in recent years.'),
(9, 4, 3, 'Good performances but predictable plot.'),
(10, 6, 4, 'Refreshing love story with great chemistry.');
DELETE FROM Reviews WHERE ReviewID > 10;
SELECT * FROM Reviews; 

CREATE TABLE Tickets (
    TicketID INT AUTO_INCREMENT PRIMARY KEY,
    BookingID INT,
    SeatNumber VARCHAR(10) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (BookingID) REFERENCES Booking(BookingID) ON DELETE CASCADE
);
DESC Tickets;

INSERT INTO Tickets (BookingID, SeatNumber, Price) VALUES 
(1, 'A1', 200.00),
(1, 'A2', 200.00),
(1, 'A3', 200.00),
(2, 'B5', 180.00),
(2, 'B6', 180.00),
(3, 'C3', 250.00),
(3, 'C4', 250.00),
(3, 'C5', 250.00),
(3, 'C6', 250.00),
(4, 'D1', 150.00),
(5, 'E2', 300.00),
(5, 'E3', 300.00),
(6, 'F1', 400.00),
(6, 'F2', 400.00),
(6, 'F3', 400.00),
(6, 'F4', 400.00),
(6, 'F5', 400.00),
(7, 'G7', 220.00),
(7, 'G8', 220.00),
(8, 'H3', 280.00),
(8, 'H4', 280.00),
(8, 'H5', 280.00),
(8, 'H6', 280.00),
(8, 'H7', 280.00),
(8, 'H8', 280.00),
(9, 'I9', 260.00),
(9, 'I10', 260.00),
(10, 'J1', 320.00),
(10, 'J2', 320.00),
(10, 'J3', 320.00),
(10, 'J4', 320.00);
SELECT * FROM Tickets;

CREATE TABLE Payment_1 (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentMethod VARCHAR(50),
    PaymentStatus VARCHAR(20),
    PaymentDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users1(UserID) ON DELETE CASCADE
);
DESC Payment_1;
INSERT INTO Payment_1 (UserID, Amount, PaymentMethod, PaymentStatus) VALUES  
(1, 500.00, 'Credit Card', 'Completed'),  
(2, 300.00, 'UPI', 'Completed'),  
(3, 750.00, 'Debit Card', 'Pending'),  
(4, 200.00, 'Cash', 'Completed'),  
(5, 450.00, 'Net Banking', 'Completed'),  
(6, 600.00, 'UPI', 'Failed'),  
(7, 350.00, 'Credit Card', 'Completed'),  
(8, 900.00, 'Debit Card', 'Completed'),  
(9, 250.00, 'UPI', 'Pending'),  
(10, 700.00, 'Net Banking', 'Completed');  
SELECT * FROM Payment_1;

SELECT User.UserID, User.Name, Booking.BookingID, Booking.SeatsBooked, Booking.BookingDate 
FROM User 
INNER JOIN Booking ON User.UserID = Booking.UserID;

SELECT User.UserID, User.Name, Payment_1.PaymentID, Payment_1.Amount, Payment_1.PaymentStatus
FROM User;

SELECT Booking.BookingID, User.Name, Movies.Title, Booking.SeatsBooked
FROM Booking
RIGHT JOIN User ON Booking.UserID = User.UserID
JOIN Movies ON Booking.MovieID = Movies.MovieID;


SELECT Name, Email 
FROM User
WHERE UserID IN (SELECT UserID FROM Payment_1 WHERE Amount > 500);


SELECT Name, Email, 
       (SELECT SUM(Amount) FROM Payment_1 WHERE Payment_1.UserID = User.UserID) AS Total_Spent
FROM User;


SELECT 
    User.Name AS UserName, 
    Movies.Title AS MovieTitle, 
    Booking.BookingDate, 
    Booking.SeatsBooked
FROM Booking
INNER JOIN User ON Booking.UserID = User.UserID
INNER JOIN Movies ON Booking.MovieID = Movies.MovieID;

SELECT 
    Movies.Title, 
    Showtimes.ShowDate, 
    Showtimes.ShowTime, 
    Theaters.Name AS TheaterName
FROM Movies
LEFT JOIN Showtimes ON Movies.MovieID = Showtimes.MovieID
LEFT JOIN Theaters ON Showtimes.TheaterID = Theaters.TheaterID;

SELECT 
    Theaters.Name AS TheaterName, 
    Movies.Title AS MovieTitle, 
    Showtimes.ShowDate, 
    Showtimes.ShowTime
FROM Movies
RIGHT JOIN Showtimes ON Movies.MovieID = Showtimes.MovieID
RIGHT JOIN Theaters ON Showtimes.TheaterID = Theaters.TheaterID;

SELECT u.UserID, u.Name, u.Email, b.BookingID, b.MovieID, b.TheaterID, b.SeatsBooked
FROM Users u
LEFT JOIN Booking b ON u.UserID = b.UserID

UNION

SELECT u.UserID, u.Name, u.Email, b.BookingID, b.MovieID, b.TheaterID, b.SeatsBooked
FROM Users u
RIGHT JOIN Booking b ON u.UserID = b.UserID;

SELECT * FROM Movies 
WHERE Duration = (SELECT MAX(Duration) FROM Movies);

SELECT Name, Email FROM User
WHERE UserID IN (
    SELECT UserID FROM Booking WHERE SeatsBooked > 3
);

SELECT Title FROM Movies
WHERE MovieID IN (
    SELECT MovieID FROM Showtimes WHERE ShowDate = '2024-03-15'
);

SELECT Title, 
       (SELECT AVG(Price) FROM Tickets WHERE BookingID IN 
        (SELECT BookingID FROM Booking WHERE Booking.MovieID = Movies.MovieID)) AS AvgPrice
FROM Movies;
