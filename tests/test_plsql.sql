/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group 1
Project Name: CropTrace
*/

SET SERVEROUTPUT ON;

-- Test 1: Normal Transaction (Success)
BEGIN
    pr_add_quality_check('BATCH001', 14.5, 'B', 5.0);
    DBMS_OUTPUT.PUT_LINE('Test 1: Normal Insert Succeeded.');
END;
/

-- Test 2: Invalid Data (Edge Case)
BEGIN
    -- Trying to insert negative spoilage (should fail)
    pr_add_quality_check('BATCH002', 12.0, 'A', -5.0);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 2: Expected Failure caught -> ' || SQLERRM);
END;
/

-- Test 3: Rollback & Savepoint (Proving transaction safety)
DECLARE
    v_original_yield batch.yield_quantity_kg%TYPE;
    v_new_yield batch.yield_quantity_kg%TYPE;
BEGIN
    -- Get original yield
    SELECT yield_quantity_kg INTO v_original_yield FROM batch WHERE batch_id = 'BATCH001';
    
    -- Start transaction
    SAVEPOINT before_update;
    
    -- Update yield via package
    pkg_batch_management.pr_update_batch_yield('BATCH001', 9999.99);
    
    -- Check it changed
    SELECT yield_quantity_kg INTO v_new_yield FROM batch WHERE batch_id = 'BATCH001';
    DBMS_OUTPUT.PUT_LINE('Yield changed to: ' || v_new_yield);
    
    -- Rollback to savepoint
    ROLLBACK TO before_update;
    
    -- Verify it went back to original
    SELECT yield_quantity_kg INTO v_new_yield FROM batch WHERE batch_id = 'BATCH001';
    DBMS_OUTPUT.PUT_LINE('Yield rolled back to: ' || v_new_yield);
END;
/
