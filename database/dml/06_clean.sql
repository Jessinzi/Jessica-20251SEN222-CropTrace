/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group 1
Project Name: CropTrace
*/

-- 1. Trim spaces from text columns
UPDATE staging_agri_data SET batch_id = TRIM(batch_id);
UPDATE staging_agri_data SET crop_type = TRIM(crop_type);
UPDATE staging_agri_data SET region = TRIM(region);
UPDATE staging_agri_data SET season = TRIM(season);

-- 2. Remove duplicates (keeps the first occurrence of each batch_id)
DELETE FROM staging_agri_data
WHERE ROWID NOT IN (
    SELECT MIN(ROWID)
    FROM staging_agri_data
    GROUP BY batch_id
);

COMMIT;
