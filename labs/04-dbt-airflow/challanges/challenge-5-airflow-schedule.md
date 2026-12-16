# Challenge 5 - Schedule with Airflow, then switch it off

**15 minutes · workshop clock 35–50**

## Why

Airflow orchestrates the **existing native dbt job**. You will prove one scheduled build—not just save a DAG—and stop the environment afterwards.

## Organizer preparation (before the timer)

Participants keep their provisioned **Contributor** role. **Member/Admin** is needed for permission setup, not as a participant workaround; workspace ownership alone does not satisfy the prerequisites or prove a scheduled run works.

Prepare **dbt_lab_airflow**, leave it **Stopped**, and make a workspace-identity Fabric connection available to the participant with **Allow Code-First Artifacts** enabled at creation. Verify that identity can execute dbt **and read DBTSource**, including any required tenant API setting. Supply the connection name and GUID. Keep Fabric Connections on, Git sync off and native dbt scheduling off. The participant attaches the connection below unless already attached.

Rehearse cold start + build + shutdown within 15 minutes on the actual F2. These are prerequisites, not participant permission-administration tasks.

Item/connection creation can be automated; granting workspace access needs **Member or Admin**. See the [API preparation notes](../skills/dbt-authoring-cli/references/lakehouse-airflow.md#api-preparation-and-permission-boundaries).

## 1. Attach the connection in Fabric

This browser step makes the prepared connection available to the DAG; creating a connection alone is not enough.

1. Open your **agentic-data-labuser** workspace—not **DBTSource**—and open **dbt_lab_airflow**. Keep the environment **Stopped**.
2. Open the item's **Connections** panel. Under **All available connections**, find the name supplied by the organizer and select **+** beside it. If already attached, do not add another connection.
3. Confirm the connection is added to this Airflow item, not merely available. Give Copilot its **connection GUID**, not its name.
4. In the item settings, confirm **Fabric Connections** is enabled and **Git sync** is off. If these settings are wrong, the connection is missing, or **+** fails, ask the organizer to fix preparation before starting compute.

**Check:** the connection is attached and the environment is still **Stopped**. Follow Microsoft's [connection setup guide](https://learn.microsoft.com/en-us/fabric/data-factory/apache-airflow-jobs-workspace-identity) for the UI, but do **not** use its **Run DAG** step: this challenge requires a scheduled run.

## 2. Ask Copilot to prepare and guide the run

```text
Use the successful dbt_lab_job and prepared dbt_lab_airflow in my workspace.
Verify the saved dbt command is unfiltered build, native scheduling off,
and no dbt/notebook/model-refresh workload remains active.
Inspect Airflow's pool/state and attached Fabric connection; use its GUID, not name.
Verify workspace-identity execution and source access. My user access is not proof.
If preparation or both API and portal monitor/stop routes are missing, stop before compute.
Don't create identities, grant roles, introduce secrets or change workspace settings.
If you cannot control the browser, guide me through the browser steps below;
wait for my confirmations rather than claiming you clicked or verified the UI.

Keep Airflow Stopped while preparing. Write dags/schedule_dbt_lab.py:
- DAG schedule_dbt_lab, schedule "@once", UTC start_date in the past
- catchup False, max_active_runs 1, is_paused_upon_creation True, retries 0
- MSFabricRunJobOperator from airflow.providers.microsoft.fabric.operators.run_item
- resolved fabric_conn_id, workspace_id, item_id of dbt_lab_job
- job_type "DataBuildToolJob"; verify against the deployed provider version
- wait_for_termination True, deferrable False, timeout 1500, check_interval 30
- execution_timeout 30 minutes, dagrun_timeout 35 minutes
Show the DAG for review. Upload to the managed dags folder and read it back;
local files alone do not run. Don't install Airflow locally.

Start the environment. Verify import succeeds and the DAG is paused.
Check existing history: don't rerun a consumed @once schedule or substitute a manual run.
Record all current dbt run IDs and UTC time, following pagination.
Unpause ONCE; don't also trigger manually.
Monitor the scheduled task and its linked dbt job through terminal results.
Show the scheduled Airflow run ID, linked dbt run ID, model/test results,
and before/after run-ID comparison proving exactly one extra build.
HTTP 202, uploaded code or an imported DAG alone is not success.

Always clean up, including on failure:
pause the DAG; inspect the remote dbt run (task timeout doesn't cancel it);
wait for terminal state or use supported cancellation on that owned run.
Stop this Airflow environment and verify Stopped, no active dbt runs,
and native scheduling still disabled. Report any cleanup failure explicitly.
```

## 3. Run once in your browser

Use these steps when Copilot cannot control the UI. Keep Copilot informed at each checkpoint; do not unpause until it has recorded the baseline.

1. After Copilot confirms the DAG is uploaded, **start** the Airflow environment in Fabric. Wait until it is running, then open the **Apache Airflow UI**.
2. Find **schedule_dbt_lab** in the DAG list. Confirm there are no import errors, it is **Paused**, and it has no previous scheduled run. If missing, broken or already used, leave it paused and give Copilot the error/history; do not trigger it to troubleshoot.
3. Ask Copilot to record the existing **dbt_lab_job** run IDs and UTC time. Once confirmed, use the DAG's pause/unpause toggle to **unpause once**. Do **not** select **Run DAG / Trigger DAG**.
4. Open the new DAG run. Confirm its run type is **scheduled**, then open its task and logs. Wait for a terminal result; do not trigger again while waiting. Give Copilot the Airflow run ID, linked dbt run ID and any error. Copilot checks the actual dbt results, not just the Airflow status.
5. **On success or failure**, pause the DAG. Have Copilot confirm the remote dbt run has ended or cancel that owned run through a supported route. In Fabric, **stop** this Airflow environment and wait for **Stopped**; closing the browser does not stop compute.

**Check:** Copilot compares the before/after dbt run IDs and reports exactly one new build, six successful models and six passing tests. If the run failed, report it as failed—not completed—and still perform cleanup.

## See that it worked

- Airflow shows **one successful scheduled run**, not a manual run.
- Its linked dbt build passed all six models and six tests.
- DAG **Paused**, environment **Stopped**, and no dbt build left active.

**F2 warning:** documented default Airflow consumption is **10 CUs**, versus F2's 2 CUs; Airflow and its triggered Spark job overlap. Bursting does not guarantee completion. Don't increase nodes or retry throttled runs; follow [F2 safety](README.md#work-safely-on-your-f2). Creation can auto-start compute—check state if organizers are still preparing it.

**Think:** why doesn't an Airflow task timeout guarantee that remote dbt compute stopped?

**Finished?** Try [optional extensions](optional-extras.md) only after verified shutdown. They are outside the 50-minute workshop.
