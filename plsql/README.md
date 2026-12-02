# Phase V: PL/SQL Design Questions

1. **Which business problem does each procedure/function solve?**
   The procedures handle data entry and updates (e.g., adding a quality check, updating yield). The functions calculate metrics (like risk scores and storage days). This logic lives in the database to ensure that no matter what application connects to it (APEX, Python, etc.), the business rules are always enforced and calculations are always accurate.
2. **How will your code keep working if a column changes?**
   I use the `%TYPE` attribute for variable declarations (e.g., `v_batch_id batch.batch_id%TYPE`). If the column size changes from VARCHAR2(50) to VARCHAR2(100), the PL/SQL code will automatically adapt without needing to be rewritten.
3. **Which values might change, and how do you avoid hardcoding?**
   Thresholds, like the maximum acceptable spoilage percentage (e.g., 10%), might change. I define them as constants at the top of the code block (`c_max_spoilage CONSTANT NUMBER := 10;`) so they only have to be updated in one place.
4. **How will you handle Oracle errors?**
   Every subprogram uses an `EXCEPTION` block. Predefined errors (like `NO_DATA_FOUND` or `DUP_VAL_ON_INDEX`) are caught, and user-defined errors are raised using `RAISE_APPLICATION_ERROR` with clear messages (e.g., "Error: Batch not found").
5. **Where should COMMIT happen?**
   For this project, `COMMIT` happens at the end of the procedure *only* for standalone data entry tasks. However, for complex operations, it is better to leave the `COMMIT` to the calling environment so that multiple procedures can be grouped into a single transaction. 
6. **What do window functions tell you?**
   Window functions will rank batches by spoilage within each region and calculate a running total of yields. This helps management identify which region is most at risk of losing crops.
7. **How will you prove everything compiled?**
   I will query the `USER_OBJECTS` and `USER_ERRORS` views to show that all procedures, functions, and packages have a status of 'VALID'.
8. **What naming convention will you use?**
   Procedures start with `pr_`, functions start with `fn_`, variables start with `v_`, parameters start with `p_`, and constants start with `c_`. This makes the code highly readable and prevents variables from clashing with column names.
