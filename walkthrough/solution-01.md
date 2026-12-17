# Solution 01: Foundations

**[Home](../Readme.md)** - [Previous Solution](solution-00.md) - [Next Solution](solution-02.md)

Follow the [Lab 01 overview](../labs/01-foundations/README.md) and complete the
Codespaces challenges in order. The expected result is a working browser-based
development environment, not a local installation.

## Expected results

| Challenge | Check |
| --- | --- |
| [1: Lab account](../labs/01-foundations/ChallengesCodespaces/challenge-1-microhack-login.md) | The participant can sign in to the MicroHack console when it opens and find their lab credentials. Never collect credentials in a report or commit. |
| [2: GitHub and Copilot](../labs/01-foundations/ChallengesCodespaces/challenge-2-github-org-and-copilot-billing.md) | The participant's personal GitHub account has the required organization access and working Copilot access. |
| [3: Codespace](../labs/01-foundations/ChallengesCodespaces/challenge-3-create-codespace.md) | The codespace runs in the browser and the participant can open Copilot. Keep it for subsequent labs. |
| [4: Setup prompt](../labs/01-foundations/ChallengesCodespaces/challenge-4-install-everything-in-codespace.md) | Copilot's final report verifies installed tools, account sign-ins, skills and MCP availability, and lists any incomplete checks. |

Use the personal GitHub account for GitHub, Codespaces and Copilot; use the lab
account for Azure and Fabric. Copilot CLI uses the documented device-code flow.
Keep command approval enabled, and enter the TAP only on Microsoft's sign-in page.

## Common failures

* **Console sign-in is unavailable before the event:** follow Challenge 1's
  opening-time guidance; do not substitute a work account for the lab identity.
* **Copilot CLI uses the wrong account or a localhost callback:** follow
  Challenge 4's device-code commands and verify the account with `/user`.
* **A tool, skill or MCP server is missing:** inspect the actual error and client
  discovery/configuration. Installed files alone do not prove availability.
* **Azure sign-in succeeds but Fabric access fails:** verify the lab account,
  tenant and workspace access before proceeding. Ask the organizer about missing
  access; do not grant roles or report setup as complete.

The [local setup prompt](../labs/01-foundations/ChallangesCopilotCLI/copilot-prompt.md)
is an optional route after Codespaces setup, not the required workshop entry point.
