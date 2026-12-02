/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group B
Project Name: CropTrace
*/
SET SERVEROUTPUT ON;

BEGIN
    DBMS_OUTPUT.PUT_LINE('--- TESTING BULK COLLECT CURSOR ---');
    -- This will output all batches with spoilage > 10%
    pr_bulk_risk_audit;
END;
/
