--Select Rows With Maximum Revenue
-- 
--
--Using the table playground.revenue, write a SQL query to select rows from a given table that have the maximum revenue value for each id. The resultant table should have three columns - "id", "rev", "content". Additionally, the results should be ordered in descending order by revenue.
--These are the tables to query for this question:
--playground.revenue
--
--    id int
--    rev int
--    content string
--
--Your answer should include these columns:
--
--    id integer
--    rev integer
--    content varchar

WITH max_revenue_by_id as (
    SELECT 
        ID as id,
        MAX(rev) as rev
    FROM playground.revenue 
    GROUP BY id
) 
SELECT 
  m.id,
  m.rev,
  r.content
FROM max_revenue_by_id m
LEFT JOIN playground.revenue r
    ON m.id = r.id 
    AND m.rev = r.rev
ORDER BY m.rev DESC