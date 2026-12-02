/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group B
Project Name: CropTrace
*/

CREATE OR REPLACE PROCEDURE pr_bulk_risk_audit IS
    -- Lowered the threshold to 3 to match the real data
    CURSOR c_high_risk_batches IS
        SELECT batch_id, spoilage_loss_pct 
        FROM quality_check 
        WHERE spoilage_loss_pct > 3;
        
    TYPE t_batch_ids IS TABLE OF batch.batch_id%TYPE;
    TYPE t_spoilage IS TABLE OF quality_check.spoilage_loss_pct%TYPE;
    
    v_batch_ids t_batch_ids;
    v_spoilage  t_spoilage;
BEGIN
    OPEN c_high_risk_batches;
    FETCH c_high_risk_batches BULK COLLECT INTO v_batch_ids, v_spoilage;
    CLOSE c_high_risk_batches;

    DBMS_OUTPUT.PUT_LINE('Found ' || v_batch_ids.COUNT || ' high-risk batches (Spoilage > 3%).');
    
    -- Loop through and print the first 5 just to show it works
    FOR i IN 1..LEAST(v_batch_ids.COUNT, 5) LOOP
        DBMS_OUTPUT.PUT_LINE('Batch: ' || v_batch_ids(i) || ' | Spoilage: ' || v_spoilage(i) || '%');
    END LOOP;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20020, 'Bulk processing failed: ' || SQLERRM);
END;
/
