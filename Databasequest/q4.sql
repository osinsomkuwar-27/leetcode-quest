-- LeetCode 584: Find Customer Referee
-- Problem Summary:
-- Given a Customer table that stores customer details and referral information.
-- The referee_id column indicates which customer referred the current customer.
--
-- Goal:
-- Find the names of customers who either:
-- 1) Were referred by a customer whose id is NOT equal to 2, OR
-- 2) Were not referred by any customer (referee_id IS NULL).
--
-- Solution Approach:
-- Filter the Customer table using a WHERE clause:
--   - Include rows where referee_id IS NULL
--   - OR referee_id != 2 to exclude customers referred by customer with id = 2
--
-- Key Concepts Used:
-- Handling NULL values using IS NULL
-- Conditional filtering using WHERE and OR
--
-- Link:
-- https://leetcode.com/problems/find-customer-referee/?envType=problem-list-v2&envId=db-db1-sql-i


SELECT name
FROM Customer
WHERE referee_id IS NULL
   OR referee_id != 2;
