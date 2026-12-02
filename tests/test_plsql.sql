/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group 1
Project Name: CropTrace
*/

SET SERVEROUTPUT ON;

-- Test 1: Normal Insert (Success)
DECLARE
    v_batch_id batch.batch_id%TYPE;
BEGIN
    -- Grab a real batch_id from the database
    SELECT MIN(batch_id) INTO v_batch_id FROM batch;
    
    pr_add_quality_check(v_batch_id, 14.5, 'B', 5.0);
    DBMS_OUTPUT.PUT_LINE('Test 1: Normal Insert Succeeded for batch ' || v_batch_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 1 Failed: ' || SQLERRM);
END;
/

-- Test 2: Invalid Data (Edge Case - Negative Spoilage)
DECLARE
    v_batch_id batch.batch_id%TYPE;
BEGIN
    SELECT MIN(batch_id) INTO v_batch_id FROM batch;
    -- Trying to insert negative spoilage (should fail the check constraint)
    pr_add_quality_check(v_batch_id, 12.0, 'A', -5.0);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 2: Expected Failure caught -> ' || SQLERRM);
END;
/

-- Test 3: Rollback & Savepoint (Proving transaction safety)
DECLARE
    v_batch_id batch.batch_id%TYPE;
    v_original_yield batch.yield_quantity_kg%TYPE;
    v_new_yield batch.yield_quantity_kg%TYPE;
BEGIN
    -- Grab a real batch_id dynamically
    SELECT MIN(batch_id) INTO v_batch_id FROM batch;
    
    -- Get original yield
    SELECT yield_quantity_kg INTO v_original_yield FROM batch WHERE batch_id = v_batch_id;
    DBMS_OUTPUT.PUT_LINE('Testing with Batch ID: ' || v_batch_id);
    DBMS_OUTPUT.PUT_LINE('Original Yield: ' || v_original_yield);
    
    -- Start transaction
    SAVEPOINT before_update;
    
    -- Update yield via package
    pkg_batch_management.pr_update_batch_yield(v_batch_id, 9999.99);
    
    -- Check it changed
    SELECT yield_quantity_kg INTO v_new_yield FROM batch WHERE batch_id = v_batch_id;
    DBMS_OUTPUT.PUT_LINE('Yield changed to: ' || v_new_yield);
    
    -- Rollback to savepoint
    ROLLBACK TO before_update;
    
    -- Verify it went back to original
    SELECT yield_quantity_kg INTO v_new_yield FROM batch WHERE batch_id = v_batch_id;
    DBMS_OUTPUT.PUT_LINE('Yield rolled back to: ' || v_new_yield);
    
    IF v_new_yield = v_original_yield THEN
        DBMS_OUTPUT.PUT_LINE('TEST 3 PASSED: Transaction rollback successful!');
    ELSE
        DBMS_OUTPUT.PUT_LINE('TEST 3 FAILED: Data was not rolled back.');
    END IF;
END;
/
