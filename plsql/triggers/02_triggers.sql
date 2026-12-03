/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group B
Project Name: CropTrace
*/

-- 1. SIMPLE TRIGGER on BATCH table
CREATE OR REPLACE TRIGGER trg_restrict_batch
BEFORE INSERT OR UPDATE OR DELETE ON batch
FOR EACH ROW
DECLARE
    v_day_type VARCHAR2(20);
    v_op VARCHAR2(20);
BEGIN
    v_day_type := fn_is_work_day(SYSDATE);

    IF INSERTING THEN v_op := 'INSERT';
    ELSIF UPDATING THEN v_op := 'UPDATE';
    ELSE v_op := 'DELETE';
    END IF;

    IF v_day_type IN ('WEEKDAY', 'HOLIDAY') THEN
        pr_log_audit('BATCH', v_op, 'DENIED');
        RAISE_APPLICATION_ERROR(-20001, 'Security Denied: Data modification is not allowed on weekdays or holidays.');
    ELSE
        pr_log_audit('BATCH', v_op, 'ALLOWED');
    END IF;
END;
/

-- 2. COMPOUND TRIGGER on QUALITY_CHECK table
CREATE OR REPLACE TRIGGER trg_compound_restrict_qc
FOR INSERT OR UPDATE OR DELETE ON quality_check
COMPOUND TRIGGER
    v_day_type VARCHAR2(20);

    BEFORE STATEMENT IS
    BEGIN
        -- We calculate the day ONCE at the statement level (very efficient!)
        v_day_type := fn_is_work_day(SYSDATE);
    END BEFORE STATEMENT;

    BEFORE EACH ROW IS
        v_op VARCHAR2(20);
    BEGIN
        IF INSERTING THEN v_op := 'INSERT';
        ELSIF UPDATING THEN v_op := 'UPDATE';
        ELSE v_op := 'DELETE';
        END IF;

        IF v_day_type IN ('WEEKDAY', 'HOLIDAY') THEN
            pr_log_audit('QUALITY_CHECK', v_op, 'DENIED');
            RAISE_APPLICATION_ERROR(-20002, 'Security Denied (Compound): Modification not allowed on weekdays/holidays.');
        ELSE
            pr_log_audit('QUALITY_CHECK', v_op, 'ALLOWED');
        END IF;
    END BEFORE EACH ROW;
END;
/
