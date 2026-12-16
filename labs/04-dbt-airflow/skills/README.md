# Reviewed native Fabric dbt skills

| Skill | Purpose |
|---|---|
| [dbt-authoring-cli](dbt-authoring-cli/SKILL.md) | Author/configure native dbt Jobs, projects, profiles and commands; distinguish Lakehouse Spark/Delta from Warehouse execution. |
| [dbt-consumption-cli](dbt-consumption-cli/SKILL.md) | Discover/inspect jobs, definitions, run history, logs and results. Inspection alone does not authorize starting a job. |

Install **both directories together**, including every companion reference.
The consumption skill links to shared references under the authoring skill.
These are reviewed snapshots, not a promise that every documented feature has
been exercised. See the [Learn coverage matrix](dbt-authoring-cli/references/microsoft-learn-reference.md)
and [refresh/validation policy](dbt-authoring-cli/references/refresh-and-validation.md).

## Use with GitHub Copilot CLI

Open a GitHub Codespace of the bootcamp repository (see the
[lab page](../README.md#work-in-a-github-codespace-recommended)), extract the
bootcamp's Student ZIP or clone the bootcamp repository. After
reviewing the files, run this from this lab's folder, `labs/04-dbt-airflow`, in
a terminal:

```bash
copilot skill add ./skills
copilot skill list
```

Directory registration adds that location to your personal Copilot settings;
keep the extracted checkout at that path. In an existing Copilot session use
`/skills reload`, then check `/skills list`. Verify that the resolved skills
are enabled and point to the intended copy, particularly if another plugin
already supplies the same names.

For the challenge edition, begin with [Challenge 0](../challenges/challenge-0-foundation-setup.md)
and choose Option A in [Challenge 1](../challenges/challenge-1-dbt-skills.md).
The CLI's directory-add confirmation shows the registered path; `copilot skill list`
may show only skill names and descriptions. CLI registration does not by itself
activate the skills in VS Code Agent mode. Verify discovery in the client you use.

Do not register only a single raw SKILL.md URL: a single-file install does not
provide this bundle's companion references. The plain `skills/` folder is not
automatically a project skill-discovery location. Other clients have their own
installation/discovery rules; follow the documentation for your client.

Skills do not install Fabric tools, grant permissions or create resources.
Use Microsoft Learn MCP, if available, for current official documentation.
Do not install local dbt or an external Airflow runtime for the native lab.
These two dbt skills do not supply every modeling or orchestration capability.
Follow [Challenge 4](../challenges/challenge-4-semantic-model.md) for Direct Lake
and [Challenge 5](../challenges/challenge-5-airflow-schedule.md) for the Airflow
preparation, browser steps and acceptance checks.
The [rehearsal notes](dbt-authoring-cli/references/api-first-lakehouse.md)
record observations and limits, not a guarantee of success in your workspace.
Airflow creation can start compute; verify its state immediately.

## Source, refresh and license

These snapshots come from a reviewed Skills for Fabric contribution.
Follow the [refresh policy](dbt-authoring-cli/references/refresh-and-validation.md)
when reviewing updates. Preserve both skill folders and their companion
references; the previous bundle-generation tools are no longer shipped.
Do not automatically overwrite installed skills.

Shared Fabric documentation links point to Microsoft's upstream repository.
The complete bundled skills retain the separate [MIT license](LICENSE).
