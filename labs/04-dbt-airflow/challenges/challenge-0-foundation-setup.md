# Challenge 0 - Get ready (pre-work)

**Before the 50-minute workshop.** Open this lab folder in your Codespace and
use Copilot Agent mode or Copilot CLI.

## Why

Copilot needs working tools and your lab identity. An Azure login alone doesn't
prove you can reach your Fabric data.

## Prompt

Start with the [Foundations Codespaces prompt](../../01-foundations/ChallengesCodespaces/challenge-4-install-everything-in-codespace.md#-the-prompt-adjusted-for-github-codespaces), adding this override:

```text
For Lab 04, check Git, Azure CLI, a JSON tool and my Copilot client; keep
command approval on. Skip other clients, Rayfin and local dbt, Spark or
Airflow: compute runs in Fabric.
Sign me in with az login --use-device-code --allow-no-subscriptions. I enter
my TAP on Microsoft's page myself.
Then show my account and tenant, my agentic-data-labuser- workspace and
DBTSource: names, IDs, my role and existing items. Make no Fabric changes.
```

Complete the device sign-in in a private browser with your **lab account**.

## See that it worked

- The account is yours, and both your workspace and **DBTSource** are listed.
- Your workspace role is **Contributor** and its capacity is active.
- Copilot keeps the workspace IDs for later prompts.

Missing access? Ask the organizer; don't create replacements. For
`AADSTS130507`, ask them to check your TAP, then sign in again.

**Next:** [Challenge 1](challenge-1-dbt-skills.md)
