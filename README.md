# Jessica-20251SEN222-CropTrace
# End-to-End Agricultural Product Tracking System

**Student:** Jessica Ishimwe <br> 
**Student ID:** 20251SEN222 <br>
**Group:** Group B <br>
**PDB Name:** TUE_20251SEN222_JESSICA_CT_DB <br>
**Course:** INSY 8311 — Database Development with PL/SQL <br> 
**Instructor:** Eric Maniraguha <br>  
**FINAL EXAMINATION** 

---

## 1. Problem Statement

Agricultural products often face challenges such as poor tracking, stock
mismanagement, delays, and losses as they move from farms to processing
industries, warehouses, and sellers. There is no centralized record of crop
transportation, processing, storage, and distribution, which makes it
difficult to trace where losses occur, hold anyone accountable, or protect
product quality. This project proposes a centralized Oracle database system
to monitor crop transportation, processing, storage, and distribution,
providing accurate records of product quantities and movements throughout
the supply chain.

---
## 2. Objectives
**Main objective:**  
To design and build a working Oracle database with PL/SQL that tracks
agricultural products end-to-end — from farm through transport, storage, and
distribution — and enforces supply-chain business rules.
**Specific objectives:**
1. To normalize real agricultural supply-chain data into 3NF tables with a
   documented ERD and data dictionary.
2. To implement PL/SQL procedures, functions, cursors, packages, and
   triggers that record movements and automatically flag delays and
   spoilage.
3. To build a user interface connected live to the Oracle database that
   lets users record shipments and quality checks and view alerts raised
   automatically by triggers.
---
## 3. Data Source
| Item | Detail |
|---|---|
| Dataset | *AgriSupplyChainResilience* |
| Source | Kaggle |
| Link | https://www.kaggle.com/datasets/ziya07/agrisupplychainresilience |
| Size | 2,000 records (a focused sample of 300–500 will be loaded) |
| Licence | Educational use permitted (Kaggle public dataset) |
| Key fields | `region`, `crop_type`,`season`, `yield_quantity_kg`, `transport_delay_hours`, `storage_duration_days`,`spoilage_loss_%`, `quality_grade`, supply-chain stage |
| Personal data | None — no personally identifiable information |
| Dataset Card |  [View Data Card](data/dataset_card.md) |

The raw CSV is stored in `data/raw/agri_supplychain_resilience.csv`.

The dataset supplies the core operational facts (batches, crops, regions,
quantities, transport delays, spoilage, quality grades). Supporting
reference data that the dataset does not include — storage capacity limits
and driver workload limits — is defined in small reference tables designed
as part of this project, so that the interface layers
can operate on the real data.

---
## 4. Innovation 
**Option chosen:** User interface  
**Tool:** Oracle APEX (bundled with Oracle Database), with Python Streamlit
as a fallback. <br>
**What it does:** A simple web application connected live to the Oracle
database. Business rules stay inside PL/SQL — the interface only calls
procedures and displays results.
1. **Data entry forms.** A clerk records shipments and quality checks. Each
   form calls a PL/SQL procedure (`record_shipment`, `record_quality_check`),
   so every rule is enforced by the database, not the app.
2. **Automatic alerts panel.** When a quality check is recorded with
   spoilage above the threshold, a quality grade below the accepted level,
   or a storage location above 90% capacity, a trigger writes a row to the
   `ALERTS` table. The interface shows these alerts live on a dashboard, so
   staff see problems the moment they are recorded.
3. **Delivery schedule view.** A "Build Schedule" button calls the
   `pkg_automation.build_delivery_schedule` procedure, which ranks batches
   by risk score (spoilage percentage plus transport delay), assigns them to
   drivers up to each driver's per-cycle cap, and shows the resulting
   `DELIVERY_SCHEDULE` in the interface.
---
## 5. Planned Database Tables

