
CREATE DATABASE VideoRentalStore;
USE VideoRentalStore;

-- Movies table
CREATE TABLE Movies (
    MovieID INT PRIMARY KEY,
    Title NVARCHAR(255) NOT NULL,
    Genre NVARCHAR(50) NOT NULL,
    Format NVARCHAR(10) NOT NULL
);


INSERT INTO Movies (MovieID, Title, Genre, Format) VALUES
(1, 'The Matrix', 'Action', 'DVD'),
(2, 'Inception', 'Adventure', 'DVD'),
(3, 'Toy Story', 'Comedy', 'VCD'),
(4, 'Jurassic Park', 'Adventure', 'DVD'),
(5, 'The Dark Knight', 'Action', 'VCD'),
(6, 'Forrest Gump', 'Adventure', 'VHS'),
(7, 'Avatar', 'Adventure', 'DVD'),
(8, 'Titanic', 'Adventure', 'DVD'),
(9, 'Finding Nemo', 'Comedy', 'VCD'),
(10, 'Gladiator', 'Action', 'DVD'),
(11, 'Shrek', 'Comedy', 'VCD'),
(12, 'Braveheart', 'Action', 'VHS'),
(13, 'The Godfather', 'Action', 'DVD'),
(14, 'Pulp Fiction', 'Adventure', 'DVD'),
(15, 'The Lion King', 'Comedy', 'VHS');

SELECT * FROM Movies;

-- Members table
CREATE TABLE Members (
    MemberID INT PRIMARY KEY,
    Name NVARCHAR(255) NOT NULL,
    PhoneNumber NVARCHAR(15) UNIQUE NOT NULL,
    MemberType NVARCHAR(10) CHECK (MemberType IN ('Golden', 'Bronze')),
    CreditCardNumber NVARCHAR(16),
    FavoriteGenre NVARCHAR(50)
);


INSERT INTO Members (MemberID, Name, PhoneNumber, MemberType, CreditCardNumber, FavoriteGenre) VALUES
(1, 'John Doe', '555-1234', 'Golden', '1234567812345678', 'Action'),
(2, 'Jane Smith', '555-5678', 'Bronze', NULL, 'Comedy'),
(3, 'Emily Johnson', '555-8765', 'Golden', '8765432187654321', 'Adventure'),
(4, 'Michael Brown', '555-4321', 'Bronze', NULL, 'Action'),
(5, 'Jessica Davis', '555-2468', 'Golden', '1357924681357924', 'Comedy'),
(6, 'David Wilson', '555-1357', 'Bronze', NULL, 'Comedy'),
(7, 'Sarah Miller', '555-9753', 'Golden', '2468135792468135', 'Adventure'),
(8, 'Chris Taylor', '555-8642', 'Bronze', NULL, 'Action'),
(9, 'Patricia Anderson', '555-1359', 'Golden', '3579246813579246', 'Comedy'),
(10, 'Linda Thomas', '555-8640', 'Bronze', NULL, 'Adventure'),
(11, 'Robert Harris', '555-8641', 'Golden', '4681357924681357', 'Adventure'),
(12, 'Barbara Jackson', '555-0864', 'Bronze', NULL, 'Comedy'),
(13, 'Paul White', '555-0357', 'Golden', '5792468135792468', 'Action'),
(14, 'Elizabeth Lewis', '555-0246', 'Bronze', NULL, 'Animation'),
(15, 'Jennifer Walker', '555-6420', 'Golden', '6813579246813579', 'Comedy');

SELECT * FROM Members;

--  Dependents table
CREATE TABLE Dependents (
    Name NVARCHAR(255) NOT NULL,
    MemberID INT NOT NULL,
    PRIMARY KEY (Name, MemberID),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);


INSERT INTO Dependents (Name, MemberID) VALUES
('Alice Doe', 1),
('Bob Smith', 2),
('Charlie Johnson', 3),
('Daisy Brown', 4),
('Evan Davis', 5),
('Fiona Wilson', 6),
('George Miller', 7),
('Hannah Taylor', 8),
('Isaac Anderson', 9),
('Jack Thomas', 10),
('Kylie Harris', 11),
('Liam Jackson', 12),
('Mia White', 13),
('Noah Lewis', 14),
('Olivia Walker', 15);

