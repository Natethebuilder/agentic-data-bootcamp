# ❄️ Challenge 4 – Let Copilot install everything in your codespace

**Goal:** Use GitHub Copilot (agent mode) inside your codespace to install, configure and verify all the tools, skills and MCP servers for the Winter Bootcamp.

**Time:** ~15–20 minutes (Copilot does the work – you approve and sign in)

---

## Steps

### 1. Open Copilot in your codespace
Choose **one** of the options:

**Option A – Copilot Chat in VS Code (easiest)**
1. Open the **Copilot Chat** panel (`Ctrl+Alt+I`, or the Copilot icon at the top).
2. Switch the mode to **Agent**.

**Option B – GitHub Copilot CLI in the terminal**
```bash
npm install -g @github/copilot --registry=https://packagefeedproxy.microsoft.io/npm/
env -u COPILOT_GITHUB_TOKEN -u GH_TOKEN -u GITHUB_TOKEN copilot login --device-code
```
Open the verification URL displayed in the terminal (for GitHub.com,
**https://github.com/login/device**) in your own browser. Check that you are signed
in with your bootcamp GitHub account, enter the one-time code, and authorize
GitHub Copilot CLI. Wait for the terminal to confirm sign-in.

Start Copilot with your saved device-code sign-in:

```bash
env -u COPILOT_GITHUB_TOKEN -u GH_TOKEN -u GITHUB_TOKEN copilot
```

The `env -u` options remove token overrides only for these commands; they do not
delete the codespace's GitHub tokens. Inside Copilot, use `/user` to check the
account. If using `/login` instead, explicitly select **Sign in with a device code**,
not the browser/localhost callback flow.

### 2. Have your lab account ready
You need the **Entra ID Username** and **Entra ID TAP** from Challenge 1 when Copilot asks you to sign in to Azure and Fabric.

### 3. Paste the prompt below
Copy the full prompt and paste it into Copilot. Keep command approval enabled:
review and approve each command before it runs, especially installation,
authentication and configuration changes.

### 4. Sign in when asked
When Copilot shows a **Microsoft device code** for Azure or Fabric:
1. Open the verification URL displayed by the tool (usually **https://microsoft.com/devicelogin**) in your **InPrivate/Incognito window** (the one from Challenge 1).
2. Enter the code.
3. Sign in with your **Entra ID Username** + **Entra ID TAP** – *not* your work account.

---

## 📋 The prompt (adjusted for GitHub Codespaces)

````text
Keep command approval enabled. Explain each proposed command and wait for my
approval before running it. Do not enable automatic approval.

You are running inside a GitHub Codespace (Linux dev container, usually Ubuntu/Debian, user "codespace", passwordless sudo available).
There is NO desktop and NO local browser: any sign-in must use a device code flow.
Prepare this codespace for working with Microsoft Fabric, Skills for Fabric, Rayfin, Azure, GitHub Copilot and MCP servers.

Work through the steps below in order.

IMPORTANT:
- First check what is already installed. Codespaces images often already include Git, Node.js, npm, Python, Azure CLI and GitHub CLI.
- Check the currently installed version and whether an update is needed.
- Do not reinstall tools that are already correctly installed and up to date.
- If something is missing, install it using Linux commands (apt-get with sudo, npm, pip or official install scripts). Never use Windows/PowerShell/winget commands.
- Run every command non-interactively (use -y / --yes flags) so nothing hangs waiting for input.
- After installation or update, verify that the tool works.
- Use official Microsoft or GitHub documentation where possible.
- Do not assume that an installation, update, authentication or configuration succeeded. Verify it.
- Work in the current workspace folder. Anything stored outside /workspaces may be lost when the codespace is rebuilt, so tell me which files you changed.

1. Check prerequisites

Git
Check that Git is installed and working.

Node.js and npm
Require Node.js 24 LTS (major version 24), with the latest available 24.x patch.
Rayfin does not support higher Node.js major versions. Do not select Node.js 25 or later or use an unqualified latest/LTS version that could resolve above 24.
Check the active Node.js version. If it is missing, older than 24, or newer than 24, install and select version 24.
Node.js is required by several of the tools used below, including Rayfin and Microsoft Foundry tooling.
Prefer the version manager already present in the codespace (nvm): use nvm install 24, nvm use 24 and nvm alias default 24. If nvm is unavailable, use official installation instructions explicitly targeting Node.js 24.
Keep unrelated Node.js installations intact where possible and explain how to select version 24 in a new terminal.
Verify that node --version reports v24.x and that npm, npx and Rayfin use the selected Node.js 24 installation.

Python
Check whether Python 3.13 is installed.
If Python 3.13 is not installed, install it without replacing the system Python (for example with the deadsnakes PPA on Ubuntu, pyenv, or uv - pick what works in this container).
Create a Python 3.13 virtual environment in the workspace folder named .venv for Fabric-related Python tooling.
Install Python packages into this virtual environment rather than globally.
Verify that Python and pip are working from the virtual environment.
Do not replace another working Python installation.

Azure CLI
Check whether Azure CLI is installed and whether it needs an update.
Documentation: https://learn.microsoft.com/en-us/cli/azure/install-azure-cli-linux
Verify that the CLI works after installation or update.

GitHub CLI
Check whether GitHub CLI is installed and whether it needs an update.
Documentation: https://github.com/cli/cli/blob/trunk/docs/install_linux.md
Verify that the CLI works after installation or update.

Rayfin CLI
Check whether Rayfin CLI is available and whether it needs an update.
Documentation: https://learn.microsoft.com/en-us/fabric/apps/cli-reference
Use the current Linux installation guidance from the documentation.
Verify that Rayfin works after installation or update.

2. Authentication

When the required CLI tools are installed, verify authentication.
For Azure and Fabric I sign in with my bootcamp LAB account (Entra ID Username + Entra ID TAP from the MicroHack console), NOT my work account.

Azure CLI
Check whether I am logged in.
If needed, authenticate with: az login --use-device-code
Show me the device code and wait for me to finish signing in.
Verify the authenticated account and active Azure subscription. If there are multiple subscriptions, show them and ask me which one to use.

Fabric CLI
Check whether the Fabric CLI used by the installed Fabric tooling is installed (install it into the .venv if needed) and whether I am logged in.
If needed, authenticate with a device code flow (or reuse the Azure CLI login if the Fabric CLI supports it).
Verify that authentication succeeded, for example by listing my Fabric workspaces.

GitHub CLI
Codespaces already provide a GITHUB_TOKEN environment variable for GitHub CLI.
Check with: gh auth status
If that token is missing or lacks the scopes needed for the steps below, ask me before changing it, then authenticate with: gh auth login --web (device code flow).
Verify that authentication succeeded.

Do not assume authentication succeeded just because a login command completed.

3. Install or update AI skills

Check whether the following skills are already installed and up to date.
Install or update them when necessary.
Do not maintain duplicate copies of the same skills if an existing installation can simply be updated.
Install the skills where GitHub Copilot in this codespace can find them (for example the workspace .github folder or the Copilot user configuration in the home directory) and tell me where you put them.

Azure Skills
https://github.com/microsoft/azure-skills

Skills for Fabric
https://github.com/microsoft/skills-for-fabric

Rayfin / Fabric Apps Skills
https://github.com/microsoft/rayfin/blob/main/skills/rayfin-getting-started/SKILL.md
Use the Rayfin CLI and documentation to determine the current recommended way to install or update the Rayfin agent files and skills.

Microsoft Foundry Skills
Documentation: https://learn.microsoft.com/en-us/azure/foundry/how-to/develop/use-microsoft-foundry-skill?tabs=copilot-cli
Check whether the Microsoft Foundry Skill is already available.
Install or update it when necessary using the current recommended installation method from the documentation.

Be aware that some Azure/Foundry skill installation methods may also configure Azure MCP and Foundry MCP servers.
Do not create duplicate MCP configurations.

4. Configure MCP servers

Check whether the following MCP servers are already configured and working.
Configure them for BOTH VS Code in the browser (.vscode/mcp.json in the workspace) and GitHub Copilot CLI (~/.copilot/mcp-config.json) if both are in use.
Do not create duplicate MCP server configurations.
Prefer remote (HTTP) MCP servers where available, because Docker may not be available in the codespace.

Microsoft Learn MCP Server
Documentation: https://learn.microsoft.com/en-us/training/support/mcp
Check whether the Microsoft Learn MCP Server is already configured.
If it is missing, configure it using the current Microsoft documentation.
Verify that the MCP server can actually be discovered and used by the coding agent.

GitHub MCP Server
https://github.com/github/github-mcp-server
Check whether the GitHub MCP Server is already configured.
If it is missing, configure it using the current GitHub documentation (prefer the remote server at https://api.githubcopilot.com/mcp/).
Verify that it can actually be discovered and used by the coding agent.

Azure / Foundry MCP servers
Check whether installation of the Azure Skills or Microsoft Foundry Skill already configured Azure MCP and/or Foundry MCP servers.
If they are already configured and working, do not configure them again.
Verify that the available MCP servers can actually be discovered and used.

If a newly configured MCP server only becomes visible after a reload, tell me exactly what to reload (for example: Developer: Reload Window in VS Code, or restart the copilot CLI).

5. Final validation

When everything is complete, perform a final validation.

Give me a compact status report (as a table) containing:
- Tool/component
- Installed version where applicable
- Updated: yes/no
- Authentication status where applicable
- Skills installed and/or updated
- MCP servers configured
- MCP servers successfully discovered
- Any remaining actions, warnings or problems

Specifically verify:
- Git works
- node --version reports v24.x, and npm, npx and Rayfin use that Node.js 24 LTS installation
- npm works
- npx works
- Python 3.13 works
- The Python virtual environment (.venv) works
- Azure CLI works
- Azure CLI authentication works (with my lab account)
- GitHub CLI works
- GitHub authentication works
- Fabric CLI authentication works
- Rayfin works
- Azure Skills are available
- Skills for Fabric are available
- Rayfin/Fabric Apps skills are available
- Microsoft Foundry Skill is available
- Microsoft Learn MCP is available
- GitHub MCP is available
- Azure/Foundry MCP servers are available if installed

Do not just tell me which commands I should run.
Perform the checks, installation, updates and configuration where possible, then verify the result.

Fabric Apps rule

Whenever I ask you to create, modify or troubleshoot a Microsoft Fabric app:
Use the installed Rayfin / Fabric Apps skills.
Always check the Rayfin repository for the latest guidance, examples, supported patterns and capabilities:
https://github.com/microsoft/rayfin
Also use the current Rayfin CLI documentation:
https://learn.microsoft.com/en-us/fabric/apps/cli-reference
Prefer current Rayfin patterns, skills and documentation over assumptions or outdated examples.
Before implementing something yourself, check whether Rayfin already provides the required functionality or recommended pattern.
````

---

## 🔧 What changed vs. the original prompt (for facilitators)

| Original (local Windows machine) | Codespace version |
|---|---|
| Generic "this machine" | Tells Copilot it runs in a Linux dev container with sudo and no browser |
| Install methods not specified | Linux-only installs (apt/npm/pip/official scripts), never PowerShell/winget, non-interactive flags |
| Browser-based logins | **Device code** sign-in for Azure, Fabric and GitHub |
| Any account | Explicitly uses the **lab account** (Entra ID Username + TAP) |
| `gh auth login` | Reuses the codespace's built-in `GITHUB_TOKEN` first |
| Python 3.13 install | Side-by-side install (deadsnakes/pyenv/uv), venv in the workspace as `.venv` |
| MCP config location unspecified | Configures `.vscode/mcp.json` and `~/.copilot/mcp-config.json`, prefers remote MCP servers (no Docker) |
| — | Asks Copilot to report changed files and what to reload |

---

## ✅ Done when
- [ ] Copilot shows the final status table
- [ ] Azure CLI and Fabric CLI show your **lab account** as signed in
- [ ] Microsoft Learn MCP and GitHub MCP are listed as available
- [ ] No open errors under "remaining actions, warnings or problems"

## 🆘 Stuck?
- Device code sign-in fails → make sure you use the **InPrivate window** and your **Entra ID Username + TAP**, not your work account.
- MCP servers don't show up → run **Developer: Reload Window** (`Ctrl+Shift+P`) and ask Copilot to check again.
- Something still doesn't work → follow along on screen; the session continues.

---

**Foundations complete:** [Return to the lab overview](../README.md)
