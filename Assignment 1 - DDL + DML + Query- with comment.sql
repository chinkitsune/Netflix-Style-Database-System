
-- Group 6
-- Group member: Raiyan, Chen Jiaying,Cui Cindy, Dunduri-Mutore Karelle, Goatcher Sean, Vanegas Parra Jorge Luis,
-- Course: 26W_CST2355  303 assignment 1
-- Description: SQL

-- DDL
DROP TABLE IF EXISTS WatchHistory;
DROP TABLE IF EXISTS Content;
DROP TABLE IF EXISTS Users;
DROP TABLE IF EXISTS Genres;
DROP TABLE IF EXISTS Countries;
DROP TABLE IF EXISTS Languages;
DROP TABLE IF EXISTS Directors;
DROP TABLE IF EXISTS SubscriptionPlans;

CREATE TABLE SubscriptionPlans ( 
 PlanID INT IDENTITY PRIMARY KEY NOT NULL, 
 PlanName VARCHAR (20) NOT NULL, --Basic, Standard, Premium, Family, Student, Annual Basic, Annual Premium, Trial, Weekly, Rental.
 Price MONEY NOT NULL,
 MaxDevices INT NOT NULL
 );

CREATE TABLE Genres (
 GenreID INT IDENTITY PRIMARY KEY NOT NULL,
 GenreName VARCHAR(30) NOT NULL
 );

CREATE TABLE Languages (
 LanguageID INT IDENTITY PRIMARY KEY NOT NULL,
 LanguageName VARCHAR (15)NOT NULL
 );

CREATE TABLE Countries (
 CountryID INT IDENTITY PRIMARY KEY NOT NULL,
 CountryName VARCHAR(30) NOT NULL
 );

CREATE TABLE Users ( 
 UserID INT IDENTITY PRIMARY KEY NOT NULL,
 UserName VARCHAR (20) NOT NULL,
 FirstName VARCHAR (30) NOT NULL,
 LastName VARCHAR (30) NOT NULL,
 Email VARCHAR (50) NOT NULL,
 LanguageID INT NOT NULL,
 CountryID INT NOT NULL,
 PlanID INT NOT NULL,  -- must have a plan when a user created
 FOREIGN KEY (CountryID) REFERENCES Countries(CountryID),
 FOREIGN KEY (LanguageID) REFERENCES Languages(LanguageID),
 FOREIGN KEY (PlanID) REFERENCES SubscriptionPlans(PlanID) 
 );

CREATE TABLE Directors (
 DirectorID INT IDENTITY PRIMARY KEY NOT NULL,
 DirectorName VARCHAR (40) NOT NULL,
 Age INT
 );

CREATE TABLE Content (
 ContentID INT IDENTITY PRIMARY KEY NOT NULL,
 Title VARCHAR(100) NOT NULL,
 ReleaseDate DATE,
 ContentType VARCHAR(10), -- Movie or Series
 Description TEXT,
 DirectorID INT NOT NULL,
 LanguageID INT NOT NULL,
 GenreID INT NOT NULL,
 FOREIGN KEY (DirectorID) REFERENCES Directors(DirectorID),
 FOREIGN KEY (LanguageID) REFERENCES Languages(LanguageID),
 FOREIGN KEY (GenreID) REFERENCES Genres(GenreID)
);

CREATE TABLE WatchHistory (
 WatchHistoryID INT IDENTITY PRIMARY KEY NOT NULL,
 HistoryDate DATE NOT NULL,
 UserID INT NOT NULL,
 ContentID INT NOT NULL,
 FOREIGN KEY (UserID) REFERENCES Users(UserID),
 FOREIGN KEY (ContentID) REFERENCES Content(ContentID)
);


-- DML
Insert into Languages
Values
('English'),
('French'),
('Spanish'),
('Portuguese'),
('Chinese'),
('Japanese'),
('German'),
('Italian'),
('Russian'),
('Korean');

Insert into Genres
Values
('Sci-Fi'),
('Horror'),
('Thrillers'),
('Sports'),
('Anime'),
('Romance'),
('Classic'),
('Fantasy'),
('Children and Family'),
('Documentaries');

