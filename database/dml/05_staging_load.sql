/*
Name: Jessica Ishimwe
Student ID: 20251SEN222
Group: Group 1
Project Name: CropTrace
*/

-- Create a staging table where ALL columns are text. 
-- This ensures no rows are rejected during the initial load.

CREATE TABLE staging_agri_data (
    batch_id VARCHAR2(50),
    crop_type VARCHAR2(50),
    region VARCHAR2(50),
    season VARCHAR2(50),
    yield_quantity_kg VARCHAR2(50),
    moisture_avg VARCHAR2(50),
    temp_avg VARCHAR2(50),
    transport_delay_hrs VARCHAR2(50),
    equipment VARCHAR2(50),
    storage_duration_days VARCHAR2(50),
    quality_grade VARCHAR2(50),
    spoilage_loss_pct VARCHAR2(50),
    supply_chain_stage VARCHAR2(50),
    resilience_score VARCHAR2(50),
    resource_efficiency VARCHAR2(50),
    logistics_efficiency VARCHAR2(50),
    climate_risk VARCHAR2(50),
    input_cost VARCHAR2(50),
    final_market_price VARCHAR2(50),
    model_used VARCHAR2(50)
) TABLESPACE croptrace_data;
