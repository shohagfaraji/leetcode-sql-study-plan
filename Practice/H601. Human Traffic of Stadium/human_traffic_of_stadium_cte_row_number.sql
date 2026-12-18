-- Problem: Human Traffic of Stadium
-- R.Beats: 5.02%

WITH consecutive AS (
    SELECT
        id,
        visit_date,
        people,
        id - ROW_NUMBER() OVER (ORDER BY id) AS grp
    FROM Stadium
    WHERE people >= 100
),
valid_groups AS (
    SELECT grp
    FROM consecutive
    GROUP BY grp
    HAVING COUNT(*) >= 3
)

SELECT
    id,
    visit_date,
    people
FROM
    consecutive
WHERE
    grp IN (
        SELECT grp
        FROM valid_groups
    )
ORDER BY
    visit_date;