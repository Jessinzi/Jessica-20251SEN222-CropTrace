/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group 1
Project Name: CropTrace
*/

CREATE OR REPLACE PROCEDURE pr_bulk_risk_audit IS
    -- Explicit Cursor to find all batches with high spoilage
    CURSOR c_high_risk_batches IS
        SELECT batch_id, spoilage_loss_pct 
        FROM quality_check 
        WHERE spoilage_loss_pct > 10;
        
    -- Define collection types to hold the bulk data
    TYPE t_batch_ids IS TABLE OF batch.batch_id%TYPE;
    TYPE t_spoilage IS TABLE OF quality_check.spoilage_loss_pct%TYPE;
    
    v_batch_ids t_batch_ids;
    v_spoilage  t_spoilage;
BEGIN
    -- BULK COLLECT fetches all rows into memory at once (much faster!)
    OPEN c_high_risk_batches;
    FETCH c_high_risk_batches BULK COLLECT INTO v_batch_ids, v_spoilage;
    CLOSE c_high_risk_batches;

    DBMS_OUTPUT.PUT_LINE('Found ' || v_batch_ids.COUNT || ' high-risk batches.');
    
    -- Loop through the collection in memory
    FOR i IN 1..v_batch_ids.COUNT LOOP
        DBMS_OUTPUT.PUT_LINE('Batch: ' || v_batch_ids(i) || ' | Spoilage: ' || v_spoilage(i) || '%');
    END LOOP;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20020, 'Bulk processing failed: ' || SQLERRM);
END;
/
