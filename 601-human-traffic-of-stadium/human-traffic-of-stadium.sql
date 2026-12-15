# Write your MySQL query statement below
WITH ValidVisits AS (
    SELECT 
        id,
        visit_date,
        people,
        id - ROW_NUMBER() OVER (ORDER BY id) AS grp
    FROM Stadium
    WHERE people >= 100
),
ConsecutiveGroups AS (
    SELECT 
        id,
        visit_date,
        people,
        COUNT(*) OVER (PARTITION BY grp) AS cnt
    FROM ValidVisits
)
SELECT 
    id,
    visit_date,
    people
FROM ConsecutiveGroups
WHERE cnt >= 3
ORDER BY visit_date ASC;