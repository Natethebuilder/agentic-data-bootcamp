# ❄️ Challenge 3 – Create your codespace in the GitHub organization

**Goal:** Create a GitHub Codespace from the bootcamp organization. This is your lab computer in the browser – nothing to install locally.

**Time:** ~10 minutes (the first start takes a few minutes)

---

## Steps

### 1. Open the bootcamp organization
1. Sign in to **https://github.com** with the account you used in Challenge 2.
2. Go to **https://github.com/settings/organizations** and open the bootcamp organization,
   **hackathon-orange-beaver-76** (or select **Open your codespace** in your bootcamp email).

### 2. Open the lab repository
Open **https://github.com/hackathon-orange-beaver-76/agentic-data-bootcamp**.

### 3. Create the codespace
1. Select the green **`<> Code`** button.
2. Open the **Codespaces** tab.
3. Select **Create codespace on main**.
   - 💡 Want to choose machine size or region? Use **`...` → New with options**.
   - Already created one earlier today? Select it in the list to **resume** it instead of creating a new one.

### 4. Wait for VS Code to open
The codespace builds and opens **VS Code in your browser**. Wait until the terminal is ready.

### 5. Quick check
Open a terminal (`Ctrl+`` ` or **Terminal → New Terminal**) and run:

```bash
whoami && git --version && node --version && python3 --version
```

---

## ✅ Done when
- [ ] VS Code opens in your browser
- [ ] The terminal works and the quick check returns versions
- [ ] The codespace is listed at **https://github.com/codespaces** and shows it is owned/billed by the bootcamp organization

## 💡 Good to know
- Codespaces usage for the bootcamp is **billed to the GitHub organization**, not to your personal account.
- A codespace stops after a period of inactivity – just reopen it from **https://github.com/codespaces**; your files are kept.
- Don't delete your codespace during the day; you'll reuse it in every session.

---

**Next challenge:** [Challenge 4 - Prepare your codespace with Copilot](challenge-4-install-everything-in-codespace.md)
