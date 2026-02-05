-- Combine Two Tables
-- Problem Summary:
-- Given two tables:
-- 1) Person(personId, firstName, lastName)
-- 2) Address(addressId, personId, city, state)
-- Each person may or may not have an associated address.
--
-- Goal:
-- Retrieve firstName, lastName, city, and state for every person.
-- If a person does not have a matching entry in the Address table,
-- return NULL for city and state.
--
-- Solution Approach:
-- Use a LEFT JOIN from Person to Address on personId.
-- LEFT JOIN ensures all records from Person are included,
-- and missing address details are returned as NULL.
--
-- Key Concept Used:
-- LEFT JOIN to preserve unmatched rows from the primary table (Person).
--
-- Link:
-- https://leetcode.com/problems/combine-two-tables/description/?envType=problem-list-v2&envId=db-db1-sql-i


SELECT p.firstName, p.lastName, a.city, a.state
FROM Person p
LEFT JOIN Address a
ON p.personId = a.personId;
