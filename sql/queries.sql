
-- Validation: Check the signup date range and identify dates
-- outside the expected January-April 2026 period.

SELECT
    MIN(signup_date) AS earliest_signup,
    MAX(signup_date) AS latest_signup,
    COUNT(*) AS total_users,
    SUM(
        CASE
            WHEN signup_date < '2026-01-01'
              OR signup_date > '2026-04-30'
            THEN 1
            ELSE 0
        END
    ) AS invalid_signup_dates
FROM users;


-- Question (a): How many users registered in each county?

SELECT
    county,
    COUNT(user_id) AS total_users
FROM users
GROUP BY county
ORDER BY total_users DESC;

-- Question (b): Which acquisition channel brings in the most users?

SELECT
    acquisition_channel,
    COUNT(user_id) AS total_users
FROM users
GROUP BY acquisition_channel
ORDER BY total_users DESC;
