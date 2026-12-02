/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group 1
Project Name: CropTrace
*/

CREATE OR REPLACE FUNCTION fn_get_storage_days (
    p_batch_id IN batch.batch_id%TYPE
) RETURN NUMBER IS
    v_days storage.storage_duration_days%TYPE;
BEGIN
    SELECT storage_duration_days INTO v_days
    FROM storage WHERE batch_id = p_batch_id;
    
    RETURN v_days;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 0; -- Return 0 if the batch hasn't been stored yet
END;
/
