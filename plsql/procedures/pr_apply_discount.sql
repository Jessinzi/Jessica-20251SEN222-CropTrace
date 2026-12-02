/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group B
Project Name: CropTrace
*/

CREATE OR REPLACE PROCEDURE pr_apply_discount (
    p_market_price IN OUT performance.final_market_price%TYPE,
    p_discount_pct IN NUMBER
) IS
BEGIN
    -- Apply discount to the passed-in variable
    p_market_price := p_market_price - (p_market_price * (p_discount_pct / 100));
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20006, 'Error applying discount: ' || SQLERRM);
END;
/
