/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group B
Project Name: CropTrace
*/

CREATE OR REPLACE PROCEDURE pr_add_quality_check (
    p_batch_id   IN quality_check.batch_id%TYPE,
    p_moisture   IN quality_check.moisture_avg%TYPE,
    p_grade      IN quality_check.quality_grade%TYPE,
    p_spoilage   IN quality_check.spoilage_loss_pct%TYPE
) IS
BEGIN
    INSERT INTO quality_check (batch_id, moisture_avg, quality_grade, spoilage_loss_pct)
    VALUES (p_batch_id, p_moisture, p_grade, p_spoilage);
    
    COMMIT;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(-20003, 'A quality check already exists for this batch.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20004, 'Error adding quality check: ' || SQLERRM);
END;
/
