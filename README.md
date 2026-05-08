# Netflix-Style Database System

A comprehensive SQL Server (T-SQL) database system designed to model a Netflix-like streaming platform. This project implements a complete relational database with tables for users, content, subscription plans, watch history, and more, along with advanced SQL features including stored procedures, user-defined functions, and query optimization techniques.

## Features

### Database Schema
- **Users**: Manage user profiles with language and country preferences
- **Subscription Plans**: Track various subscription tiers with pricing and device limits
- **Content**: Store movies and TV series with metadata (directors, genres, languages)
- **Genres**: Categorize content by genre
- **Languages**: Support for multiple languages
- **Countries**: Geographic information for users
- **Directors**: Track content creators
- **Watch History**: Record user viewing activity with timestamps

### Advanced SQL Capabilities
- **Stored Procedures**: 4 procedures for common operations
  - `usp_GetPlanPriceByUser`: Retrieve user subscription details
  - `usp_GetContentByDirector`: Get all content by a specific director
  - `usp_GetWatchHistoryByUser`: View watch history for a user
  - `usp_GetWatchHistoryByContent`: See all users who watched specific content

- **User-Defined Functions**: 4 functions for analytics
  - `udfGetTotalWatchTimesByContent`: Calculate total views for content
  - `udfGetTotalWatchTimesByDirector`: Aggregate views by director
  - `udfGetTotalWatchTimesByLanguage`: Analyze views by language
  - `udfGetTotalPaidUserByCountry`: Count paying users by country

- **Query Features**
  - Window functions (ROW_NUMBER, RANK)
  - Aggregate functions with ROLLUP and CUBE
  - Conditional logic with IIF and CASE statements
  - Indexing for performance optimization
  - EXISTS clauses for efficient filtering

## Installation

### Prerequisites
- SQL Server 2016 or later
- SQL Server Management Studio (SSMS) or equivalent T-SQL IDE
- Basic understanding of SQL and relational databases

### Setup Instructions

1. **Open SQL Server Management Studio**
   - Launch SSMS and connect to your SQL Server instance

2. **Create a New Database** (Optional)
   ```sql
   CREATE DATABASE NetflixStyleDB;
   USE NetflixStyleDB;
   ```

3. **Execute the Script**
   - Open the main SQL script file: `Assignment 1 - DDL + DML + Query- with comment.sql`
   - Review the comments for context
   - Execute the entire script (or sections as needed):
     - **DDL Section**: Creates all tables with proper constraints and foreign keys
     - **DML Section**: Populates tables with sample data (10 languages, 10 genres, 10 countries, 10 directors, 10 subscription plans, 20 users, 13 pieces of content, and 32 watch history records)
     - **Query Section**: Demonstrates all advanced SQL features

4. **Verify Installation**
   ```sql
   SELECT * FROM Users;
   SELECT * FROM Content;
   SELECT * FROM WatchHistory;
   ```

## Usage

### Basic Queries

**View All Users**
```sql
SELECT * FROM Users;
```

**View All Content**
```sql
SELECT * FROM Content;
```

**Check Watch History**
```sql
SELECT * FROM WatchHistory;
```

### Using Stored Procedures

**Get User Subscription Details**
```sql
EXEC usp_GetPlanPriceByUser @UserID = 1;
```

**Find All Content by a Director**
```sql
EXEC usp_GetContentByDirector @DirectorID = 1;
```

**View User Watch History**
```sql
EXEC usp_GetWatchHistoryByUser @UserID = 3;
```

**See Who Watched Specific Content**
```sql
EXEC usp_GetWatchHistoryByContent @ContentID = 5;
```

### Using User-Defined Functions

**Get Total Views for Content**
```sql
SELECT dbo.udfGetTotalWatchTimesByContent(3) AS TotalWatchTimes;
```

**Get Total Views for Director's Content**
```sql
SELECT dbo.udfGetTotalWatchTimesByDirector(1) AS TotalWatchTimes;
```

**Get Views for Language Content**
```sql
SELECT dbo.udfGetTotalWatchTimesByLanguage(1) AS TotalWatchTimes;
```

**Count Paid Users by Country**
```sql
SELECT dbo.udfGetTotalPaidUserByCountry(1) AS TotalPaidUsers;
```

### Advanced Queries

**Rank Users by Subscription Price (Partitioned by Country)**
```sql
SELECT UserName, Price, CountryName,
       RANK() OVER(PARTITION BY Users.CountryID ORDER BY Price DESC) AS User_rank
FROM Users
JOIN SubscriptionPlans ON SubscriptionPlans.PlanID = Users.PlanID
JOIN Countries ON Countries.CountryID = Users.CountryID;
```

