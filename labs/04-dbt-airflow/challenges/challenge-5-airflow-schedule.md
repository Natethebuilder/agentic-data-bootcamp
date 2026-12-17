# Challenge 5 - Schedule with Airflow, then switch it off

**15 minutes · workshop clock 35–50**

## Why

Airflow orchestrates the **existing native dbt job**. You prove one scheduled
build, not just a saved DAG, and then stop the environment.

Airflow runs dbt as your **workspace identity**, so your own access proves
nothing. Organizers give that identity read access to **DBTSource**. Don't grant
roles or change workspace settings.

## 1. Create the Airflow job and its DAG

Start when no dbt build or model refresh is running.

```text
Use the dbt skills and my workspace. Check that no dbt run or model refresh is
active, then save the current dbt_lab_job run IDs.
Create or reuse the connection dbt_lab_<my workspace suffix>: dbt Job,
workspace identity, code-first access allowed. Give me its GUID.
Create or reuse dbt_lab_airflow on the Starter pool. Don't stop it.
Write dags/schedule_dbt_lab.py from the scheduled DAG template with my
connection GUID, workspace ID and dbt_lab_job ID. Show it, upload it and read
it back. Then tell me to attach the connection.
```

## 2. Attach the connection

This is the only browser step; there's no API for it.

1. Open **dbt_lab_airflow** in your workspace.
2. In its connections panel, under **All available connections**, select **+**
   next to `dbt_lab_<suffix>`.

The DAG is already running and waits up to 15 minutes for this.

## 3. Watch the scheduled run, then shut down

```text
I attached the connection. Poll the DAG's result file and the dbt_lab_job
runs. Show the scheduled run, the one new dbt run, its six models and six
tests. Then stop dbt_lab_airflow and wait until it's Stopped, even after a
failure.
```

## See that it worked

- The result file shows a **scheduled** run, `run_dbt_build` **success** and
  the DAG **paused**.
- `dbt_lab_job` has exactly **one new run**: Completed, six models and six tests.
- The environment is **Stopped** and no dbt run is active.

Typical times: stopping takes about 6 minutes, the dbt build about 4.5. Starting
a Stopped environment takes about 10 minutes, so don't stop it before the run.

## If it fails

| Symptom | Cause and fix |
|---|---|
| `wait_for_connection` failed | The connection wasn't attached in 15 minutes. The DAG paused itself and no dbt ran. Attach it, then ask Copilot to upload the template again as `schedule_dbt_lab_2`. |
| `conn_id ... isn't defined` | Same cause: the connection is available but not attached to this Airflow job. |
| `run_dbt_build` failed with access denied | The workspace identity can't run `dbt_lab_job` or read DBTSource. Ask the organizer. |
| No result file after 15 minutes | Open **Monitor DAG** in the Airflow job and give Copilot any import error. |

**F2 warning:** Airflow's documented default use is **10 CUs**, versus F2's 2,
and it overlaps with the dbt build it triggers. Don't add nodes or retry
throttled runs; follow [F2 safety](README.md#work-safely-on-your-f2).

**Think:** why doesn't an Airflow task timeout guarantee that remote dbt compute
stopped?

**Finished?** Try [optional extensions](optional-extras.md) only after a verified
shutdown. They are outside the 50-minute workshop.