Insert into Countries
Values
('USA'),
('France'),
('Spain'),
('Brazil'),
('China'),
('Japan'),
('Germany'),
('Italy'),
('Russia'),
('Korea');

Insert into Directors
Values
('Christopher Nolan', 55),
('Lauren Schmidt', 47),
('Andrew Stanton', 60),
('James Wan', 48),
('Jason Hehir', 49),
('Damien Chazelle', 41),
('Hayato Date', 63),
('Álex Pina', 58),
('John G. Avildsen',Null),
('Francis Ford Coppola', 86);

insert into SubscriptionPlans
values
('Basic', 12.99, 2 ),
('Standard', 18.99 , 2),
('Premium', 23.99, 4),
('Family', 30.99, 5),
('Student', 10.99, 1),
('Annual Basic', 90.88, 2),
('Annual Premium', 270.88, 4),
('Weekly', 8.99, 1 ),
('Rental', 5.99, 1 ),
('Trial', 0.00, 1);


Insert into Users
Values 
('cbuntu','Charlotte','Belleair', 'cbuntu@yahoo.com',2,2,5),
('AndyBu','Andrew','Bush', 'AndrewJunior@gmail.com',5,5,9),
('Tork','Mark','Torres', 'Mark123@gmail.com',9,9,3),
('Coke','Kenny','Cooper', 'Kenny12@outlook.com',3,3,1),
('Jobson','Jordy','Gibson', 'Jordymartins@outlook.com',1,1,4),
('Salen','Santiana','Lennon', 'Santi@gmail.com',4,4,10),
('Milu','Luna','Miller', 'luna987@yahoo.com',10,10,8),
('Nat23','Nathalie','Bonilla', 'Nathalie_12@gmail.com',8,8,6),
('Bellisima','Bella','Grant', 'Bellscorner@yahoo.fr',6,6,5),
('Nikha','Nicholas','Khalo', 'NicholasFlamel@outlook.ca',7,7,2),
('Pogba8','Paul','Pogba', 'paulbigirindavyi@gmail.ca',4,4,5),
('Humy','Sammy','Hughes', 'SammyKazungu@yahoo.fr',8,8,10),
('Tom25','Tommy','Franklin', 'TommyT@yahoo.ca',1,1,7),
('Mora','Rachel','Morris', 'Rachelm15@gmail.com',10,10,1),
('Nancy03','Nancy','Stone', 'Ndrew123@yahoo.com',3,3,8),
('Marli','Marvin','Livingstone', 'marvin_lee@gmail.com',6,6,3),
('Helda','Helena','Davis', 'helena.martin@yahoo.com',9,9,4),
('Dito','Diego','Torres', 'diegosantos@outlook.com',2,2,6),
('Soma','Sophie','Maguire', 'sophie_rose@gmail.com',7,7,9),
('JFrost','Jasper','Frost', 'jasperwoods@yahoo.ca',5,5,2);

Insert into Content
Values
('Inception', '2010-07-16','Movie',
 'A thief who steals corporate secrets through dream-sharing technology.',1,8,1),
 ('Oppenheimer', '2023-07-21','Movie',
 'A dramatization of the life story of J. Robert Oppenheimer, the physicist who had a large hand in the development of the atomic bombs that brought an end to World War II.',1,8,10),
('Interstellar', '2014-11-7','Movie',
 'When Earth becomes uninhabitable in the future, a farmer and ex-NASA pilot, Joseph Cooper, is tasked to pilot a spacecraft, along with a team of researchers, to find a new planet for humans.',1,8,1),
('The Witcher', '2019-12-20','Series',
 'A mutated monster hunter struggles to find his place in a world of beasts and men.',2,7,8),
('Finding Nemo', '2003-05-30','Movie',
 'A timid clownfish sets out on a journey to rescue his son.',3,1,9),
('The Conjuring', '2013-07-19','Movie',
 'Paranormal investigators help a family terrorized by a dark presence.',4,10,2),
 ('Aquaman', '2018-11-26','Movie',
 'Arthur Curry, the human-born heir to the underwater kingdom of Atlantis, goes on a quest to prevent a war between the worlds of ocean and land.',4,1,5),
('The Last Dance', '2020-04-19','Series',
 'A documentary series about Michael Jordan and the 1997–98 Chicago Bulls.',5,2,10),
