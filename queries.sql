
-- Suspicious Login Detection Lab
-- SQL queries used for simulated authentication log analysis

USE login_detection;

-- 1. Dataset validation
SELECT COUNT(*) AS total_events
FROM login_events;

SELECT COUNT(DISTINCT username) AS unique_users
FROM login_events;

SELECT MIN(login_time) AS first_login,
       MAX(login_time) AS last_login
FROM login_events;

SELECT status, COUNT(*) AS total
FROM login_events
GROUP BY status;


-- 2. Failed login attempts by account
SELECT username, COUNT(*) AS failed_attempts
FROM login_events
WHERE status = 'FAILED'
GROUP BY username
ORDER BY failed_attempts DESC;


-- 3. Review mcruz login timeline
SELECT *
FROM login_events
WHERE username = 'mcruz'
ORDER BY login_time;


-- 4. Successful logins from multiple countries
SELECT username,
       COUNT(DISTINCT country) AS countries,
       GROUP_CONCAT(DISTINCT country) AS country_list
FROM login_events
WHERE status = 'SUCCESS'
GROUP BY username
HAVING COUNT(DISTINCT country) > 1;


-- 5. Successful logins from foreign locations
SELECT username, login_time, ip_address, country, device
FROM login_events
WHERE status = 'SUCCESS'
AND country IN ('US', 'RU')
ORDER BY username, login_time;


-- 6. Review lreyes login timeline
SELECT username, login_time, ip_address, country, device
FROM login_events
WHERE username = 'lreyes'
AND status = 'SUCCESS'
ORDER BY login_time;


-- 7. Successful logins between midnight and 4:59 AM
SELECT username, login_time, ip_address, country, device
FROM login_events
WHERE status = 'SUCCESS'
AND HOUR(login_time) BETWEEN 0 AND 4
ORDER BY login_time;


-- 8. Failed login attempts targeting multiple accounts
SELECT ip_address, country,
       COUNT(DISTINCT username) AS targeted_accounts,
       COUNT(*) AS failed_attempts
FROM login_events
WHERE status = 'FAILED'
GROUP BY ip_address, country
HAVING COUNT(DISTINCT username) > 1
ORDER BY targeted_accounts DESC, failed_attempts DESC;


-- 9. Review activity from the Netherlands IP
SELECT username, login_time, status, device
FROM login_events
WHERE ip_address = '91.240.118.172'
ORDER BY login_time;


-- 10. Check successful and failed attempts from that IP
SELECT status, COUNT(*) AS total
FROM login_events
WHERE ip_address = '91.240.118.172'
GROUP BY status;
