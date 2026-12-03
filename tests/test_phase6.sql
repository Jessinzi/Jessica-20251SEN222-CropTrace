/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group B
Project Name: CropTrace
*/
SET SERVEROUTPUT ON;

-- 1. Test the Function logic manually
DECLARE
    v_test_date DATE := SYSDATE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Today is a: ' || fn_is_work_day(v_test_date));
    
    -- Test a known weekend (e.g., Dec 5, 2026 is a Saturday)
    DBMS_OUTPUT.PUT_LINE('Dec 5, 2026 is a: ' || fn_is_work_day(TO_DATE('2026-12-05', 'YYYY-MM-DD')));
END;
/

-- 2. Test Weekday/Holiday Denial (This should FAIL)
-- (Assuming today is a weekday. If today is a weekend, this will succeed and log ALLOWED)
INSERT INTO batch (batch_id, crop_type, season, region, yield_quantity_kg, supply_chain_stage)
VALUES ('TEST_SEC_1', 'Maize', 'Rabi', 'East', 100, 'Farm');
-- Watch for: ORA-20001: Security Denied...

-- 3. Insert a fake holiday for TODAY to force a HOLIDAY denial
INSERT INTO holidays (holiday_date, description) VALUES (TRUNC(SYSDATE), 'Test Holiday');

-- Try inserting again (This should FAIL due to Holiday)
INSERT INTO batch (batch_id, crop_type, season, region, yield_quantity_kg, supply_chain_stage)
VALUES ('TEST_SEC_2', 'Maize', 'Rabi', 'East', 100, 'Farm');
-- Watch for: ORA-20001: Security Denied...

-- Remove the fake holiday
DELETE FROM holidays WHERE description = 'Test Holiday';

-- 4. Verify the Audit Log captured the DENIED attempts
SELECT username, table_name, operation, result, TO_CHAR(action_date, 'YYYY-MM-DD HH24:MI') as log_time 
FROM audit_log ORDER BY log_id DESC;
