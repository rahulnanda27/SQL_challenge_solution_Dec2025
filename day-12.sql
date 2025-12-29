-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

with daily_message_count as (
select user_name, 
date(sent_at) as message_date,
count(*) as message_count
from npn_messages m
left join npn_users u
on m.sender_id = u.user_id
group by user_name, date(sent_at)
),
ranked as (
select user_name, message_date, message_count,
rank() over(partition by message_date order by message_count desc) as daily_rank  
from daily_message_count
)
select * from ranked
where daily_rank = 1;