('La La Land', '2016-12-09','Movie',
 'A jazz musician and an aspiring actress fall in love while pursuing their dreams.',6,4,6),
('Naruto', '2002-10-03','Series',
 'A young ninja seeks recognition and dreams of becoming Hokage.',7,9,5),
('Money Heist', '2017-05-02','Series',
 'A criminal mastermind plans the biggest heist in history.',8,6,3),
('Rocky', '1976-11-21','Movie',
 'A small-time boxer gets a chance at the world heavyweight championship.',9,3,4),
('The Godfather', '1972-03-24','Movie',
 'The aging patriarch of an organized crime dynasty transfers control to his son.',10,5,7);

 Insert into WatchHistory
Values
('2026-01-03', 1, 1),
('2026-01-23', 1, 5),
('2026-01-09', 1, 2),
('2026-01-28', 1, 3),
('2026-01-22', 2, 4),
('2026-01-07', 2, 5),
('2026-01-06', 3, 7),
('2026-01-24', 3, 8),
('2026-01-25', 3, 9),
('2026-01-09', 4, 10),
('2026-01-09', 4, 10),
('2026-01-11', 4, 6),
('2026-01-11', 4, 6),
('2026-01-27', 4, 9),
('2026-01-09', 4, 7),
('2026-01-02', 5, 3),
('2026-01-16', 5, 1),
('2026-01-14', 5, 2),
('2026-01-06', 6, 9),
('2026-01-09', 6, 6),
('2026-01-24', 7, 4),
('2026-01-05', 7, 10),
('2026-01-13', 7, 6),
('2026-01-22', 8, 9),
('2026-01-20', 8, 1),
('2026-01-21', 8, 1),
('2026-01-27', 8, 2),
('2026-01-28', 8, 2),
('2026-01-17', 8, 3),
('2026-01-06', 9, 2),
('2026-01-13', 9, 8),
('2026-01-11', 9, 6),
('2026-01-28', 10, 10);


-- QUERY



-- query 6 Creation and use of Indexes

-- CREATE non-cluster index
CREATE NONCLUSTERED INDEX IX_WatchHistory_UserID_g6
ON WatchHistory(UserID);

--drop index syntax if needed
DROP INDEX  IX_WatchHistory_UserID_g6 ON WatchHistory;

-- query 7. query to View Execution Plans test index performance
SELECT * 
FROM Users
WHERE EXISTS (SELECT 1  FROM WatchHistory
			WHERE WatchHistory.UserID = Users.UserID);


SELECT UserName, COUNT(*) AS WatchCount
FROM WatchHistory WH
JOIN Users U ON WH.UserID = U.UserID
GROUP BY U.UserName
ORDER BY WatchCount DESC;




-- query 1 exists
-- list user watch content at least once
SELECT * 
FROM Users
WHERE EXISTS (SELECT 1  FROM WatchHistory
			WHERE WatchHistory.UserID = Users.UserID);


/*
-- query for verify
SELECT * FROM WatchHistory;
SELECT * FROM users;
SELECT USERID FROM WatchHistory
group by USERID;
*/


-- query 2 IIF function

-- if a content release after 2010, mark it as after
-- otherwise mark it as before
SELECT Title, 
IIF(ReleaseDate <= '2010-01-01', 'before', 'after') AS is_release_after_2010
FROM Content;




/*
-- query for verify
SELECT * FROM content;

*/



-- query 3 case
-- calculate unit price(price per devices)
-- when > 9.4, mark it as High
-- when 6.4 < unit price < 9.4, mark it as Medium
-- when unit price < 6.4, mark it as low
SELECT *,
CASE
	WHEN Price/ Maxdevices > 9.4 THEN 'High'
	WHEN Price/ Maxdevices  > 6.4 THEN 'Medium'
	ELSE 'Low'     
END AS PricePerDevRank
FROM SubscriptionPlans;

/*
-- query for verify
SELECT * FROM SubscriptionPlans;
SELECT Price/ Maxdevices FROM SubscriptionPlans;
*/



-- query 4 Aggregation with ROLLUP

-- count on content watch times per user  
-- rollup will have a sum per user 
-- and then have a total sum for all users

