/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group B
Project Name: CropTrace
*/

-- 1. Create HOLIDAYS table
CREATE TABLE holidays (
    holiday_date DATE PRIMARY KEY,
    description VARCHAR2(100)
);

-- 2. Create AUDIT_LOG table
CREATE TABLE audit_log (
    log_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username VARCHAR2(50),
    action_date DATE,
    table_name VARCHAR2(50),
    operation VARCHAR2(20),
    result VARCHAR2(20)
);

-- 3. The Function to check the day
CREATE OR REPLACE FUNCTION fn_is_work_day (p_date IN DATE) RETURN VARCHAR2 IS
    v_day VARCHAR2(10);
    v_holiday_count NUMBER;
BEGIN
    v_day := TO_CHAR(p_date, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH');
    
    -- Check if it's a weekday (Monday-Friday)
    IF v_day IN ('MON', 'TUE', 'WED', 'THU', 'FRI') THEN
        RETURN 'WEEKDAY';
    END IF;

    -- Check if it's a holiday
    SELECT COUNT(*) INTO v_holiday_count FROM holidays WHERE TRUNC(holiday_date) = TRUNC(p_date);
    IF v_holiday_count > 0 THEN
        RETURN 'HOLIDAY';
    END IF;

    RETURN 'WEEKEND';
END;
/

-- 4. Autonomous Logging Procedure (Saves even if the main transaction fails)
CREATE OR REPLACE PROCEDURE pr_log_audit (
    p_table IN VARCHAR2, p_operation IN VARCHAR2, p_result IN VARCHAR2
) IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO audit_log (username, action_date, table_name, operation, result)
    VALUES (USER, SYSDATE, p_table, p_operation, p_result);
    COMMIT;
END;
/
