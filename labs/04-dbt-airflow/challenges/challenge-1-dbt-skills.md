# Challenge 1 - Choose how Copilot learns native Fabric dbt

**3 minutes for Option A · workshop clock 0–3**

## Why

Copilot needs guidance for native Fabric dbt jobs and their Lakehouse adapter.
Choose **one** route: reuse prepared skills, create your own skills, or research
the current documentation with Microsoft Learn MCP as you go.

Skills and documentation provide guidance, not authentication, permissions or
execution tools. All routes keep the same lab goals and safety checks.

| Option | How you work | Status |
|---|---|---|
| A | Reuse the precreated skills in this lab's `skills/` directory. | Validated skills-reuse route; recommended for the workshop timebox. |
| B | Ask Copilot to create skills from current official documentation. | Alternative; allow extra preparation and review time. |
| C | Use Microsoft Learn MCP to research each step on the fly, without creating skills. | Alternative; allow extra research time throughout the lab. |

The three-minute budget applies to Option A. Prepare Option B before the timer
or allow more time; Option C may extend the later challenges. Neither alternative
is presented as a validated end-to-end route.

## Option A - Reuse the precreated skills

Paste this prompt from `labs/04-dbt-airflow`:

```text
Use Option A: reuse this lab's dbt-authoring-cli and dbt-consumption-cli skills.
Read both SKILL.md files under skills/ and their relevant companion references.
Explain one benefit and one limitation of reusing them.

For Copilot CLI, run copilot skill add ./skills from labs/04-dbt-airflow,
then copilot skill list. Preserve both sibling folders and shared references.
Reload skills if needed.
For VS Code Agent mode, verify this client's actual skill discovery instead:
CLI registration alone does not activate skills in VS Code.
If unavailable here, use the configured Copilot CLI for the remaining challenges.

Confirm the Lakehouse adapter is dbt-fabricspark, not the Warehouse dbt-fabric.
Remember Option A for later challenges and use these skills as guidance.
Don't install local dbt/Spark/Airflow or create Fabric items yet.
```

**Check:** both bundled skills are discoverable in the client you actually use,
including their companion references. Registration alone does not prove a dbt
job can execute.

## Option B - Create your own skills

Paste this prompt instead of Option A:

```text
Use Option B: create my own skills for native Fabric dbt, rather than registering
or copying the bundled skills. Research current official Microsoft documentation;
use Microsoft Learn MCP if available, otherwise read official Microsoft Learn pages.
If you cannot access the documentation, report the gap rather than inventing guidance.

Inspect this Copilot client's supported skill format and discovery locations.
Propose a new fabric-dbt-lakehouse-guide skill with SKILL.md name/description
frontmatter and any companion references. Don't overwrite existing skills.
Cover native job discovery and configuration, dbt-fabricspark vs dbt-fabric,
Lakehouse profiles, complete project definition deployment/readback, source()/ref(),
Delta models and tests, execution permissions, run monitoring and result inspection.
Include source URLs and distinguish documented facts from unverified assumptions.

Include this lab's boundaries: keep DBTSource read-only; use my participant
workspace; threads 1, full refresh off, native scheduling off; submit each build
once and monitor its terminal results. Don't elevate roles or change pools.
Explain the handoff to Direct Lake modeling and scheduled Airflow execution,
including paused-DAG/Stopped-environment cleanup; the dbt skill is not a modeling
or Airflow execution tool.

Show the proposed files for review before writing or registering them.
After I approve, create them in a supported location and verify actual discovery
in this client; don't claim CLI registration activates VS Code skills.
Remember Option B and the new skill for later challenges.
Don't install local dbt/Spark/Airflow, create Fabric items, or submit jobs yet.
```

**Check:** you have reviewed the generated skill, its official source links and
limits. Copilot can discover it in your active client. Generated guidance is not
validated just because its file is well formed.

## Option C - Learn on the fly with Microsoft Learn MCP

Paste this prompt instead of Option A or B:

```text
Use Option C: use Microsoft Learn MCP to research native Fabric dbt on the fly.
Don't create/register dbt skills or rely on the bundled dbt skills for this route.
First verify this session can actually search and fetch Microsoft Learn content.
If Microsoft Learn MCP is unavailable, stop and help me enable it or ask me to
choose Option A or B; don't silently replace it with assumed knowledge.

Search and read current official documentation for native Fabric dbt jobs,
the Fabric Lakehouse adapter dbt-fabricspark (not Warehouse dbt-fabric),
profiles, project definitions, models/tests, permissions, execution and monitoring.
Summarize the workflow with source links and identify gaps before any execution.
Use the native managed runtime, not instructions for running local dbt.

Remember Option C for the remaining challenges. Whenever a later prompt says
"use the dbt skills", instead research that step through Microsoft Learn MCP.
Before each new operation, verify the current API/UI, supported parameters and
permissions in the docs; cite the source and explain what remains unverified.
Research Direct Lake and Airflow separately when those challenges need them.
Documentation/MCP search is not an execution tool or proof a job succeeded.

Keep DBTSource read-only and use my participant workspace. Keep threads 1,
full refresh off and native scheduling off. Don't elevate roles or change pools.
Submit each authorized build once, monitor terminal results, and always perform
the lab's paused-DAG/Stopped-Airflow cleanup after scheduling.
Don't install local dbt/Spark/Airflow, create Fabric items, or submit jobs yet.
```

**Check:** Microsoft Learn MCP returns actual documentation, and Copilot can cite
the sources behind its adapter choice and proposed workflow. No skill files are
needed for this route.

## See that it worked

- You chose one route and completed its check above.
- Copilot can explain why this lab needs **dbt-fabricspark**, not **dbt-fabric**,
  and distinguish guidance from authentication, permissions and execution.
- Copilot remembers your choice. In later prompts, "use the dbt skills" means
  the bundled skills for A, your reviewed skills for B, or live Learn MCP research
  for C. The required lab outputs and success checks do not change.
- No Fabric items were created and no compute was started in this challenge.

**Think:** what do you gain and lose by using a reviewed skill snapshot versus
researching documentation at each step?

After the workshop, [compare or extend your guidance](optional-extras.md#4-create-your-own-skill)
without starting extra compute.

**Next:** [Challenge 2](challenge-2-lakehouse-and-shortcuts.md)
