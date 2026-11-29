/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group 1
Project Name: CropTrace
*/

-- 1. Compare row counts between Staging and Final Tables (Should match at 2001)
SELECT 'Staging Data' AS source_table, COUNT(*) AS total_rows FROM staging_agri_data
UNION ALL
SELECT 'Batch (Final)', COUNT(*) FROM batch
UNION ALL
SELECT 'Quality Check', COUNT(*) FROM quality_check
UNION ALL
SELECT 'Logistics', COUNT(*) FROM logistics;

-- 2. Check for Orphan Child Rows (Should return 0)
-- Proves no child row is missing its parent
SELECT COUNT(*) AS orphan_checks 
FROM quality_check q 
LEFT JOIN batch b ON q.batch_id = b.batch_id 
WHERE b.batch_id IS NULL;

-- 3. Test with a JOIN (Reporting View)
SELECT * FROM vw_batch_details WHERE ROWNUM <= 5;

-- 4. Test with GROUP BY (Summary View)
SELECT * FROM vw_region_summary;
