# Lab 04 - Copilot, dbt and Airflow on Fabric

**50-minute hands-on workshop.** Ask Copilot to build, inspect its work, and verify real results.

```text
DBTSource dbo -- one schema shortcut --> your Lakehouse source schema
  --> dbt staging --> dimensions + sales fact --> Direct Lake semantic model
                           ^
                 Airflow schedules native dbt
```

Inspired by Microsoft's [90-minute dbt HOL](https://github.com/microsoft/dbt-fabric-hol/blob/main/hands-on-lab-instructions.md). This version uses **Copilot + Lakehouse Delta tables + Airflow**, not its prepared Warehouse project. Do not copy its Warehouse adapter or `jaffle_shop_*` schemas.

## Your route

| # | Challenge | Budget | Clock |
|---|---|---|---|
| 0 | [Tools and sign-in](challenge-0-foundation-setup.md) | Pre-work | Before the timer |
| 1 | [Choose your dbt guidance: reuse, create or research](challenge-1-dbt-skills.md) | 3 min (A) | 0–3 |
| 2 | [Lakehouse + one schema shortcut](challenge-2-lakehouse-and-shortcuts.md) | 7 min | 3–10 |
| 3 | [Build and test the star schema](challenge-3-dbt-pipeline.md) | 18 min | 10–28 |
| 4 | [Direct Lake semantic model](challenge-4-semantic-model.md) | 7 min | 28–35 |
| 5 | [One scheduled Airflow build + shutdown](challenge-5-airflow-schedule.md) | 15 min | 35–50 |

Challenge 1 offers three routes. Reusing the precreated skills (Option A) is the
validated skills-reuse route and fits the three-minute budget. Creating skills
(B) needs extra preparation; live Microsoft Learn MCP research (C) may add time
throughout the lab.

Two builds total: **one full interactive dbt build and one Airflow-triggered build**. No separate compile/staging runs. Review SQL or draft the DAG during startup waits.

[Optional extensions](optional-extras.md) are outside the 50 minutes. The timetable is a target, **not a completed end-to-end timing claim**.

## Before the timer

- Finish Challenge 0, including browser sign-in. Enter TAPs only on Microsoft's page; organizers ensure validity throughout the workshop.
- Organizers provide your workspace, an active dedicated **F2**, its workspace identity, and read access to **DBTSource** (5 customers, 5 products, 10 orders) for you and that identity.
- You create `dbt_lab_job` in Challenge 3, and `dbt_lab_airflow` with its workspace-identity connection in [Challenge 5](challenge-5-airflow-schedule.md#1-create-the-airflow-item-and-attach-its-connection).
- Organizers rehearse the actual F2 route, especially Airflow cold start + build + shutdown. Missing source access or identity is not a participant provisioning exercise.

## Know your workspaces

**Your agentic-data-labuser workspace** starts `agentic-data-labuser-` plus a discovered suffix. Create all lab items here as Contributor; never guess IDs or use My workspace.

**DBTSource** is shared and **read-only**. Missing or ambiguous access? Ask the organizer, don't load substitute data.

Items you use: `dbt_lab_lakehouse`, `dbt_lab_job`, `dbt_lab_model`, `dbt_lab_airflow`.

## Work safely on your F2

- **Sequence compute:** dbt → model refresh → Airflow. Stop only your own idle Spark sessions; closing tabs doesn't stop them. Airflow + the dbt build it triggers is the necessary overlap.
- **Keep dbt small:** threads 1, fail fast on, full refresh off, native scheduling off. Threads do not control Spark cluster size. Keep the provisioned pool/settings.
- **Submit once:** save the run ID; poll no faster than 30 seconds or longer `Retry-After`. A timeout/queued run is not permission to submit again.
- **Throttled?** Distinguish REST quota `429` from capacity/Spark errors. Back off read/status calls 30/60/120 seconds when no Retry-After exists, then report. Stop new compute submissions and ask the organizer; don't blindly retry writes.
- **Don't change infrastructure:** no resizing, pause/resume, role grants or pool changes. Smoothed usage can persist after a job ends; there is no guaranteed cooldown.
- **Always clean up Airflow:** paused DAG, terminal remote dbt run, environment verified Stopped—even after failure.

## Prove each step

Keep IDs and results in the conversation, never secrets. Inspect existing items before reusing them; never overwrite conflicts. A submitted job is not a successful job, and a saved model/DAG is not a working one. Record exact failures and incomplete checks honestly.

Each challenge gives you **why → prompt → success check**. Make a prediction before looking at the result.
