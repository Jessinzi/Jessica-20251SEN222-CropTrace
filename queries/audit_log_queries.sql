/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group B
Project Name: CropTrace
*/

-- Query 1: Show all denied security attempts
SELECT username, action_date, table_name, operation, result
FROM audit_log
WHERE result = 'DENIED'
ORDER BY action_date DESC;

-- Query 2: Count how many times a table was targeted on a weekday
SELECT table_name, operation, COUNT(*) as attempt_count
FROM audit_log
GROUP BY table_name, operation;
