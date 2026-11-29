/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group 1
Project Name: CropTrace
*/

-- Test 1: CHECK Constraint (Negative yield)
-- This will fail with ORA-02290
INSERT INTO batch VALUES ('BAD_BATCH', 'Maize', 'Rabi', 'East', -50, 'Farm');

-- Test 2: FOREIGN KEY Constraint (Region doesn't exist)
-- This will fail with ORA-02291
INSERT INTO batch VALUES ('BAD_BATCH2', 'Maize', 'Rabi', 'UnknownRegion', 100, 'Farm');
