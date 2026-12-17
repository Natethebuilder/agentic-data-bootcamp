# Solution 04: Sales pipeline with dbt and Airflow

**[Home](../Readme.md)** - [Previous Solution](solution-03.md) - [Next Solution](solution-05.md)

Follow the [challenge route](../labs/04-dbt-airflow/challenges/README.md), not the
removed notebook/project-ZIP workflow. These are acceptance checks, not a claim
that every participant run or the complete Airflow route has been validated.

## Expected results

| Challenge | Check |
| --- | --- |
| [0: Preparation](../labs/04-dbt-airflow/challenges/challenge-0-foundation-setup.md) | The lab account can access its actual participant workspace and read-only DBTSource. |
| [1: Guidance](../labs/04-dbt-airflow/challenges/challenge-1-dbt-skills.md) | A: both precreated skills are discoverable; B: reviewed custom skills are discoverable; C: Microsoft Learn MCP returns current sources. All routes distinguish Lakehouse `dbt-fabricspark` from Warehouse `dbt-fabric`. |
| [2: Source shortcut](../labs/04-dbt-airflow/challenges/challenge-2-lakehouse-and-shortcuts.md) | One schema shortcut in `dbt_lab_lakehouse`, `Tables/source` to DBTSource `Tables/dbo`, exposes 5 customers, 5 products and 10 orders. Keys reconcile and source sales total 6423.00. No data is copied into replacement seed tables. |
| [3: Native dbt](../labs/04-dbt-airflow/challenges/challenge-3-dbt-pipeline.md) | One completed unfiltered build in `dbt_lab_job`: 6 successful Delta models in `dbo` and 6 passing key tests. SQL reconciles counts and sales of 6423.00; there are no orphan fact keys or order-multiplying joins. |
| [4: Direct Lake](../labs/04-dbt-airflow/challenges/challenge-4-semantic-model.md) | `dbt_lab_model` refreshes successfully. The two dimension relationships filter the fact; DAX `[Total Sales]` is 6423.00 and `COUNTROWS('fct_sales')` is 10. Overall and filtered results agree with SQL. |
| [5: Airflow](../labs/04-dbt-airflow/challenges/challenge-5-airflow-schedule.md) | The DAG's result file shows one **scheduled** `@once` run with `run_dbt_build` successful, and `dbt_lab_job` has exactly one additional successful build (6 models, 6 tests). The DAG has **paused itself**, the environment is **Stopped**, and no dbt run remains active. |

Record actual workspace/item IDs, job run IDs and terminal outcomes, never tokens
or TAPs. A saved definition, uploaded DAG or HTTP 202 is not proof of success.
If a prerequisite or verification tool is missing, record the gap rather than
substituting sample data, a manual Airflow run or an unverified visual.

## Common failures

* **DBTSource access or the workspace identity is missing:** ask the organizer to
  complete the access checks. You create `dbt_lab_job`, `dbt_lab_airflow` and its
  connection yourself; do not recreate shared data or elevate participant permissions.
* **The shortcut conflicts with an existing `source` schema:** inspect it. Reuse
  only an exact matching schema shortcut; do not overwrite or create three
  separate table shortcuts.
* **OneLake shows tables but SQL does not:** run the SQL endpoint metadata
  refresh from Challenge 2. The source schema is `source`; the built
  staging/mart tables are `dbo`.
* **Spark is queued or throttled:** inspect owned active runs and sessions. Do
  not duplicate a submission, stop another participant's work or resize capacity.
  Follow the F2 safety guidance and involve the organizer when blocked.
* **Direct Lake refresh or filtering fails:** verify the physical table mappings,
  model-owner source access and the two active single-direction relationships.
  Do not switch to Import mode to disguise a missing Direct Lake check.
* **`wait_for_connection` failed or the log says `conn_id ... isn't defined`:**
  the connection exists but is not attached to `dbt_lab_airflow`. Select **+**
  next to it under **All available connections**; there is no API for this
  step. The DAG paused itself without starting dbt, so upload the template
  again under a new DAG ID rather than triggering it manually.
* **Airflow cannot import the DAG or cannot execute dbt:** check **Monitor
  DAG** for import errors. Access denied means the workspace identity lacks
  access to `dbt_lab_job` or DBTSource; user access does not prove it.
* **Airflow times out or fails:** the DAG pauses itself. Inspect the remote dbt
  run and wait for a terminal state or cancel that owned run through a
  supported route. Stop Airflow and verify **Stopped** even after failure. A
  task timeout does not prove that the remote job stopped.
