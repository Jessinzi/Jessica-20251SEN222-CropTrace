# Innovation: CropTrace Web Interface (Oracle APEX)

## 1. What it does
This innovation is a web-based User Interface built using Oracle APEX. It connects directly to the `TUE_20251SEN222_JESSICA_CT_DB` PDB. 
It allows a warehouse clerk to log in and use a simple web form to record new agricultural batches and quality checks. 
Crucially, the form calls the PL/SQL procedures (`pr_add_quality_check`, etc.) directly. This means the business rules (like blocking weekdays/holidays) are enforced by the database triggers, not the app. It also includes a dashboard that queries the `AUDIT_LOG` table to show security alerts to managers.

## 2. Tool and Version
*   **Tool:** Oracle APEX (Application Express)
*   **Version:** 21.2 or later (bundled with Oracle Database 21c XE)
*   **Database:** Oracle 21c Express Edition

## 3. How it connects to the PDB
The APEX application connects using the `jessica_admin` user. 
*   **Workspace:** CROP_TRACE_WORKSPACE
*   **Parsing Schema:** JESSICA_ADMIN
*   **Connection:** ORDS (Oracle REST Data Services) running on the local database.

*(Note: For security, no real passwords or connection secrets are saved in this repository. Use `<your_password>` when logging in).*

## 4. How to Run It
1. Ensure the Oracle Database 21c XE and ORDS (Oracle REST Data Services) are running.
2. Open a web browser and navigate to the APEX login page: `http://localhost:8080/ords/apex`
3. Log in to the `CROP_TRACE_WORKSPACE`.
4. Run the `CropTrace App` and use the forms to add data or view the `AUDIT_LOG` dashboard.

## 5. Screenshots
*(See the `screenshot.png` file in this folder)*
*   **Login Screen:** Shows the APEX environment.
*   **Data Entry:** Shows the form calling the PL/SQL procedures.
*   **Security Dashboard:** Shows the denied attempts from the Audit Log.
