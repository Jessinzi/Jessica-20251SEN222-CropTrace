/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group B
Project Name: CropTrace
*/
SET SERVEROUTPUT ON;

DECLARE
    v_test_batch batch.batch_id%TYPE;
    v_original batch.yield_quantity_kg%TYPE;
    v_new batch.yield_quantity_kg%TYPE;
BEGIN
    SELECT MIN(batch_id) INTO v_test_batch FROM batch;
    DBMS_OUTPUT.PUT_LINE('--- TESTING TRANSACTIONS ---');
    
    SELECT yield_quantity_kg INTO v_original FROM batch WHERE batch_id = v_test_batch;
    DBMS_OUTPUT.PUT_LINE('Original Yield: ' || v_original);
    
    SAVEPOINT before_update;
    
    pkg_batch_management.pr_update_batch_yield(v_test_batch, 9999.99);
    SELECT yield_quantity_kg INTO v_new FROM batch WHERE batch_id = v_test_batch;
    DBMS_OUTPUT.PUT_LINE('Yield temporarily changed to: ' || v_new);
    
    ROLLBACK TO before_update;
    SELECT yield_quantity_kg INTO v_new FROM batch WHERE batch_id = v_test_batch;
    DBMS_OUTPUT.PUT_LINE('Yield rolled back to: ' || v_new);
    
    IF v_new = v_original THEN
        DBMS_OUTPUT.PUT_LINE('TEST PASSED: Transaction rollback successful!');
    END IF;
END;
/