SELECT * FROM Dependents;

--  Rentals table
CREATE TABLE Rentals (
    RentalID INT PRIMARY KEY,
    MovieID INT FOREIGN KEY REFERENCES Movies(MovieID),
    MemberID INT FOREIGN KEY REFERENCES Members(MemberID),
    DependentName NVARCHAR(255), -- Nullable field for dependents
    DependentMemberID INT,        -- Nullable field for dependents
    RentalDate DATETIME NOT NULL,
    ReturnDate DATETIME,
    FOREIGN KEY (DependentName, DependentMemberID) REFERENCES Dependents(Name, MemberID)
);


INSERT INTO Rentals (RentalID, MovieID, MemberID, DependentName, DependentMemberID, RentalDate, ReturnDate) VALUES
(1, 1, 1, 'Alice Doe', 1, '2024-08-01', NULL),
(2, 2, 1, 'Alice Doe', 1, '2024-08-02', NULL),
(3, 3, 2, 'Bob Smith', 2, '2024-08-03', NULL),
(4, 4, 3, 'Charlie Johnson', 3, '2024-08-01', NULL),
(5, 5, 4, 'Daisy Brown', 4, '2024-08-02', NULL),
(6, 6, 5, 'Evan Davis', 5, '2024-08-03', NULL),
(7, 7, 6, 'Fiona Wilson', 6, '2024-08-01', NULL),
(8, 8, 7, 'George Miller', 7, '2024-08-02', NULL),
(9, 9, 8, 'Hannah Taylor', 8, '2024-08-03', NULL),
(10, 10, 9, 'Isaac Anderson', 9, '2024-08-01', NULL),
(11, 11, 10, 'Jack Thomas', 10, '2024-08-02', NULL),
(12, 12, 11, 'Kylie Harris', 11, '2024-08-03', NULL),
(13, 13, 12, 'Liam Jackson', 12, '2024-08-01', NULL),
(14, 14, 13, 'Mia White', 13, '2024-08-02', NULL),
(15, 15, 14, 'Noah Lewis', 14, '2024-08-03', NULL);

SELECT * FROM Rentals;


-- Query to list all movies in the inventory
SELECT 
    MovieID, 
    Title, 
    Genre, 
    Format
FROM 
    Movies;


-- Replace '555-1234' with the desired phone number for the specific customer
SELECT 
    M.Title, 
    M.Genre, 
    M.Format, 
    R.RentalDate, 
    R.ReturnDate
FROM 
    Rentals R
INNER JOIN 
    Movies M ON R.MovieID = M.MovieID
INNER JOIN 
    Members MB ON R.MemberID = MB.MemberID
WHERE 
    MB.PhoneNumber = '555-1234';

-- Query to list all golden members along with their credit card information
SELECT 
    MemberID, 
    Name, 
    PhoneNumber, 
    CreditCardNumber
FROM 
    Members
WHERE 
    MemberType = 'Golden';

-- Query to find the total number of rentals for each movie
SELECT 
    M.MovieID, 
    M.Title, 
    COUNT(R.RentalID) AS TotalRentals
FROM 
    Movies M
LEFT JOIN 
    Rentals R ON M.MovieID = R.MovieID
GROUP BY 
    M.MovieID, 
    M.Title
ORDER BY 
    TotalRentals DESC;

-- Query to list customers who have reached their rental limit
WITH RentalCounts AS (
    SELECT 
        R.MemberID, 
        MB.Name, 
        MB.MemberType, 
        COUNT(R.RentalID) AS RentalCount
    FROM 
        Rentals R
    INNER JOIN 
        Members MB ON R.MemberID = MB.MemberID
    WHERE 
        R.ReturnDate IS NULL
    GROUP BY 
        R.MemberID, 
        MB.Name, 
        MB.MemberType
)
SELECT 
    RC.MemberID, 
    RC.Name, 
    RC.MemberType, 
    RC.RentalCount
FROM 
    RentalCounts RC
WHERE 
    (RC.MemberType = 'Golden' AND RC.RentalCount >= 2) OR
    (RC.MemberType = 'Bronze' AND RC.RentalCount >= 1);


