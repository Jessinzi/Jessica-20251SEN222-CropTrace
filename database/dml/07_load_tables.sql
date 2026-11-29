/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group 1
Project Name: CropTrace
*/

-- 1. Load PARENT Tables
INSERT INTO region_climate (region, temp_avg, climate_risk)
SELECT DISTINCT region, COALESCE(TO_NUMBER(TRIM(temp_avg) DEFAULT NULL ON CONVERSION ERROR), 0), climate_risk
FROM staging_agri_data;

INSERT INTO crop_season_cost (crop_type, season, input_cost)
SELECT DISTINCT crop_type, season, COALESCE(TO_NUMBER(TRIM(input_cost) DEFAULT NULL ON CONVERSION ERROR), 0)
FROM staging_agri_data;

-- 2. Load CORE Table (BATCH) - Using GREATEST to ensure yield > 0
INSERT INTO batch (batch_id, crop_type, season, region, yield_quantity_kg, supply_chain_stage)
SELECT batch_id, crop_type, season, region, 
       GREATEST(COALESCE(TO_NUMBER(TRIM(yield_quantity_kg) DEFAULT NULL ON CONVERSION ERROR), 0.01), 0.01), 
       supply_chain_stage
FROM staging_agri_data;

-- 3. Load CHILD Tables
INSERT INTO quality_check (batch_id, moisture_avg, quality_grade, spoilage_loss_pct)
SELECT batch_id, COALESCE(TO_NUMBER(TRIM(moisture_avg) DEFAULT NULL ON CONVERSION ERROR), 0), 
       SUBSTR(quality_grade, 1, 50), 
       LEAST(GREATEST(COALESCE(TO_NUMBER(TRIM(spoilage_loss_pct) DEFAULT NULL ON CONVERSION ERROR), 0), 0), 100)
FROM staging_agri_data;

INSERT INTO logistics (batch_id, equipment, transport_delay_hrs, logistics_efficiency)
SELECT batch_id, SUBSTR(equipment, 1, 50), 
       COALESCE(TO_NUMBER(TRIM(transport_delay_hrs) DEFAULT NULL ON CONVERSION ERROR), 0), 
       COALESCE(TO_NUMBER(TRIM(logistics_efficiency) DEFAULT NULL ON CONVERSION ERROR), 0)
FROM staging_agri_data;

INSERT INTO storage (batch_id, storage_duration_days)
SELECT batch_id, COALESCE(TO_NUMBER(TRIM(storage_duration_days) DEFAULT NULL ON CONVERSION ERROR), 0)
FROM staging_agri_data;

INSERT INTO performance (batch_id, resilience_score, resource_efficiency, final_market_price, model_used)
SELECT batch_id, TO_NUMBER(TRIM(resilience_score) DEFAULT NULL ON CONVERSION ERROR), 
       TO_NUMBER(TRIM(resource_efficiency) DEFAULT NULL ON CONVERSION ERROR), 
       TO_NUMBER(TRIM(final_market_price) DEFAULT NULL ON CONVERSION ERROR), model_used
FROM staging_agri_data;

COMMIT;
