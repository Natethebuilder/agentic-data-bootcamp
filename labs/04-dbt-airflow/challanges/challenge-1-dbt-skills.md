# Challenge 1 - Give Copilot the dbt skills

**3 minutes · workshop clock 0–3**

## Why

The bundled skills explain native Fabric dbt jobs and their Lakehouse adapter. Skills provide guidance—not authentication, permissions or execution tools.

## Prompt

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
Don't install local dbt or create Fabric items yet.
```

## See that it worked

- Both skills are discoverable in the client you actually use.
- Copilot can explain the adapter choice and distinguish guidance from execution.

**Think:** what could go wrong if a skill's documentation snapshot is outdated?

Creating your own skill (Option B) or using documentation only (Option C) is an [optional extension](optional-extras.md#4-create-your-own-skill).

**Next:** [Challenge 2](challenge-2-lakehouse-and-shortcuts.md)
