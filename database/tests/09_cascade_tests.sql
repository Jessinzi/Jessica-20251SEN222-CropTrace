/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group 1
Project Name: CropTrace
*/

-- 1. Create a test parent
INSERT INTO region_climate VALUES ('TestRegion', 25, 'Low');
INSERT INTO crop_season_cost VALUES ('TestCrop', 'TestSeason', 10);
INSERT INTO batch VALUES ('TEST_DELETE', 'TestCrop', 'TestSeason', 'TestRegion', 100, 'Farm');

-- 2. Create test children
INSERT INTO quality_check (batch_id, moisture_avg, quality_grade, spoilage_loss_pct) VALUES ('TEST_DELETE', 12, 'A', 1);
INSERT INTO logistics (batch_id, equipment, transport_delay_hrs, logistics_efficiency) VALUES ('TEST_DELETE', 'TestTruck', 0, 100);

-- 3. DELETE the parent batch
DELETE FROM batch WHERE batch_id = 'TEST_DELETE';

-- 4. Check the results!
-- This should return 0 (Because of ON DELETE CASCADE)
SELECT COUNT(*) AS qc_remaining FROM quality_check WHERE batch_id = 'TEST_DELETE';

-- This should show the truck, but batch_id is NULL (Because of ON DELETE SET NULL)
SELECT logistics_id, batch_id, equipment FROM logistics WHERE equipment = 'TestTruck';
