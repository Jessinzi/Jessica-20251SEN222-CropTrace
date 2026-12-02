/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group B
Project Name: CropTrace
*/
SET SERVEROUTPUT ON;
SET DEFINE OFF;

DECLARE
    v_test_batch batch.batch_id%TYPE;
    v_delay NUMBER;
    v_efficiency NUMBER;
    v_price NUMBER := 100; 
BEGIN
    -- Grab a REAL batch ID from the database
    SELECT MIN(batch_id) INTO v_test_batch FROM batch;
    
    DBMS_OUTPUT.PUT_LINE('--- TESTING PROCEDURES ---');

    -- 1. Test OUT parameters (Logistics Summary)
    pr_get_logistics_summary(v_test_batch, v_delay, v_efficiency);
    DBMS_OUTPUT.PUT_LINE('1. Logistics Delay: ' || v_delay || ' | Efficiency: ' || v_efficiency);

    -- 2. Test IN OUT parameters (Discount)
    DBMS_OUTPUT.PUT_LINE('2a. Original Price: ' || v_price);
    pr_apply_discount(v_price, 10); 
    DBMS_OUTPUT.PUT_LINE('2b. Price after 10% discount: ' || v_price);

    -- 3. Test IN parameters (Add Quality Check - Normal Case)
    BEGIN
        -- Using the REAL batch ID here!
        pr_add_quality_check(v_test_batch, 14.5, 'B', 5.0);
        DBMS_OUTPUT.PUT_LINE('3. Quality Check Added Successfully for batch ' || v_test_batch);
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('3. Failed to add quality check: ' || SQLERRM);
    END;
END;
/
