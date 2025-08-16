## Take Home Assignment 2 ##
# Lab 2 - Software System Development - SQL - Stored Procedures and Cursors#
# Submitted by 
    NAME - Anurag Kacholiya
    ROLL NO. - 2025202025
_______________________________________

# Overview #
This assignment consist of 5 questions which helps us in understanding the concepts of cursors, stored procedures, loops, and other basic SQL functionalities.

The questions are:
Q1. ListAllSubscribers() – Stored procedure that uses a cursor to iterate through all Subscribers and prints their names.
Q2.​ Write a procedure GetWatchHistoryBySubscriber(IN sub_id INT) that returns all shows watched by the subscriber along with watch time.
Q3.​ AddSubscriberIfNotExists(IN subName VARCHAR(100)) – Adds a new subscriber into the Subscribers table, checking if the subscriber name already exists.
Q4.​ Make a procedure SendWatchTimeReport() which internally calls GetWatchHistoryBySubscriber() for all subscribers, but only if they have watched something.
Q5.​ Write a procedure with a cursor that loops through each subscriber and for each subscriber GetWatchHistoryBySubscriber() to print their watch history.
________________________________________

# Execution Instructions #

1. Open Workbench.
2. Tables must be created as given in the assignment instructions.
2. Go to File → Open SQL Script.
3. Select q1.sql or any other sql script.
4. Press the ⚡ (Execute) button.
5. Then follow as per particular questions.

-> Question 1:
    1. q1.sql must be executed.
    2. call ListAllSubscribers();

-> Question 2:
    1. q2.sql must be executed.
    2. call GetWatchHistoryBySubscriber(<SubscribersID>); 
    3. <SubscribersID> must be INT.

-> Question 3:
    1. q3.sql must be executed.
    2. call AddSubscriberIfNotExists(<NewSubscriberName>); 
    3. <NewSubscriberName> must be VARCHAR(100).

-> Question 4:
    1. q4.sql must be executed.
    2. call SendWatchTimeReport();

-> Question 5:
    1. q5.sql must be executed.
    2. call AllSubscribersWatchHistory();
____________________________________________

# Workflow #

-> Question 1:
    1. Cursor Declaration - A cursor is declared on Subscribers table to fetch subscriber names one by one.
    2. Temporary Table Creation - A temporary table temp is created (or truncated if it already exists) to hold all names.
    3. Loop Through Subscribers
    4. The cursor is opened.
    5. Each Subscriber Name is fetched into a variable.
    6. The name is inserted into temp.
    7. Loop continues until no rows are left.
    8. Final Output - After the loop, a single SELECT * FROM temp; is executed to show all subscribers in one result set.
    9. Cleanup - The temporary table is dropped at the end so it does not persist between runs.

-> Question 2:
    1. Procedure Setup - The procedure is dropped if it already exists (DROP PROCEDURE IF EXISTS).
    2. A new procedure GetWatchHistoryBySubscriber(IN sub_id INT) is created with one input parameter: the subscriber’s ID.
    3. The core logic is done directly in the SELECT statement.
    4. The Subscribers table is joined with WatchHistory and Shows to fetch watch history details.
    5. Conditions: (i)wh.SubscriberID = sub_id → restricts to the given subscriber.
                   (ii)sub.SubscriberID = sub_id → ensures subscriber info is matched.
    6. Output Columns - The query displays: (i) subscriber_name → from Subscribers table
                                            (ii) show_name → from Shows table
                                            (iii) watch_time → from WatchHistory table
    7. Final Result - A clean table listing the subscriber’s name, the shows they watched, and total watch time.

-> Question 3:
    1. Procedure Setup - Any existing procedure with the same name is dropped.
    2. New procedure AddSubscriberIfNotExists(IN subName VARCHAR(100)) is created.
    3. Check if Subscriber Exists
    4. A variable already stores the count of rows in Subscribers table with the given SubscriberName.
    5. Conditional Logic - Case 1: Subscriber does not exist (already = 0)
                                   Inserts a new row into Subscribers.
                                   SubscriberID is computed as MAX(SubscriberID) + 1.
                                   SubscriptionDate is set to today (CURRENT_DATE()).
                                   Returns message: Subscriber Inserted: <NewSubscriberName>
                           Case 2: Subscriber already exists
                                   No insertion is done.
                                   Returns message: Subscriber already exists: <NewSubscriberName>

    6. Final Output - The result is a confirmation message as mentioned above.

-> Question 4:
    1. Procedure Setup - Drops existing procedure if it exists.
    2. Creates a new procedure with no input parameters.
    3. Cursor Declaration - A cursor is declared to iterate over all SubscriberIDs who have watch history (checked using an EXISTS subquery).
    4. Open Cursor & Loop
    5. Inside a loop, each SubscriberID is fetched one by one.
    6. For Each Subscriber, the procedure calls GetWatchHistoryBySubscriber(sub_id) (from Q2).
    7. This prints all the shows watched by that subscriber.
    8. Close Cursor - After iterating through all subscribers, the cursor is closed.
    9. Final Output - Instead of one combined table, the output appears as separate result sets, one per subscriber.

-> Question 5:
    1. Procedure Setup - Drops existing procedure if it exists.
    2. Creates a new procedure with no input parameters.
    3. Cursor Declaration - A cursor is defined to iterate over all subscribers (ID + Name) from the Subscribers table.
    4. Open Cursor & Loop
    5. Each iteration fetches SubscriberID and SubscriberName into local variables.
    6. Check Watch History : For each subscriber, a count of their rows in WatchHistory is stored in no_watch.
    7. If no_watch > 0 → calls GetWatchHistoryBySubscriber(sub_id) to display their shows.
       Else → prints a message: No Watch History of Subscriber : <SubscriberName>
    8. Close Cursor - After processing all subscribers, the cursor is closed.
    9. Final Output - Multiple result sets appear: (i) Subscribers with history → show tables.
                                                   (ii) Subscribers without history → message string.