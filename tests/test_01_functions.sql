/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group B
Project Name: CropTrace
*/
SET SERVEROUTPUT ON;
SET DEFINE OFF; -- This turns off the & prompt!

DECLARE
    v_score NUMBER;
    v_validity VARCHAR2(20);
    v_days NUMBER;
    v_test_batch batch.batch_id%TYPE;
BEGIN
    SELECT MIN(batch_id) INTO v_test_batch FROM batch;
    DBMS_OUTPUT.PUT_LINE('--- TESTING FUNCTIONS ---');
    DBMS_OUTPUT.PUT_LINE('Testing with Batch: ' || v_test_batch);
    
    -- 1. Test Risk Score Function (Normal)
    v_score := fn_calculate_risk_score(v_test_batch);
    DBMS_OUTPUT.PUT_LINE('1. Risk Score: ' || v_score);
    
    -- 2. Test Spoilage Validity Function (Edge and Invalid Cases)
    v_validity := fn_is_valid_spoilage(105);
    DBMS_OUTPUT.PUT_LINE('2a. Spoilage 105% is: ' || v_validity || ' (Invalid Case)');
    v_validity := fn_is_valid_spoilage(50);
    DBMS_OUTPUT.PUT_LINE('2b. Spoilage 50% is: ' || v_validity || ' (Normal Case)');
    
    -- 3. Test Storage Days Function (Normal)
    v_days := fn_get_storage_days(v_test_batch);
    DBMS_OUTPUT.PUT_LINE('3. Storage Days: ' || v_days);
END;
/
