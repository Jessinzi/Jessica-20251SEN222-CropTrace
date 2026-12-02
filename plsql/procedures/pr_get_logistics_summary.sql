/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group B
Project Name: CropTrace
*/

CREATE OR REPLACE PROCEDURE pr_get_logistics_summary (
    p_batch_id     IN  batch.batch_id%TYPE,
    p_delay_out    OUT logistics.transport_delay_hrs%TYPE,
    p_efficiency_out OUT logistics.logistics_efficiency%TYPE
) IS
BEGIN
    SELECT transport_delay_hrs, logistics_efficiency
    INTO p_delay_out, p_efficiency_out
    FROM logistics
    WHERE batch_id = p_batch_id;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        p_delay_out := 0;
        p_efficiency_out := 0;
        RAISE_APPLICATION_ERROR(-20005, 'No logistics found for batch: ' || p_batch_id);
END;
/
