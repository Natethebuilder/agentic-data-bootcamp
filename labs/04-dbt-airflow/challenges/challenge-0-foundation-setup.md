# Challenge 0 - Get ready (pre-work)

**Before the 50-minute workshop.** Open this lab in your Codespace and use Copilot Agent mode or Copilot CLI.

## Why

Copilot needs working tools and your lab identity. A successful Azure login alone does not prove access to Fabric data.

## Prompt

Start with the [Foundations Codespaces prompt](../../01-foundations/ChallengesCodespaces/challenge-4-install-everything-in-codespace.md#-the-prompt-adjusted-for-github-codespaces), adding this override:

```text
For Lab 04, inspect and reuse Git, Azure CLI, a JSON tool and my Copilot client.
Keep command approval on. Skip other clients, Rayfin, and local dbt/Spark/Airflow:
compute runs in Fabric. Use Microsoft Learn MCP if exposed, otherwise official docs.
Authenticate with az login --use-device-code --allow-no-subscriptions.
Never put my TAP or tokens in commands/files; I enter the TAP on Microsoft's page.
Don't sign out another user or change subscriptions, roles or workspace settings.

Verify my account and tenant. List Fabric workspaces using az rest with
--resource https://api.fabric.microsoft.com, following pagination.
Resolve my workspace starting agentic-data-labuser- and the shared DBTSource.
Show actual names, IDs, my role and existing items; don't guess the suffix.
If ambiguous, ask. Treat DBTSource as read-only. Make no Fabric changes yet.
```

Complete device sign-in in a private browser with your **lab account**.

## See that it worked

- The account is yours; your participant workspace and **DBTSource** are both accessible.
- Your workspace role is **Contributor** and its capacity is available.
- Copilot records the actual workspace IDs for later prompts.

Missing source/workspace access? Ask the organizer; don't create replacements. For `AADSTS130507`, ask them to check the TAP and repeat browser sign-in when advised. Restarting capacity does not fix authentication.

**Next:** [Challenge 1](challenge-1-dbt-skills.md)
