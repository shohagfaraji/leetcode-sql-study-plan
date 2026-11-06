-- Problem: Most Common Course Pairs
-- R.Beats: 47.52%

WITH top_performers AS (
    SELECT
        user_id
    FROM
        course_completions
    GROUP BY
        user_id
    HAVING
        COUNT(*) >= 5
        AND AVG(course_rating) >= 4
),
course_sequences AS (
    SELECT
        c.user_id,
        c.course_name AS first_course,
        LEAD(c.course_name) OVER (
            PARTITION BY c.user_id
            ORDER BY c.completion_date, c.course_id
        ) AS second_course
    FROM
        course_completions AS c
    INNER JOIN top_performers AS t
        ON c.user_id = t.user_id
)

SELECT
    first_course,
    second_course,
    COUNT(*) AS transition_count
FROM
    course_sequences
WHERE
    second_course IS NOT NULL
GROUP BY
    first_course,
    second_course
ORDER BY
    transition_count DESC,
    first_course ASC,
    second_course ASC;