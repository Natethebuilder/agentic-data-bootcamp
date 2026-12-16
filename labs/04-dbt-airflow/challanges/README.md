# ❄️ Lab 04 – dbt & Airflow on Microsoft Fabric (challenge edition)

In this lab **GitHub Copilot is your data engineer**. You tell it what you want, check what it does, and verify the results. You'll go from three source tables to a tested star schema, a semantic model and a scheduled pipeline.

```
DBTSource (customers, products, orders)
   └─shortcuts─► dbt_lab_lakehouse ──dbt──► stg_* ──dbt──► dim_customer, dim_product, fct_sales ──► semantic model
                                                         ▲
                                              Airflow schedules the dbt job
```

## Challenges

| # | Challenge | What you build | Time |
|---|---|---|---|
| 0 | [Get your codespace ready](challenge-0-foundation-setup.md) | Tools, sign-in, MCP servers | 15 min |
| 1 | [Teach Copilot dbt](challenge-1-dbt-skills.md) | dbt skills (reuse, create or Learn MCP) | 10 min |
| 2 | [Lakehouse + shortcuts](challenge-2-lakehouse-and-shortcuts.md) | `dbt_lab_lakehouse` with shortcuts to `customers`, `products`, `orders` | 10 min |
| 3 | [Build the dbt pipeline](challenge-3-dbt-pipeline.md) | dbt job → read sources → staging → star schema + id tests | 40 min |
| 4 | [Semantic model](challenge-4-semantic-model.md) | Direct Lake semantic model on the star schema | 15 min |
| 5 | [Schedule with Airflow](challenge-5-airflow-schedule.md) | Airflow job that runs your dbt job | 20 min |

## Before you start
- You finished the **Foundations** challenges: you have your **Entra ID Username + TAP**, joined the GitHub org and have a codespace.
- Your Fabric workspace and F2 capacity are ready (see the MicroHack console). You are a workspace **Contributor**.
- Your organizers have your capacity switched on.

## House rules for working with Copilot
1. **Read before you approve.** Copilot shows the commands it wants to run – check them.
2. **Verify, don't trust.** A job that was *submitted* is not a job that *succeeded*. Always ask Copilot to prove the result.
3. **One Spark workload at a time.** Your F2 is small. Stop notebook sessions before running dbt.
4. **Only touch your own items.** Don't change workspace settings, capacities or other people's work.
5. **Stuck?** Ask Copilot *"What went wrong and what are my options?"* before trying something new.

## Item names used in this lab

| Item | Name |
|---|---|
| Your lakehouse | `dbt_lab_lakehouse` |
| dbt job | `dbt_lab_job` |
| Semantic model | `dbt_lab_model` |
| Airflow job | `dbt_lab_airflow` |
