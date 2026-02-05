-- Employees Earning More Than Their Managers
-- Problem Summary:
-- Given a single Employee table containing employee details and their manager relationships.
-- Each employee may have a manager, referenced by managerId which points to another row in the same table.
--
-- Goal:
-- Find the names of employees whose salary is strictly greater than the salary of their manager.
-- Employees without a manager (managerId IS NULL) are excluded from comparison.
--
-- Solution Approach:
-- Perform a SELF JOIN on the Employee table:
--   - One instance represents the employee (e)
--   - The other represents the manager (m)
-- Join condition: e.managerId = m.id
-- Filter results where e.salary > m.salary.
--
-- Key Concept Used:
-- SELF JOIN to compare rows within the same table.
--
-- Link:
-- https://leetcode.com/problems/employees-earning-more-than-their-managers/?envType=problem-list-v2&envId=db-db1-sql-i

SELECT e.name AS Employee
FROM Employee e
JOIN Employee m
ON e.managerId = m.id
WHERE e.salary > m.salary;