**Find Fifth Earliest Released Content**
```sql
SELECT * 
FROM (SELECT Title, ReleaseDate,
      ROW_NUMBER() OVER(ORDER BY ReleaseDate) AS RowNum
      FROM Content) con
WHERE RowNum = 5;
```

**Content Watch Times with ROLLUP**
```sql
SELECT WatchHistory.UserID, Title, COUNT(WatchHistoryID) AS ContentWatchTimes
FROM WatchHistory
JOIN Users ON Users.UserID = WatchHistory.UserID
JOIN Content ON Content.ContentID = WatchHistory.ContentID
GROUP BY ROLLUP(WatchHistory.UserID, Title)
ORDER BY WatchHistory.UserID;
```

## Project Structure

```
Netflix-Style-Database-System/
├── README.md
└── Assignment 1 - DDL + DML + Query- with comment.sql
    ├── DDL Section (Table Definitions)
    ├── DML Section (Sample Data)
    ├── Query Section (SQL Examples)
    ├── Stored Procedures
    ├── User-Defined Functions
    └── Index Creation
```

## Database Diagram

### Core Tables
- **SubscriptionPlans** (PlanID, PlanName, Price, MaxDevices)
- **Genres** (GenreID, GenreName)
- **Languages** (LanguageID, LanguageName)
- **Countries** (CountryID, CountryName)
- **Directors** (DirectorID, DirectorName, Age)
- **Users** (UserID, UserName, FirstName, LastName, Email, LanguageID, CountryID, PlanID)
- **Content** (ContentID, Title, ReleaseDate, ContentType, Description, DirectorID, LanguageID, GenreID)
- **WatchHistory** (WatchHistoryID, HistoryDate, UserID, ContentID)

## Sample Data

The database includes:
- **20 Users** with diverse profiles across 10 countries
- **13 Pieces of Content** including movies and series
- **10 Subscription Plans** ranging from free trials to premium annual plans
- **10 Directors** with their content
- **10 Genres** for content categorization
- **10 Languages** for international support
- **32 Watch History Records** showing user viewing patterns

## Performance Optimization

### Indexes
A non-clustered index is created on the WatchHistory table:
```sql
CREATE NONCLUSTERED INDEX IX_WatchHistory_UserID_g6
ON WatchHistory(UserID);
```

This improves query performance for watch history lookups by user.

### Execution Plans
The project includes execution plan analysis to validate index performance with queries like:
```sql
SELECT * 
FROM Users
WHERE EXISTS (SELECT 1 FROM WatchHistory
              WHERE WatchHistory.UserID = Users.UserID);
```

## Contributing

### Guidelines
1. **Branch Naming**: Use descriptive names for feature branches (e.g., `feature/add-ratings-table`)
2. **Commit Messages**: Write clear, concise commit messages explaining changes
3. **Documentation**: Update comments in SQL code and this README for any modifications
4. **Testing**: Test all queries and procedures before submitting changes
5. **Backward Compatibility**: Ensure changes don't break existing functionality

### Making Changes

1. **Create a Feature Branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Modify the SQL Script**
   - Edit `Assignment 1 - DDL + DML + Query- with comment.sql`
   - Add comments explaining your changes
   - Test thoroughly in your SQL Server instance

3. **Common Enhancement Ideas**
   - Add a Ratings table to track user ratings of content
   - Create views for common queries
   - Implement triggers for data validation
   - Add more complex stored procedures for analytics
   - Create additional user-defined functions for business logic
   - Add a Payment/Billing table for transaction tracking
   - Implement row-level security for multi-tenant support

4. **Commit and Push**
   ```bash
   git add "Assignment 1 - DDL + DML + Query- with comment.sql"
   git commit -m "Description of your changes"
   git push origin feature/your-feature-name
   ```

5. **Create a Pull Request**
   - Provide a clear description of changes
   - Reference any related issues
   - Include test results or query examples

### Review Process
- All PRs will be reviewed for SQL best practices
- Ensure proper indexing and query performance
- Validate data integrity and relationships
- Check for documentation updates

## License

This project is provided as-is for educational purposes. Feel free to use, modify, and distribute as needed.

## Authors

**Original Contributors:**
- Raiyan
- Chen Jiaying
- Cui Cindy
- Dunduri-Mutore Karelle
- Goatcher Sean
- Vanegas Parra Jorge Luis

**Course:** 26W_CST2355_303 Assignment 1

## Support

For questions or issues:
1. Check existing issues in the repository
2. Review the SQL comments in the script
3. Test queries in isolation
4. Consult SQL Server documentation

---

**Last Updated:** May 2026
