# Native Lakehouse dbt and Airflow orchestration

## Select the execution engine, not just the project location

| Target | Adapter | SQL dialect | Materialized output |
|---|---|---|---|
| Fabric Warehouse | `dbt-fabric` | T-SQL | Warehouse tables |
| Fabric Lakehouse | `dbt-fabricspark` | Spark SQL via Fabric Livy | Delta tables in OneLake |

`project.projectType` describes where the **project files** live; it does not
select the transformation engine. A project stored in a Lakehouse can still
target a Warehouse. The Lakehouse SQL analytics endpoint is read-only for table
data and cannot execute dbt writes.

Checked against Microsoft Learn on 2026-11-30, the documented managed runtime V1.0 includes dbt Core 1.11,
Python 3.12, `dbt-fabric` 1.10.0 and `dbt-fabricspark` 1.12.2. Consult the
[runtime matrix](https://learn.microsoft.com/en-us/fabric/data-factory/dbt-job-overview#supported-adapters-and-runtime)
before pinning assumptions; these are managed-runtime versions, not a request
to install adapters locally.

For a Lakehouse target, select **Fabric Lakehouse** in the dbt job's adapter
settings and choose the target Lakehouse. Retrieve its saved definition using
[definition-workflow.md](definition-workflow.md), preserve the profile and
connection fields, and overlay the project. The observed native Lakehouse
profile is now documented in [api-first-lakehouse.md](api-first-lakehouse.md):
`profileType=Lakehouse`, target schema `dbo`, and nested connection type
`Lakehouse`. It was saved and read back through the public definition API.
This is observed compatibility evidence, not an expansion of the older public
definition article's examples into a universal contract.

For schema-enabled Lakehouses, keep `lakehouse` and `schema` distinct:
`lakehouse: sales_lakehouse`, `schema: dbo`. In adapter 1.12.2, setting both
to the Lakehouse name can select legacy/non-schema naming behavior. Declare a
source's catalog with `database: "{{ target.lakehouse }}"`, `schema: seed`;
inspect its rendered relation instead of promising three-part SQL. The verified
native run rendered sources as `seed.customers` in the bound Lakehouse.

**Adapter-specific schema behavior:** the managed 1.12.2 macro delegates to
`generate_schema_name_for_env`, not dbt's default concatenating macro.
For a non-`prod` target it returns `target.schema`, even when `+schema: gold`
is configured. The tested native run put all six models in `dbo`; it did **not**
create `dbo_gold` or `dbo_staging`. With a `prod` target, the macro can use the
custom schema as-is. Inspect the actual target and manifest. For a minimal
native lab, omit custom schema settings and use the explicitly saved target
schema; folders still organize the project without selecting physical schemas.

## Layered SQL project

Use a project name that matches the key under `models` and `seeds`. Confirm
adapter schema behavior instead of assuming that folder names become schemas.

```yaml
name: analytics_project
version: 1.0.0
config-version: 2
profile: analytics_project
model-paths: ["models"]
seed-paths: ["seeds"]
models:
  analytics_project:
    staging:
      +materialized: table
      +file_format: delta
    marts:
      +materialized: table
      +file_format: delta
```

Use small seeds only for static reference data or demonstrations, not bulk
production ingestion. Use `ref()` between models; add `not_null`, `unique`, and
relationship tests on the relevant keys. Confirm that Spark staging views are
visible on the intended consumption surface; Direct Lake consumes curated
physical Delta tables, not Spark views.

For adapter **1.12.2**, explicitly using `file_format: delta` selects the
Delta replace-table materialization path. Do not copy options such as
`auto_optimize` from a newer GitHub main branch without checking that exact
managed adapter tag. The upstream dbt setup guide describes **self-hosted**
`profiles.yml` and pip installation too; native Fabric jobs do not require
either a local adapter install or credentials in the project ZIP.

## Constrain Spark separately from dbt threads

Start a tiny lab with one 4-vCore / 28-GB driver and one executor of the same
size, dynamic executors 1–1. A custom MemoryOptimized/Small pool must allow
**two nodes** (for example autoscale 1–2). A maximum of one node caused
`SparkSettingsComputeExceedsPoolLimit`: 8 claimed vCores versus a 4-vCore
pool limit. `threads=1` alone cannot fix that error.

Select the pool for the notebook. Change a workspace default only with explicit
approval in a dedicated lab workspace, save its original value, and restore
that field afterwards. Verify actual session details; do not assume native dbt
uses the notebook's `%%configure` cell or that a successful notebook proves
dbt's resource allocation. The tested native dbt session independently reported
4 driver cores / 28 GB, 4 executor cores / 28 GB, one executor and dynamic
allocation maximum one. Stop only owned sessions; never pause a shared
capacity. Spark startup/idle also consume resources; a CU figure requires
Capacity Metrics, not extrapolation from row count.

For seed-loading Spark SQL, alias VALUES columns **inside** a SELECT subquery:

```sql
MERGE INTO seed.example AS target
USING (SELECT * FROM VALUES (1, 'sample')
       AS sample(id, label)) AS source
ON target.id = source.id
WHEN NOT MATCHED THEN INSERT (id, label) VALUES (source.id, source.label);
```

`USING (VALUES ...) AS source(id, label)` failed with
`COLUMN_ALIASES_NOT_ALLOWED` in the tested Spark runtime. Before any inserts,
compare existing rows with the expected sample and reject conflicts/duplicates.
An insert-only MERGE is repeatable but does not repair conflicting existing
values. Never solve a small lab load by dropping existing tables.

## Orchestrate the existing native job

Use the Fabric Airflow provider to trigger the **native dbt job**, not a local
dbt CLI subprocess. Attach an authorized Fabric connection to the Airflow item.
For Fabric-managed connections, use its connection **GUID**, not its display
name; ordinary Airflow UI connection IDs are a different resolution path.
Enable triggers in the Airflow environment before using `deferrable=True`.

### Scheduled DAG template

Challenge 5 uses this DAG. Upload it while the environment runs, then have the
participant attach the connection:

- `wait_for_connection` waits up to 15 minutes for the attachment, so the
  upload and the browser click can happen in either order.
- `is_paused_upon_creation=False` with `@once` runs once as a **scheduled**
  run as soon as Airflow parses the file; no unpause or manual trigger is needed.
- `pause_and_record` runs even after a failure. It pauses the DAG and writes
  `dags/_results/<dag_id>.json`, which Copilot reads through the files API.

```python
import json
import os
from datetime import datetime, timedelta, timezone

from airflow import DAG
from airflow.exceptions import AirflowNotFoundException
from airflow.hooks.base import BaseHook
from airflow.models.dag import DagModel
from airflow.operators.python import PythonOperator
from airflow.providers.microsoft.fabric.operators.run_item import MSFabricRunJobOperator
from airflow.sensors.python import PythonSensor

DAG_ID = "schedule_dbt_lab"
CONNECTION_ID = "<connection-guid>"
WORKSPACE_ID = "<workspace-guid>"
DBT_JOB_ID = "<dbt_lab_job-guid>"
RESULT_FILE = os.path.join(os.path.dirname(os.path.abspath(__file__)), "_results", f"{DAG_ID}.json")


def connection_attached():
    try:
        BaseHook.get_connection(CONNECTION_ID)
        return True
    except AirflowNotFoundException:
        return False


def pause_and_record(**context):
    dag_run = context["dag_run"]
    DagModel.get_dagmodel(DAG_ID).set_is_paused(is_paused=True)
    result = {
        "dag_run_id": dag_run.run_id,
        "run_type": str(dag_run.run_type),
        "finished_utc": datetime.now(timezone.utc).isoformat(),
        "tasks": {ti.task_id: str(ti.state) for ti in dag_run.get_task_instances() if ti.task_id != "pause_and_record"},
        "dag_paused": True,
    }
    os.makedirs(os.path.dirname(RESULT_FILE), exist_ok=True)
    with open(RESULT_FILE, "w", encoding="utf-8") as handle:
        json.dump(result, handle, indent=2)


with DAG(
    dag_id=DAG_ID,
    schedule="@once",
    start_date=datetime(2026, 1, 1, tzinfo=timezone.utc),
    catchup=False,
    max_active_runs=1,
    is_paused_upon_creation=False,
    dagrun_timeout=timedelta(minutes=60),
    default_args={"retries": 0},
) as dag:
    wait_for_connection = PythonSensor(
        task_id="wait_for_connection",
        python_callable=connection_attached,
        poke_interval=30,
        timeout=15 * 60,
        mode="poke",
    )
    run_dbt_build = MSFabricRunJobOperator(
        task_id="run_dbt_build",
        fabric_conn_id=CONNECTION_ID,
        workspace_id=WORKSPACE_ID,
        item_id=DBT_JOB_ID,
        job_type="DataBuildToolJob",
        wait_for_termination=True,
        deferrable=False,
        timeout=1500,
        check_interval=30,
        execution_timeout=timedelta(minutes=30),
    )
    pause = PythonOperator(
        task_id="pause_and_record",
        python_callable=pause_and_record,
        trigger_rule="all_done",
    )

    wait_for_connection >> run_dbt_build >> pause
```

Upload with `PUT /v1/workspaces/{id}/apacheAirflowJobs/{itemId}/files/dags/schedule_dbt_lab.py?beta=true`
(`Content-Type: application/octet-stream`) and read it back with `GET` on the
same path. Read the result from `files/dags/_results/schedule_dbt_lab.json`.
A `@once` run is consumed even when it fails: to retry, upload the template
again with a new `DAG_ID` rather than triggering a manual run.

The published Fabric provider **0.1.1** documents
`job_type="DataBuildToolJob"` (alias `DBT`) for native dbt jobs;
do not reject it based on the older REST `jobType=Execute` example. These values
are version/surface-specific: inspect the deployed provider and job definition
when troubleshooting a mismatch. Do not silently try multiple run requests,
which can duplicate execution.

Do not treat a portal generator value such as `DBTItems` as interchangeable
with the published provider's values. Inspect the provider installed in the
actual Fabric runtime and obtain a real task/run result before claiming that
the DAG works.

Creating the Airflow item **automatically starts compute**. Observed StarterPool
settings were Small, five nodes and OneHourInactivity; inspect actual settings
rather than promising a specific auto-pause delay. Keep the environment running
for the run: stopping took about 6 minutes and starting a Stopped environment
about 10 minutes before DAGs ran. `is_paused_upon_creation` does not pause an
existing DAG, and a consumed `@once` run never repeats. Leave native dbt
scheduling disabled. After terminal task and native-job outcomes, verify the
DAG is paused and the environment is Stopped. An Airflow timeout does not prove
a remote run ended.

The portal's **Run DAG / Trigger DAG** action creates a manual run and is not
an alternative to observing the `@once` schedule.

Workspace identity guidance requires **Allow Code-First Artifacts** when
creating the Fabric connection (it cannot be changed later) and attaching that
connection to the Airflow item. Fabric Connections are on by default unless
the job uses Git sync or overrides the reserved `AZURE_CLIENT_ID`,
`AZURE_TENANT_ID` and `AZURE_AUTHORITY_HOST`. Check the specific execute
endpoint's role requirements; do not assume a generic Contributor statement
satisfies every endpoint. Do not enable a tenant-wide API setting on behalf of
a participant without administrator approval.

### Runtime evidence (DBTTest2, 2026-12-17)

A trial workspace ran the challenge route through the public APIs: dbt passed
(six models, six tests, 6423.00), then an Airflow item with an **unattached**
code-first workspace-identity connection ran a `@once` DAG with
`is_paused_upon_creation=False`:

- Runtime: Airflow 2.10.5, `apache-airflow-providers-microsoft-fabric` 0.1.1,
  `apache-airflow-providers-microsoft-azure` 12.0.0, `azure-identity` 1.19.0,
  Python 3.12. The secrets backend is
  `airflow.providers.microsoft.fabric.secrets.fabric_secret_backend.FabricSecretBackend`.
- The DAG ran as run type `scheduled` once the environment started, with no
  unpause or UI trigger. A final `all_done` task paused the DAG through
  `DagModel.set_is_paused` and wrote JSON next to the DAG, which the files API
  returned. The files API also works while the environment is Stopped.
- `BaseHook.get_connection(<guid>)` raised `AirflowNotFoundException: The
  conn_id ... isn't defined`, and `MSFabricRunJobOperator` failed with
  `Connection '<guid>' not found`. No dbt run started.
- DAG code cannot fall back to the identity: `AZURE_CLIENT_ID` is all zeros,
  so every `azure-identity` credential failed with `AADSTS700038`. Attaching
  the connection in the UI is required, and no attach API was found: the item
  connections API returned an empty list and the item definition has no
  connection fields.
- Environment-settings GET returned HTTP 500; stop returned HTTP 400 while the
  environment was `Starting`.

The [template above](#scheduled-dag-template) was then uploaded to the
**running** environment, still without attaching the connection. The DAG was
parsed and its scheduled run started within about a minute of the upload.
`wait_for_connection` timed out after 15 minutes, `run_dbt_build` was
`upstream_failed`, the DAG paused itself and the files API returned the result
file. No dbt run started, and the environment was stopped afterwards.

Not yet verified end to end: attaching while the environment runs, and a
scheduled dbt build under the workspace identity.

## API preparation and permission boundaries

Do not treat all Airflow preparation as administrator-only:

| Action | Documented requirement / verified outcome |
|---|---|
| Create an Airflow item | Contributor; supported by the [create API](https://learn.microsoft.com/en-us/rest/api/fabric/apacheairflowjob/items/create-apache-airflow-job). Creation can start compute. |
| Create a code-first connection | Signed-in caller with `Connection.ReadWrite.All`; the payload below was accepted and read back in the fresh participant account. |
| Grant workspace access to its identity | Member or Admin, per [Add Workspace Role Assignment](https://learn.microsoft.com/en-us/rest/api/fabric/core/workspaces/add-workspace-role-assignment). Contributor cannot grant it. |
| Attach a Fabric connection | The [workspace-identity guide](https://learn.microsoft.com/en-us/fabric/data-factory/apache-airflow-jobs-workspace-identity#add-connections-to-your-airflow-job) documents the item's **All available connections → +** UI. No public attachment API was established in this rehearsal. |

First list existing connections, following pagination. Reuse an exact compatible
connection rather than creating duplicates. For a new connection, discover its
creation method and parameters with `GET /v1/connections/supportedConnectionTypes`;
the observed dbt method is `DataBuildToolJob.Actions` with no parameters.
Use `POST https://api.fabric.microsoft.com/v1/connections`:

```json
{
  "connectivityType": "ShareableCloud",
  "displayName": "dbt_lab_workspace_identity",
  "connectionDetails": {
    "type": "DataBuildToolJob",
    "creationMethod": "DataBuildToolJob.Actions",
    "parameters": []
  },
  "privacyLevel": "Organizational",
  "credentialDetails": {
    "credentials": {"credentialType": "WorkspaceIdentity"},
    "singleSignOnType": "None",
    "connectionEncryption": "NotEncrypted",
    "skipTestConnection": false
  },
  "allowUsageInUserControlledCode": true
}
```

Read back `GET /v1/connections/{connectionId}` and verify the authentication
kind and code-first flag. This [documented connection API](https://learn.microsoft.com/en-us/rest/api/fabric/core/connections/create-connection)
needs no client secret. A successful creation/test is **not** proof of
attachment, target execution rights, or access through the source shortcut.

An authorized organizer must grant the workspace identity target access and
source read permissions. For DBTSource Spark/OneLake reads, share the source
Lakehouse with **Read** plus **Read all with Apache Spark**, or equivalent
existing authorization; SQL-only read access is insufficient. See
[Lakehouse sharing](https://learn.microsoft.com/en-us/fabric/data-engineering/lakehouse-sharing).
Confirm the tenant permits that identity to call Fabric public APIs; do not
change the tenant setting from a participant session. Retain the stopped-item
handover until authorization, attachment, monitoring and shutdown are ready.

### Isolated trial rehearsal

On 2026-12-16, an explicitly requested separate workspace was created on an
accessible **FTL64 trial**, with the participant as workspace Admin. Native dbt
and Direct Lake passed again (six models, six tests and three DAX checks).
The identity received Contributor in that new workspace. The account's
existing Member access in DBTSource allowed source Viewer plus a separate
OneLake role granting Read on only the three source tables; existing roles
were preserved. Role names must start with a letter and contain only letters
and digits; an underscore-containing name was rejected before creation.

Airflow creation auto-started compute. One stop request reached Stopped after
eleven 30-second polling waits, excluding request time. The paused-on-creation
DAG was uploaded and read back, but item connections remained empty and no
scheduled run/provider import was verified. The documented environment GET
also returned `airflowWebUrl`; a credential-free REST probe at that host
timed out while stopped, which does not establish running-state reachability.
Environment-settings GET returned HTTP 500 even as workspace Admin.

The trial removes the target permission-administration blocker, not the
unverified attachment/monitoring steps. It does not certify F2 consumption or
the 15-minute Airflow budget. Keep this explicit test/organizer route separate
from the normal participant workshop; do not require participants to create
trials or administer permissions on shared source workspaces.

The DAG above runs dbt only. It **does not refresh a semantic model**.
If requested, hand off Direct Lake model creation, framing/refresh, and DAX
verification to `semantic-model-authoring`. Make downstream refresh depend on
successful dbt termination, not just an accepted trigger.

## Verify the actual outputs

Check the dbt job's terminal status, failed/skipped models, and tests; then
validate target row counts, key uniqueness, nulls, orphan foreign keys, and
business aggregates. For a Lakehouse, verify that curated tables are Delta.
For Airflow, confirm the task links to the expected dbt job instance and the DAG
finished successfully. For Direct Lake, separately verify relationships,
measures, framing/refresh and DAX results against the curated tables. Do not
substitute counts from a demonstration or claim live execution from saved logs.

Sources:
- [Common dbt job patterns](https://learn.microsoft.com/en-us/fabric/data-factory/common-dbt-job-patterns)
- [Configure a dbt job](https://learn.microsoft.com/en-us/fabric/data-factory/dbt-job-configure)
- [Run Fabric items with Airflow](https://learn.microsoft.com/en-us/fabric/data-factory/apache-airflow-jobs-run-fabric-item-job)
- [Fabric Airflow provider: job types and GUID secrets backend](https://pypi.org/project/apache-airflow-providers-microsoft-fabric/)
- [Airflow workspace identity and limitations](https://learn.microsoft.com/en-us/fabric/data-factory/apache-airflow-jobs-workspace-identity)
- [Lakehouse adapter tag v1.12.2](https://github.com/microsoft/dbt-fabricspark/tree/v1.12.2)
- [Self-hosted adapter setup (not a native-job install step)](https://docs.getdbt.com/docs/local/connect-data-platform/fabricspark-setup)
