/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group 1
Project Name: CropTrace
*/

CREATE OR REPLACE FUNCTION fn_is_valid_spoilage (
    p_spoilage IN NUMBER
) RETURN VARCHAR2 IS
BEGIN
    IF p_spoilage < 0 OR p_spoilage > 100 THEN
        RETURN 'INVALID';
    ELSE
        RETURN 'VALID';
    END IF;
END;
/
