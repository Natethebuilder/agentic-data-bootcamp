# ❄️ Challenge 5 – Schedule your pipeline with Airflow

**Goal:** Create an **Apache Airflow Job** in Fabric that runs your dbt job on a schedule, see one scheduled run succeed, then switch everything off.

**Time:** ~20 minutes

---

## ⚠️ Read this first – cost on an F2
- An Airflow **starter pool** is billed at about **10 CUs while it runs** – five times your F2's 2 CUs.
- Creating the Airflow job may **start compute automatically**. Check its state right away.
- Run nothing else on your capacity during this challenge, and **stop the environment as soon as the run is done**.
- If your facilitator asks you to skip this challenge, skip it.

---

## Steps

### 1. Plan it with Copilot

```text
I want to schedule my native Fabric dbt job dbt_lab_job with an Apache Airflow Job in Fabric.
Use Microsoft Learn MCP to check the current documentation for:
- creating an Apache Airflow Job and its starter pool (cost and auto-pause),
- connecting Airflow to Fabric with the workspace identity
  (Fabric connection with "Allow Code-First Artifacts"),
- the operator to run a Fabric item from a DAG (apache-airflow-providers-microsoft-fabric).
Give me a step-by-step plan and the cost risks. Don't create anything yet.
```

### 2. Create the Airflow job

```text
Create an Apache Airflow Job called dbt_lab_airflow in my lab workspace with the starter pool.
Immediately after creation, check the environment state. If it started automatically,
stop it and wait until it shows Stopped. Show me the state.
```

### 3. Connect Airflow to Fabric (portal)
The workspace identity already exists (your organizers created it).
1. Open `dbt_lab_airflow` → **Settings** → enable **Fabric Connections**. Keep Git sync off.
2. **Connections** → **+** → create a **Fabric dbt Job** connection with **Workspace identity** and enable **Allow Code-First Artifacts**.
3. Write down the connection **ID (GUID)** – not the display name.

> Connection refused or identity missing? Ask your facilitator. Don't change workspace or tenant settings.

### 4. Write the DAG

```text
Write an Airflow DAG file dags/schedule_dbt_lab.py for dbt_lab_airflow that runs my dbt job
dbt_lab_job once:
- use MSFabricRunJobOperator from airflow.providers.microsoft.fabric.operators.run_item,
- fabric_conn_id = <my connection GUID>, workspace_id = <my workspace GUID>,
  item_id = <the GUID of dbt_lab_job>, job_type = "DataBuildToolJob",
- schedule "@once", a start_date in the past (UTC), catchup False, max_active_runs 1,
- is_paused_upon_creation True, retries 0, wait_for_termination True,
  a timeout of 25 minutes and check_interval 30 seconds.
Look up the workspace and dbt job GUIDs yourself with the Fabric CLI.
Check the operator arguments against the provider version that runs in Fabric.
Show me the DAG before uploading it to dbt_lab_airflow.
```

> 💡 **Portal alternative:** in the DAG editor use **Run Fabric Artifact**, select `dbt_lab_job`, then set the schedule and safety settings above.

### 5. Run it once
1. Start the Airflow environment and check the DAG imports **without errors** and is **paused**.
2. Note how many runs `dbt_lab_job` has now.
3. **Unpause** the DAG – don't also click *Trigger DAG*.
4. Watch the scheduled run:

```text
Monitor the scheduled run of schedule_dbt_lab in dbt_lab_airflow until it's finished.
Then show me:
- the Airflow task status and run ID,
- the linked dbt_lab_job run, its status, and the model and test results,
- proof that exactly one extra dbt build ran.
A saved DAG or an HTTP 202 is not proof – I need the finished runs.
```

### 6. Switch it off 🔌

```text
Pause the DAG schedule_dbt_lab, stop the dbt_lab_airflow environment and confirm it shows Stopped.
Also confirm no dbt_lab_job run is still active. Only touch my own lab items.
```

---

## ✅ Done when
- [ ] `dbt_lab_airflow` exists with a working Fabric connection
- [ ] The DAG imported without errors
- [ ] One **scheduled** run succeeded and triggered one successful `dbt_lab_job` build
- [ ] The DAG is paused and the Airflow environment is **Stopped**

## 🏆 Bonus
- Change the schedule to a daily cron at 06:00 UTC (but keep it paused!).
- Add a second task that refreshes `dbt_lab_model` after the dbt build succeeds.

---

**Lab complete:** [Return to the challenges overview](README.md)
