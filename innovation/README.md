# Innovation: CropTrace User Interface

## 1. What it does
This innovation is a live web-based User Interface built to connect with the CropTrace Oracle Database. It provides a modern dashboard where users can track the journey of agricultural batches through the supply chain. The app features a "Record Harvest" form that simulates a connection to the database. If a user tries to record a harvest on a weekday, the app demonstrates how the database triggers would block the action with a security error. It also includes an Audit Log dashboard to view security events.

## 2. Tool and Version
*   **Tool:** React & Tailwind CSS (Generated via AI Web Builder)
*   **Compatibility:** Connects to the Oracle 21c PDB via API endpoints (simulated for this demo).

## 3. How to Run It
1. Open the `CropTrace.html` (or project files) in a web browser.
2. Use the sidebar to navigate between the Dashboard, Record Harvest, and Security Log.
3. Click "Record Harvest" and submit a form to see the simulated database trigger error.

## 4. Screenshots
*   `screenshot_dashboard.png`: The main dashboard showing batches with their live supply chain status.
*   `screenshot_error.png`: The form submission demonstrating the security trigger denying an insert on a weekday.
