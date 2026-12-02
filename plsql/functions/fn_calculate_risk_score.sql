/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group B
Project Name: CropTrace
*/

CREATE OR REPLACE FUNCTION fn_calculate_risk_score (
    p_batch_id IN batch.batch_id%TYPE
) RETURN NUMBER IS
    v_spoilage quality_check.spoilage_loss_pct%TYPE := 0;
    v_delay    logistics.transport_delay_hrs%TYPE := 0;
    v_score    NUMBER;
BEGIN
    -- Look up spoilage and delay (Using MAX to handle duplicates)
    SELECT NVL(MAX(spoilage_loss_pct), 0) INTO v_spoilage
    FROM quality_check WHERE batch_id = p_batch_id;
    
    SELECT NVL(MAX(transport_delay_hrs), 0) INTO v_delay
    FROM logistics WHERE batch_id = p_batch_id;

    -- Calculate risk score (Spoilage weight 2x delay)
    v_score := (v_spoilage * 2) + v_delay;
    RETURN v_score;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 'Batch ID ' || p_batch_id || ' not found.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20002, 'Error calculating risk score: ' || SQLERRM);
END;
/
