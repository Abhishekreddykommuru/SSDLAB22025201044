# LAB2

##  Step 1: Create Database and Tables
Before running the questions, create the database, tables, and insert the sample data as given .

```sql
CREATE DATABASE IF NOT EXISTS StreamingDB;
USE StreamingDB;

CREATE TABLE Shows ( 
    ShowID INT PRIMARY KEY, 
    Title VARCHAR(100), 
    Genre VARCHAR(50), 
    ReleaseYear INT 
); 
 
CREATE TABLE Subscribers ( 
    SubscriberID INT PRIMARY KEY, 
    SubscriberName VARCHAR(100), 
    SubscriptionDate DATE 
); 
 
CREATE TABLE WatchHistory ( 
    HistoryID INT PRIMARY KEY, 
    ShowID INT, 
    SubscriberID INT, 
    WatchTime INT, -- Duration in minutes 
    FOREIGN KEY (ShowID) REFERENCES Shows(ShowID), 
    FOREIGN KEY (SubscriberID) REFERENCES Subscribers(SubscriberID) 
); 

-- Insert sample data
INSERT INTO Shows (ShowID, Title, Genre, ReleaseYear) VALUES 
(1, 'Stranger Things', 'Sci-Fi', 2016), 
(2, 'The Crown', 'Drama', 2016), 
(3, 'The Witcher', 'Fantasy', 2019); 

INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate) VALUES 
(1, 'Emily Clark', '2023-01-10'), 
(2, 'Chris Adams', '2023-02-15'), 
(3, 'Jordan Smith', '2023-03-05'); 

INSERT INTO WatchHistory (HistoryID, SubscriberID, ShowID, WatchTime) VALUES 
(1, 1, 1, 100), 
(2, 1, 2, 10), 
(3, 2, 1, 20), 
(4, 2, 2, 40), 
(5, 2, 3, 10), 
(6, 3, 2, 10), 
(7, 3, 1, 10); 
```

copy paste the above queries and create database , schemas , and tables as required first.

##  Q1:
### ListAllSubscribers()


Goal: Use a cursor to iterate over all subscribers and print their names.
- Cursor iterates through rows of Subscribers.

- Each row is fetched into subName.

- A SELECT prints the name.

- Handler ensures clean exit when no more rows.

- Outputs appear as multiple result sets in Workbench unless you collect them into a temp table.

# Execution :
```
Copy paste all procedure in Q1 
 use : 
 CALL ListAllSubscribers();

```

## Q2:
###  GetWatchHistoryBySubscriber(IN sub_id INT)

Objective: Retrieve all shows watched by a given subscriber, along with the watch time.

Approach:

- The procedure accepts an input parameter sub_id (subscriber’s ID).

- It performs a JOIN between the WatchHistory table and the Shows table on ShowID.

- A WHERE clause filters records so only the selected subscriber’s history is shown.

- The result displays Title of the show and WatchTime in minutes.

# Execution :
```
 use : 
CALL GetWatchHistoryBySubscriber(1);   -- Emily Clark
CALL GetWatchHistoryBySubscriber(2);   -- Chris Adams
CALL GetWatchHistoryBySubscriber(3);   -- Jordan Smith
```
## Q3:
###  AddSubscriberIfNotExists(IN subName VARCHAR(100))

Objective: Add a new subscriber into the Subscribers table, but only if the name does not already exist.

Approach:

- The procedure accepts an input parameter subName (subscriber’s name).

- First, it checks the table using COUNT(*) to see if a subscriber with the same name already exists.

- If no match is found (count = 0):

- It calculates the next available SubscriberID using MAX(SubscriberID) + 1.

- Inserts the new subscriber with today’s date (CURDATE()).

- Displays a success message with the assigned ID.

- If a match exists (count > 0):

- No insertion is done.

- A message is returned saying the subscriber already exists.

## Execution:

```
use : 
CALL AddSubscriberIfNotExists('John Doe');
CALL AddSubscriberIfNotExists('John Dee');

```
## Q4:
###  SendWatchTimeReport()

Objective: Generate a report of all subscribers who have watched something, showing their watch history.

Approach:

- A cursor is declared to loop through all distinct SubscriberIDs found in the WatchHistory table (ensuring only active subscribers are included).

- For each subscriber, the procedure calls Q2 (GetWatchHistoryBySubscriber) to fetch that subscriber’s shows and watch times.

## Execution:

```
 use : 
 CALL SendWatchTimeReport();


```

## Q5:
###  PrintAllSubscribersHistory()

Objective: Loop through all subscribers (not just those who watched something) and print their watch history.

Approach:

- A cursor is declared to iterate over all records in the Subscribers table.

- For each subscriber:

- First, a header is displayed in the format: “Watch History of <SubscriberName>”.

- Then, the procedure calls Q2 (GetWatchHistoryBySubscriber) to display that subscriber’s shows and watch times.

- This ensures even subscribers with no history are included (they will just show an empty result under their header).

## Execution:

```
 use : 
 
 CALL PrintAllSubscribersHistory();



```

## GITREPOSITORY LINK:

```
 https://github.com/Abhishekreddykommuru/SSDLAB22025201044


```



