SELECT WatchHistory.UserID, Title, count(WatchHistoryID) AS ContentWatchTimes
FROM WatchHistory
JOIN Users
On Users.UserID = WatchHistory.UserID
JOIN Content
ON Content.ContentID = WatchHistory.ContentID
GROUP BY ROLLUP(WatchHistory.UserID,Title)
ORDER BY WatchHistory.UserID;


/*
-- query for verify
SELECT * FROM content;
SELECT * FROM languages;
SELECT * FROM genres;
SELECT * FROM watchHistory;
SELECT * FROM users;
SELECT * FROM watchHistory;

SELECT * FROM watchHistory
JOIN content
ON content.contentID = watchHistory.contentID
JOIN users
On users.userID = watchHistory.userID;
*/





-- query 5 Aggregation with CUBE

-- count on content watch times per user  
-- CUBE will have a sum per user 
-- ALSO have a total sum for  each content 

SELECT WatchHistory.UserID, Title, count(WatchHistoryID) AS ContentWatchTimes
FROM WatchHistory
JOIN Users
On Users.UserID = WatchHistory.UserID
JOIN Content
ON Content.ContentID = WatchHistory.ContentID
GROUP BY CUBE(WatchHistory.UserID,Title)
ORDER BY WatchHistory.UserID;



-- query 8 ROW_NUMBER() function

-- list the fifth earliest content
SELECT * 
FROM
(SELECT Title, ReleaseDate,
ROW_NUMBER() OVER(ORDER BY ReleaseDate) AS RowNum
FROM Content) con
WHERE RowNum = 5;



/*
-- query for verify
SELECT * FROM CONTENT
ORDER BY ReleaseDate;
*/



-- query 9 RANK() function
-- dividing users by country 
-- then rank users according to the substription plan's plan, 

SELECT UserName, Price,CountryName,
RANK() OVER(PARTITION BY Users.CountryID ORDER BY Price DESC)
AS User_rank
FROM Users
JOIN SubscriptionPlans
ON SubscriptionPlans.PlanID = Users.PlanID
JOIN Countries
ON Countries.CountryID = Users.CountryID;


/*
-- query for verify
SELECT UserName, PlanName, Price,CountryName
FROM Users
JOIN SubscriptionPlans
ON SubscriptionPlans.PlanID = Users.PlanID
JOIN Countries
ON Countries.CountryID = Users.CountryID;
*/



--task 10 At least 4 Stored Procedures

-- Procedures 1
-- When provided with user ID, Procedures returns infomation of user
-- including the price of subsription plan

CREATE OR ALTER PROCEDURE usp_GetPlanPriceByUsuer
    @UserID INT
AS
BEGIN
    SELECT UserID, UserName, FirstName, Email, Users.PlanID, Price 
	FROM Users
	JOIN SubscriptionPlans
	ON SubscriptionPlans.PlanID = Users.PlanID
	WHERE UserID = @UserID;

END;
GO

EXEC  usp_GetPlanPriceByUsuer @UserID = 8;



-- Procedures 2
-- When provided with user ID, Procedures returns infomation of user
-- including the price of subsription plan

CREATE OR ALTER PROCEDURE usp_GetContentByDirector
    @DirectorID INT
AS
BEGIN

    SELECT ContentID, Title, ReleaseDate, ContentType, Description, Content.DirectorID, DirectorName, Age 
	FROM Content
	JOIN Directors
	ON Directors.DirectorID = Content.DirectorID
	WHERE Content.DirectorID = @DirectorID;

END;
GO

EXEC  usp_GetContentByDirector @DirectorID = 1;



-- Procedures 3
-- When provided with user ID, Procedures returns infomation of user watch history information

CREATE OR ALTER PROCEDURE usp_GetWatchHistoryByUser
    @UserID INT
AS
BEGIN

    SELECT WatchHistoryID, HistoryDate, Users.UserID, UserName, Email, Content.ContentID, Title
	FROM WatchHistory
	JOIN Users
	ON WatchHistory.UserID = Users.UserID
	JOIN Content
	ON WatchHistory.ContentID = Content.ContentID
	WHERE Users.UserID = @UserID;

END;
GO