| Table | Purpose | Key columns |
|---|---|---|
| `FARM` | Origin of each product batch | `farm_id` (PK), `region`, `farm_name` |
| `CROP` | Crop master data | `crop_id` (PK), `crop_type`, `category` |
| `PRODUCTION_BATCH` | Quantity produced per batch | `batch_id` (PK), `farm_id` (FK), `crop_id` (FK), `season`, `yield_quantity_kg`, `supply_chain_stage` |
| `SHIPMENT` | Movement between stages | `shipment_id` (PK), `batch_id` (FK), `transport_delay_hours` |
| `STORAGE` | Storage records and capacity | `storage_id` (PK), `batch_id` (FK), `store_location`, `capacity_kg`, `current_stock_kg`, `storage_duration_days` |
| `QUALITY_CHECK` | Quality and loss per batch | `check_id` (PK), `batch_id` (FK), `spoilage_loss_pct`, `quality_grade`, `moisture_avg` |
| `DISTRIBUTION` | Final distribution to sellers | `distribution_id` (PK), `batch_id` (FK), `seller_name` |
| `DRIVER` | Drivers available for delivery | `driver_id` (PK), `driver_name`, `max_deliveries_per_cycle` |
| `DELIVERY_SCHEDULE` | Delivery plan generated by the package | `schedule_id` (PK), `batch_id` (FK), `driver_id` (FK), `priority_rank` |
| `ALERTS` | Alerts raised automatically by triggers | `alert_id` (PK), `batch_id` (FK), `alert_type`, `message`, `is_resolved` |
| `AUDIT_LOG` | Tracks all changes | `log_id` (PK), `table_name`, `action`, `changed_by` |


## 6. Planned PL/SQL Features
| Feature                | Where it is used                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| ---------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| **Procedures**         | `record_shipment`, `record_quality_check`, `build_delivery_schedule` — called by the interface when a user submits a form or clicks Build Schedule                                                                                                                                                                                                                                                                                               |
| **Functions**          | `get_batch_risk_score(batch_id)` — combines spoilage percentage and transport delay into one priority score; `get_storage_utilisation(location)` — returns % of capacity used                                                                                                                                                                                                                                                                    |
| **Cursors**            | Loop through batches ordered by risk score to assign drivers in `build_delivery_schedule`                                                                                                                                                                                                                                                                                                                                                        |
| **Packages**           | `pkg_supply_chain` (shipment/storage/quality procedures) and `pkg_automation` (risk scoring, scheduling, alert helpers)                                                                                                                                                                                                                                                                                                                          |
| **Triggers**           | `trg_spoilage_alert` — inserts into `ALERTS` when a quality check exceeds the spoilage threshold or falls below the accepted grade; `trg_storage_capacity_alert` — inserts into `ALERTS` when a storage location exceeds 90% capacity; `trg_driver_load_check` — rejects a schedule entry that exceeds the driver's per-cycle cap; `trg_audit` — writes to `AUDIT_LOG`; `trg_reject_invalid_quantity` — blocks zero/negative shipment quantities |
| **Exception handling** | Custom exceptions for invalid quantity, missing batch, storage over capacity, driver over limit                                                                                                                                                                                                                                                                                                                                                  |
| **Restriction rule**   | A trigger prevents recording a shipment with zero or negative quantity                                                                                                                                                                                                                                                                                                                                                                           |

## 7. Repository Structure
```
Jessica-20251SEN222-CropTrace/
├── README.md
├── data/raw/            # raw Kaggle CSV
├── docs/research/       # research_log.md and sources
├── sql/                 # CREATE scripts, PL/SQL objects
├── innovation/          # APEX app / Streamlit files and documentation
└── presentation/        # 10–12 slide Phase 0 deck
```
---
## 8. References (APA)

1. Kamble, S. S., Gunasekaran, A., & Gawankar, S. A. (2020). Achieving
   sustainable performance in a data-driven agriculture supply chain: A
   review for research and applications. *International Journal of
   Production Economics, 219*, 179–194.

2. Astill, J., Dara, R. A., Campbell, M., Farber, J. M., & Fraser, E. D. G.
   (2019). Transparency in food supply chains: A review of enabling
   technology solutions. *Trends in Food Science & Technology, 91*, 240–247.

3. FAO. (2019). *The State of Food and Agriculture 2019: Moving forward on
   food loss and waste reduction*. Food and Agriculture Organization of the
   United Nations.

4. IBM. (n.d.). *IBM Food Trust*.

5. Ziya07. (2024). *AgriSupplyChainResilience* [Data set]. Kaggle.
   https://www.kaggle.com/datasets/ziya07/agrisupplychainresilience

6. Oracle. (2024). *Oracle Database PL/SQL Language Reference* (23c).
   Oracle Corporation.

