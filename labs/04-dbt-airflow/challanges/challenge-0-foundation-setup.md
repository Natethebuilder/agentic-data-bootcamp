# ❄️ Challenge 0 – Get your codespace ready

**Goal:** Let GitHub Copilot install, sign in and configure everything you need in your codespace, using the prompt from the Foundations lab.

**Time:** ~15 minutes

---

## Steps

### 1. Open your codespace
1. Go to **https://github.com/codespaces** and open (or resume) your bootcamp codespace.
2. Select **File → Open Folder…**, enter `/workspaces/agentic-data-bootcamp/labs/04-dbt-airflow/` and select **OK**.

### 2. Start Copilot
Open a terminal (**Terminal → New Terminal**) and run:

```bash
copilot
```

First time? Type `/login` and sign in with your **bootcamp GitHub account**.

> 💡 Prefer VS Code? Open **Copilot Chat** (`Ctrl+Alt+I`) and switch to **Agent** mode. Everything in this lab works there too.

### 3. Have your lab account ready
You need your **Entra ID Username** and **Entra ID TAP** from the MicroHack console (Credentials tab). Keep your **InPrivate/Incognito** window open for the device-code sign-ins.

### 4. Run the Foundations prompt
Paste the codespace version of the Foundations prompt:

👉 **[Foundations – Challenge 4 prompt](../../01-foundations/ChallengesCodespaces/challenge-4-install-everything-in-codespace.md#-the-prompt-adjusted-for-github-codespaces)**

Approve the commands Copilot wants to run. When it shows a **device code**:
1. Open **https://microsoft.com/devicelogin** in your InPrivate window.
2. Enter the code.
3. Sign in with your **Entra ID Username + TAP** – *not* your work account.

### 5. Check you're connected to the right workspace

```text
Using the Fabric CLI, show me which account I'm signed in with and list the Fabric
workspaces I can access. Tell me which one is my lab workspace and what my role is
in it. Also show me the items that already exist in that workspace.
Do not create, change or delete anything.
```

---

## ✅ Done when
- [ ] Copilot's final status table shows no open errors
- [ ] `az` and `fab` are signed in with your **lab account**
- [ ] Microsoft Learn MCP is listed as available
- [ ] Copilot can see your lab workspace and you are **Contributor** (or higher)

## 🆘 Stuck?
- Device code fails → use the InPrivate window and your Entra ID Username + TAP.
- MCP servers missing → **Developer: Reload Window** (`Ctrl+Shift+P`), or restart `copilot`, and ask it to check again.
- Wrong account signed in → ask Copilot: *"Sign me out of az and fab, then sign me in again with a device code."*

---

**Next challenge:** [Challenge 1 - Teach Copilot dbt](challenge-1-dbt-skills.md)