EXEC  usp_GetWatchHistoryByUser @UserID = 3;



-- Procedures 4
-- When provided with ContentID, Procedures returns infomation of user watch history information

CREATE OR ALTER PROCEDURE usp_GetWatchHistoryByContent
    @ContentID INT
AS
BEGIN

    SELECT WatchHistoryID, HistoryDate, Users.UserID, UserName, Email, Content.ContentID, Title
	FROM WatchHistory
	JOIN Users
	ON WatchHistory.UserID = Users.UserID
	JOIN Content
	ON WatchHistory.ContentID = Content.ContentID
	WHERE WatchHistory.ContentID = @ContentID;

END;
GO

EXEC  usp_GetWatchHistoryByContent @ContentID = 8;




-- task 11  At least 4 User-Defined Functions (UDFs)

-- Function 1
-- WHEN provided with ContentID
-- return the total users watch times of the content

CREATE OR ALTER FUNCTION udfGetTotalWatchTimesByContent(  
    @ContentID INT
)
RETURNS INT 
AS
BEGIN

	DECLARE @TotalWatchTimes INT;

	SELECT @TotalWatchTimes = COUNT(WatchHistoryID)
	FROM WatchHistory
	WHERE ContentID  = @ContentID
	GROUP BY ContentID;

	RETURN ISNULL(@TotalWatchTimes, 0);

END;
GO

SELECT 3 AS ContentID, dbo.udfGetTotalWatchTimesByContent(3) AS TotalWatchTimes;




-- Function 2
-- WHEN provided with DirectorID
-- return the total users watch times, covering all the content under the director's name

CREATE OR ALTER FUNCTION udfGetTotalWatchTimesByDirector(  
    @DirectorID INT
)
RETURNS INT 
AS
BEGIN

	DECLARE @TotalWatchTimes INT;

	SELECT @TotalWatchTimes = COUNT(WatchHistoryID)
	FROM WatchHistory
	JOIN Content
	ON Content.ContentID = WatchHistory.ContentID
	JOIN Directors
	ON Content.DirectorID = Directors.DirectorID
	WHERE Directors.DirectorID = @DirectorID 
	GROUP BY DirectorName;

	RETURN ISNULL(@TotalWatchTimes, 0);
END;
GO

SELECT 4 AS DirectorID, dbo.udfGetTotalWatchTimesByDirector(4) AS TotalWatchTimes;




-- Function 3
-- WHEN provided with LanguageID
-- return the total users watch times, covering all the content of that language
CREATE OR ALTER FUNCTION udfGetTotalWatchTimesByLanguage(  
    @LanguageID INT
)
RETURNS INT 
AS
BEGIN
	DECLARE @TotalWatchTimes INT;

	SELECT @TotalWatchTimes = COUNT(WatchHistoryID)
	FROM WatchHistory
	JOIN Content
	ON Content.ContentID = WatchHistory.ContentID
	JOIN Languages
	ON Content.LanguageID = Languages.LanguageID
	WHERE Languages.LanguageID  = @LanguageID
	GROUP BY LanguageName;

	RETURN ISNULL(@TotalWatchTimes, 0);


END;
GO

SELECT 1 AS LanguageID, dbo.udfGetTotalWatchTimesByLanguage(1) AS TotalWatchTimes;




-- Function 4
-- WHEN provided with CountryID
-- return the total number of paid users(plan price > 0)

CREATE OR ALTER FUNCTION udfGetTotalPaidUserByCountry(
	@CountryID INT
)
RETURNS INT
AS
BEGIN
	DECLARE @TotalPaidUser INT;

	SELECT @TotalPaidUser = COUNT(UserID) 
	FROM Users
	JOIN SubscriptionPlans
	ON SubscriptionPlans.PlanID = Users.PlanID
	JOIN Countries
	ON Countries.CountryID = Users.CountryID
	WHERE Users.CountryID = @CountryID AND Price > 0
	GROUP BY CountryName;

	RETURN @TotalPaidUser

END;
GO


SELECT 8 AS CountryID, dbo.udfGetTotalPaidUserByCountry(8) AS TotalPaidUser;



EXEC SP_HELP "CONTENT";

--does not support
--USE free-sq-db-6356274;

