/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group 1
Project Name: CropTrace
*/

-- 1. Package Specification (Public interface)
CREATE OR REPLACE PACKAGE pkg_batch_management AS
    PROCEDURE pr_update_batch_yield (
        p_batch_id IN batch.batch_id%TYPE,
        p_new_yield IN batch.yield_quantity_kg%TYPE
    );
    
    FUNCTION fn_get_batch_status (
        p_batch_id IN batch.batch_id%TYPE
    ) RETURN VARCHAR2;
END pkg_batch_management;
/

-- 2. Package Body (Implementation)
CREATE OR REPLACE PACKAGE BODY pkg_batch_management AS

    -- PRIVATE subprogram (Cannot be called from outside this package)
    FUNCTION fn_check_exists (p_id IN VARCHAR2) RETURN BOOLEAN IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count FROM batch WHERE batch_id = p_id;
        IF v_count > 0 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    END fn_check_exists;

    -- PUBLIC Procedure
    PROCEDURE pr_update_batch_yield (
        p_batch_id IN batch.batch_id%TYPE,
        p_new_yield IN batch.yield_quantity_kg%TYPE
    ) IS
    BEGIN
        IF NOT fn_check_exists(p_batch_id) THEN
            RAISE_APPLICATION_ERROR(-20010, 'Batch does not exist.');
        END IF;
        
        UPDATE batch SET yield_quantity_kg = p_new_yield WHERE batch_id = p_batch_id;
        -- No COMMIT here! The calling program handles the transaction.
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20011, 'Error updating yield: ' || SQLERRM);
    END pr_update_batch_yield;

    -- PUBLIC Function
    FUNCTION fn_get_batch_status (
        p_batch_id IN batch.batch_id%TYPE
    ) RETURN VARCHAR2 IS
        v_status VARCHAR2(50);
    BEGIN
        SELECT supply_chain_stage INTO v_status FROM batch WHERE batch_id = p_batch_id;
        RETURN v_status;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN 'UNKNOWN';
    END fn_get_batch_status;

END pkg_batch_management;
/
