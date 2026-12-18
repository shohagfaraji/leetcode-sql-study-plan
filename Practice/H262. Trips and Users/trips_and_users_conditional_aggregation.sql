-- Problem: Trips and Users
-- R.Beats: 86.27%

SELECT
    request_at AS DAY,
    ROUND(
        SUM(status <> 'completed') / COUNT(*),
        2
    ) AS `Cancellation Rate`
FROM
    Trips AS t
JOIN
    Users AS c
    ON t.client_id = c.users_id
JOIN
    Users AS d
    ON t.driver_id = d.users_id
WHERE
    c.banned = 'No'
    AND d.banned = 'No'
    AND request_at BETWEEN '2013-10-01' AND '2013-10-03'
GROUP BY
    request_at
ORDER BY
    request_at;