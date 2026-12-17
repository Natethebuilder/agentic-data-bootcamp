# Lab 04: Sales pipeline with dbt and Airflow

**[Start here: workshop overview and challenge route](challenges/README.md).**

Use Copilot to connect read-only shared sales data through one Lakehouse schema
shortcut, build and test a native Fabric dbt project, verify a Direct Lake model,
then schedule one Airflow build and stop the environment.

## Work in a GitHub Codespace (recommended)

Reuse the codespace prepared in Lab 01. Open
`/workspaces/agentic-data-bootcamp/labs/04-dbt-airflow/` with **File > Open Folder**
and complete [Challenge 0](challenges/challenge-0-foundation-setup.md) before the
workshop timer. Use your lab account for Azure and Fabric and keep command
approval enabled.

The route targets 50 minutes after pre-work. Option A's bundled-skill reuse has
been validated; creating skills or researching with Learn MCP can take longer.
Challenge 5 has been rehearsed up to the browser attach; the attached scheduled
build has not yet been verified end to end.

## Prerequisites

Organizers provide your own workspace on an active dedicated F2, its workspace
identity, and read access to **DBTSource** for you and that identity. As
workspace Contributor, you create every lab item yourself. Copilot follows the
lab's [rules](.github/copilot-instructions.md); the only browser step is
attaching the Airflow connection in
[Challenge 5](challenges/challenge-5-airflow-schedule.md#2-attach-the-connection).

Keep DBTSource read-only and leave Labs 02 and 03's items alone. Missing source
data, identity or access are organizer prerequisites, not instructions to create
substitute data or grant yourself roles.

## Challenges

1. [Choose your dbt guidance: reuse, create or research](challenges/challenge-1-dbt-skills.md).
2. [Connect the shared source through one schema shortcut](challenges/challenge-2-lakehouse-and-shortcuts.md).
3. [Build and test the star schema](challenges/challenge-3-dbt-pipeline.md).
4. [Create and verify the Direct Lake model](challenges/challenge-4-semantic-model.md).
5. [Prove one scheduled Airflow build and shut down](challenges/challenge-5-airflow-schedule.md).

Copilot creates the dbt project during Challenge 3. Use each challenge's prompts
and success checks to build and verify your own work.

## Safety and verification

Follow the [F2 safety rules](challenges/README.md#work-safely-on-your-f2).
Sequence dbt, model refresh and Airflow; submit each authorized build once.
Always leave the DAG **Paused**, Airflow **Stopped**, and no dbt run active.
Report incomplete checks honestly.

The [walkthrough](../../walkthrough/solution-04.md) summarizes expected evidence
and common failures. Try [optional extensions](challenges/optional-extras.md) only
after shutdown is verified.
