# Challenge 1 - Choose how Copilot learns native Fabric dbt

**3 minutes for Option A · workshop clock 0–3**

## Why

Copilot needs guidance for native Fabric dbt jobs and their Lakehouse adapter.
Choose **one** route. Guidance isn't authentication, permission or execution;
the lab's goals and checks are the same for every route.

| Option | How you work | Status |
|---|---|---|
| A | Reuse the precreated skills in this lab's `skills/` folder. | Validated; fits the 3 minutes. |
| B | Have Copilot create your own skill from the official docs. | Allow extra time to review it. |
| C | Research each step live with Microsoft Learn MCP. | Allow extra time in every challenge. |

## Option A - Reuse the precreated skills

```text
Option A: reuse the dbt-authoring-cli and dbt-consumption-cli skills in
skills/. Copilot CLI: run copilot skill add ./skills from labs/04-dbt-airflow,
then copilot skill list. VS Code Agent mode: check this client really discovers
them; if not, use Copilot CLI for this lab.
Read both SKILL.md files and their references. Confirm the Lakehouse adapter
is dbt-fabricspark, not the Warehouse dbt-fabric.
```

**Check:** both skills are listed in the client you use.

## Option B - Create your own skill

```text
Option B: create my own skill fabric-dbt-lakehouse-guide from official
Microsoft Learn docs (via Learn MCP if available); don't copy the bundled
skills. Cover native dbt jobs, dbt-fabricspark vs dbt-fabric, the Lakehouse
profile, deploying project files, running and monitoring a build, and reading
the results. Cite sources and mark what's unverified.
Show me the files first; after I approve, save them where this client
discovers skills and verify that it does.
```

**Check:** you reviewed the skill and its sources, and Copilot lists it.

## Option C - Research live with Microsoft Learn MCP

```text
Option C: don't use skills. First check that Microsoft Learn MCP can search
and fetch docs; if not, help me enable it or switch to A or B.
Research native Fabric dbt jobs with the dbt-fabricspark Lakehouse adapter:
profile, project files, build, monitoring and results. Summarize the workflow
with source links. In later challenges, "use the dbt skills" means: look up
that step in Learn first and cite it.
```

**Check:** Learn MCP returns real docs, and Copilot cites them.

## See that it worked

- Copilot explains why this lab needs **dbt-fabricspark**, not **dbt-fabric**.
- Copilot remembers your route: in later prompts, "use the dbt skills" means
  A's bundled skills, B's reviewed skill or C's live research.
- No Fabric items were created and no compute started.

**Think:** what do you gain and lose with a reviewed skill snapshot versus
researching at each step?

**Next:** [Challenge 2](challenge-2-lakehouse-and-shortcuts.md)
