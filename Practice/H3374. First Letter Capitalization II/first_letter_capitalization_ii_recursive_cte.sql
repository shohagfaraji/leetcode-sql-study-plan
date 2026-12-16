-- Problem: First Letter Capitalization II
-- R.Beats: 96.68%

WITH RECURSIVE converted AS (
    SELECT
        content_id,
        content_text,
        1 AS pos,
        1 AS word_start,
        CAST('' AS CHAR(10000)) AS converted_text
    FROM user_content

    UNION ALL

    SELECT
        content_id,
        content_text,
        pos + 1,
        CASE
            WHEN SUBSTRING(content_text, pos, 1) = ' '
            THEN pos + 1
            ELSE word_start
        END,
        CONCAT(
            converted_text,
            CASE
                WHEN SUBSTRING(content_text, pos, 1) = ' '
                THEN ' '
                ELSE
                    CASE
                        WHEN SUBSTRING_INDEX(
                            SUBSTRING(content_text, word_start),
                            ' ',
                            1
                        ) REGEXP '^[A-Za-z]+(-[A-Za-z]+)+$'
                        THEN
                            CASE
                                WHEN pos = word_start
                                  OR SUBSTRING(content_text, pos - 1, 1) = '-'
                                THEN UPPER(SUBSTRING(content_text, pos, 1))
                                ELSE LOWER(SUBSTRING(content_text, pos, 1))
                            END

                        WHEN SUBSTRING(
                            SUBSTRING_INDEX(
                                SUBSTRING(content_text, word_start),
                                ' ',
                                1
                            ), 1, 1
                        ) REGEXP '^[A-Za-z]$'
                        THEN
                            CASE
                                WHEN pos = word_start
                                THEN UPPER(SUBSTRING(content_text, pos, 1))
                                ELSE LOWER(SUBSTRING(content_text, pos, 1))
                            END

                        ELSE SUBSTRING(content_text, pos, 1)
                    END
            END
        )
    FROM converted
    WHERE pos <= CHAR_LENGTH(content_text)
)

SELECT
    content_id,
    content_text AS original_text,
    converted_text
FROM
    converted
WHERE
    pos = CHAR_LENGTH(content_text) + 1
ORDER BY
    content_id;