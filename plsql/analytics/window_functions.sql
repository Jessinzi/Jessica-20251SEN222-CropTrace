/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group 1
Project Name: CropTrace
*/

-- 1. RANK(): Which batches have the worst spoilage within each region?
-- Business Decision: Managers can prioritize inspecting these specific batches.
SELECT batch_id, region, spoilage_loss_pct,
       RANK() OVER (PARTITION BY region ORDER BY spoilage_loss_pct DESC) AS spoilage_rank
FROM batch b
JOIN quality_check q USING (batch_id);

-- 2. LAG(): Compare a batch's yield to the yield of the previous batch in the same crop type.
-- Business Decision: Detect if crop yields are dropping over time.
SELECT batch_id, crop_type, yield_quantity_kg,
       LAG(yield_quantity_kg) OVER (PARTITION BY crop_type ORDER BY batch_id) AS prev_yield,
       yield_quantity_kg - LAG(yield_quantity_kg) OVER (PARTITION BY crop_type ORDER BY batch_id) AS yield_diff
FROM batch;

-- 3. SUM() OVER: Calculate a running total of yield per region.
-- Business Decision: See how the total regional harvest is accumulating batch by batch.
SELECT batch_id, region, yield_quantity_kg,
       SUM(yield_quantity_kg) OVER (PARTITION BY region ORDER BY batch_id) AS running_total_yield
FROM batch;
