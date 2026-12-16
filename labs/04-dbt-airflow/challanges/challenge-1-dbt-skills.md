# ❄️ Challenge 1 – Teach Copilot dbt

**Goal:** Skills for Fabric doesn't cover dbt. Decide how Copilot will learn to work with **native Fabric dbt jobs**, then set it up.

**Time:** ~10 minutes (Option B can take longer)

---

## First: what does Copilot already know?

```text
Inspect the skills and MCP tools available in this client.
Which of them explicitly support:
- native Fabric dbt Jobs,
- the Fabric Lakehouse dbt adapter (dbt-fabricspark),
- Apache Airflow Jobs in Fabric?
Separate "guidance" (skills, docs) from "execution" (CLI, MCP tools that can act).
List the gaps. Do not install, create or change anything yet.
```

Now **pick one** of the three options. There's no wrong answer – discuss the trade-off with your neighbour.

| Option | What you do | Good for | Watch out for |
|---|---|---|---|
| **A – Reuse** | Install the reviewed dbt skills from this lab's `skills` folder | Fast and tested | Snapshot – may lag behind the docs |
| **B – Create** | Let Copilot research and write your own dbt skill | Learning how skills work, reusable for your team | Takes longer, review what it writes |
| **C – Nothing** | Let Copilot figure it out with Microsoft Learn MCP | Always current docs | Copilot has to re-research every time |

---

## Option A – Reuse the skills from the repo

The `skills` folder contains `dbt-authoring-cli` and `dbt-consumption-cli`. Install **both folders together** – they share reference files.

```text
In the folder labs/04-dbt-airflow/skills there are two Copilot skills:
dbt-authoring-cli and dbt-consumption-cli.
1. Read both SKILL.md files and summarize what each skill does and does not cover.
2. Install both skills for GitHub Copilot CLI with: copilot skill add ./skills
   (run it from labs/04-dbt-airflow).
3. Verify with: copilot skill list
   Check both are enabled and point to this folder, not to another copy.
4. Tell me to run /skills reload if the current session doesn't see them yet.
```

> ⚠️ Don't install a single `SKILL.md` from a URL – you'd miss the companion references.

---

## Option B – Create your own dbt skill

```text
I want you to create a reusable GitHub Copilot skill called "fabric-dbt-lakehouse"
that helps me build native dbt Jobs on a Microsoft Fabric Lakehouse.

Research first, write second:
1. Use the Microsoft Learn MCP server to find the current official documentation for:
   - Fabric dbt Job overview, supported adapters and runtime versions
   - Configuring a native dbt Job (adapter, profile, schema, threads, fail fast, full refresh)
   - The Fabric Lakehouse adapter (dbt-fabricspark) and Lakehouse-only patterns
   - dbt Job permissions (Contributor vs Member) and the REST API / Fabric CLI for dbt Jobs
   - Running a dbt Job from Apache Airflow in Fabric
2. Look at how existing skills are structured in https://github.com/microsoft/skills-for-fabric
   and follow the same layout (SKILL.md with a clear description, plus a references folder).
3. Write the skill to .github/skills/fabric-dbt-lakehouse/ with:
   - when to use it (and when NOT to use it),
   - prerequisites and permissions,
   - step-by-step workflow: create job → configure adapter → import/author project → build → verify,
   - dbt best practices: sources, staging (stg_), marts (dim_/fct_), not_null/unique/relationships tests,
   - safety rules: verify runs completed, don't install local dbt, one Spark workload on an F2,
   - links to every Microsoft Learn page you used.
4. Show me the skill, then register it so Copilot can find it and verify it shows up.
Do not create any Fabric resources in this step.
```

---

## Option C – Let Copilot figure it out

Nothing to install. Just make sure Microsoft Learn MCP works:

```text
Use the Microsoft Learn MCP server to find the current documentation on native dbt Jobs
in Microsoft Fabric with the Lakehouse adapter. Give me a 10-line summary of how to create,
configure and run one, with the links you used. Don't create anything.
```

---

## ✅ Done when
- [ ] You chose an option and can explain **why**
- [ ] Copilot can explain how a native Fabric dbt job with the Lakehouse adapter works
- [ ] (A/B) The dbt skill shows up as enabled in `copilot skill list` / `/skills list`

## 💡 Remember
A skill gives **guidance**, Learn MCP gives **documentation**. Neither gives Copilot permissions or creates anything – that still happens through the Fabric CLI, the REST API or the portal.

---

**Next challenge:** [Challenge 2 - Create your lakehouse and shortcuts](challenge-2-lakehouse-and-shortcuts.md)
