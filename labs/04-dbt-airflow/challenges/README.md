# Lab 04 - Copilot, dbt and Airflow on Fabric

**50-minute hands-on workshop.** Ask Copilot to build, inspect its work and
verify real results.

```text
DBTSource dbo -- one schema shortcut --> your Lakehouse source schema
  --> dbt staging --> dimensions + sales fact --> Direct Lake semantic model
                           ^
                 Airflow schedules native dbt
```

Inspired by Microsoft's [90-minute dbt HOL](https://github.com/microsoft/dbt-fabric-hol/blob/main/hands-on-lab-instructions.md).
This version uses **Copilot, Lakehouse Delta tables and Airflow**, not its
Warehouse project.

## Your route

| # | Challenge | Budget | Clock |
|---|---|---|---|
| 0 | [Tools and sign-in](challenge-0-foundation-setup.md) | Pre-work | Before the timer |
| 1 | [Choose your dbt guidance: reuse, create or research](challenge-1-dbt-skills.md) | 3 min (A) | 0–3 |
| 2 | [Lakehouse + one schema shortcut](challenge-2-lakehouse-and-shortcuts.md) | 7 min | 3–10 |
| 3 | [Build and test the star schema](challenge-3-dbt-pipeline.md) | 18 min | 10–28 |
| 4 | [Direct Lake semantic model](challenge-4-semantic-model.md) | 7 min | 28–35 |
| 5 | [One scheduled Airflow build + shutdown](challenge-5-airflow-schedule.md) | 15 min | 35–50 |

Option A in Challenge 1 is the validated route; B and C take longer. There are
two dbt builds in total: one in Challenge 3 and one triggered by Airflow.
[Optional extensions](optional-extras.md) are outside the 50 minutes.

Copilot follows this lab's [rules](../.github/copilot-instructions.md), so the
prompts stay short. Open the lab folder itself so Copilot loads them.

## Before the timer

- Finish Challenge 0, including the browser sign-in.
- Organizers provide your workspace on an active dedicated **F2**, its
  workspace identity, and read access to **DBTSource** (5 customers, 5
  products, 10 orders) for you and that identity.
- You create every lab item yourself. In Challenge 5 you attach one
  connection in the browser; Copilot does the rest.

## Know your workspaces

- **Your workspace** starts with `agentic-data-labuser-`. Create all lab items
  here: `dbt_lab_lakehouse`, `dbt_lab_job`, `dbt_lab_model`, `dbt_lab_airflow`.
- **DBTSource** is shared and **read-only**. Missing access? Ask the organizer;
  don't load substitute data.

## Work safely on your F2

- **One workload at a time:** dbt, then the model refresh, then Airflow.
- **Keep dbt small:** threads 1, fail fast on, full refresh off, native
  schedule off.
- **Submit once:** a queued or slow run is not a reason to submit again.
- **Throttled?** Stop submitting compute and ask the organizer. Don't resize,
  pause or resume capacity or change pools.
- **Always stop Airflow**, even after a failure, and check it shows **Stopped**.

## Prove each step

Each challenge gives you **why → prompt → success check**. Make a prediction
before you look at the result. A submitted job is not a successful one, and a
saved DAG is not a working one.
