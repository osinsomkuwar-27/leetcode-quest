-- Not Boring Movies
-- Problem Summary:
-- Given a Cinema table containing movie details such as id, movie name,
-- description, and rating.
--
-- Goal:
-- Retrieve all movies that satisfy BOTH conditions:
-- 1) The movie id is an odd number.
-- 2) The description is NOT equal to 'boring'.
-- The final result should be ordered by rating in descending order.
--
-- Solution Approach:
-- Filter rows where:
--   - id % 2 != 0 to select odd-numbered IDs
--   - description != 'boring' to exclude boring movies
-- Sort the filtered result by rating in descending order.
--
-- Key Concepts Used:
-- WHERE clause with modulo operator (%)
-- Filtering using inequality condition
-- ORDER BY for sorting results
--
-- Link:
-- https://leetcode.com/problems/not-boring-movies/?envType=problem-list-v2&envId=db-db1-sql-i

SELECT id, movie, description, rating
FROM Cinema
WHERE id % 2 != 0
AND description != 'boring'
ORDER BY rating DESC;
