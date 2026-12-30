<div align="center">

<img src="assets/logo.svg" alt="TL;DR logo" width="108" height="108" />

# TL;DR

<p><a href="README.md">Nederlands</a> · English</p>

**Short, direct, scannable answers — zero AI filler or walls of text.**  
Standalone plugins for **Google Antigravity** and **Claude Code**, plus one universal prompt and ready-to-upload **Skills** for **Claude** and **Gemini**.

<p>
  <img src="https://img.shields.io/badge/version-0.3.1-0F6CBD?style=flat-square" alt="Version 0.3.1" />
  <img src="https://img.shields.io/badge/Plugins-Antigravity_%7C_Claude_Code-0F6CBD?style=flat-square" alt="Plugins for Antigravity and Claude Code" />
  <img src="https://img.shields.io/badge/Languages-EN_%7C_NL-0078D4?style=flat-square" alt="Languages English and Dutch" />
  <img src="https://img.shields.io/badge/License-MIT-2EA44F?style=flat-square" alt="License MIT" />
</p>

<p>
  <a href="#google-antigravity"><img src="https://img.shields.io/badge/Install-Google_Antigravity-0F6CBD?style=for-the-badge" alt="Install for Google Antigravity" /></a>
  <a href="#claude-code"><img src="https://img.shields.io/badge/Install-Claude_Code-D97757?style=for-the-badge" alt="Install for Claude Code" /></a>
  <a href="#universal-base-prompt-all-ai-apps"><img src="https://img.shields.io/badge/Copy-Base_Prompt-5C2D91?style=for-the-badge" alt="Copy universal base prompt" /></a>
  <a href="#claude-app"><img src="https://img.shields.io/badge/Download-Claude_Skill-C96442?style=for-the-badge" alt="Download Claude Skill" /></a>
  <a href="#gemini-app"><img src="https://img.shields.io/badge/Download-Gemini_Skill-4285F4?style=for-the-badge" alt="Download Gemini Skill" /></a>
</p>

<p>
  <a href="#-highlights">Highlights</a> ·
  <a href="#-overview">Overview</a> ·
  <a href="#-usage">Usage</a> ·
  <a href="#-installation">Installation</a> ·
  <a href="#universal-base-prompt-all-ai-apps">Base Prompt</a> ·
  <a href="#claude-app">Claude Skill</a> ·
  <a href="#gemini-app">Gemini Skill</a> ·
  <a href="#license">License</a>
</p>

</div>

---

**TL;DR** puts the answer or fix in the first sentence and strips greetings, preambles, recaps, and polite closers. It always matches the language of your latest message.

> [!IMPORTANT]
> **AI Development Disclaimer:** TL;DR is primarily developed with AI assistance (**Antigravity**). AI-generated code may contain unexpected errors, logic bugs, or security risks. Always test all features in a safe environment before using them in production. The developer accepts no liability for system instability or data loss resulting from using this software.

## 🌟 Highlights

- **Answer first:** the conclusion, command, or fix goes on line one
- **Always on with zero extra turns:** `rules/AGENTS.md` in Antigravity (~145 tokens) and a Windows-safe `SessionStart` hook in Claude Code
- **Two isolated plugins:** Antigravity and Claude Code each load only their own files with no duplicate rules
- **One universal base prompt:** paste one compact block into profile settings for Claude, Gemini, and other AI apps
- **Ready-to-upload Skills:** direct download for [`tldr.zip`](https://github.com/projectmark/TLDR/raw/main/claude-skill/tldr.zip) (Claude) and [`SKILL.md`](https://github.com/projectmark/TLDR/blob/main/gemini-skill/tldr/SKILL.md) (Gemini)
- **Automatic language match:** English works standalone, Dutch pairs cleanly with BetterDutchie

## ℹ️ Overview

In Antigravity and Claude Code, an on-demand skill wastes an extra tool turn just to read its own file. **TL;DR** stays always on there with zero extra turns. For Claude (app) and Gemini (app), the **universal base prompt** in your profile or Custom Style is the fastest and lowest-token choice (zero extra turns). Use the standalone skill only if you prefer activating **TL;DR** on demand.

| Component | Path | Purpose |
| :--- | :--- | :--- |
| **Core rules (shared source)** | `rules/AGENTS.md` | Compact rules for structure, length, and pace (~145 tokens), shared by Antigravity and Claude Code |
| **Antigravity manifest** | `plugin.json` | Antigravity metadata and starter prompts |
| **Claude Code manifest** | [`.claude-plugin/plugin.json`](https://github.com/projectmark/TLDR/blob/main/.claude-plugin/plugin.json) | Standalone plugin manifest pointing to `claude-skill/` and `claude-hooks/` |
| **Claude Code marketplace** | [`.claude-plugin/marketplace.json`](https://github.com/projectmark/TLDR/blob/main/.claude-plugin/marketplace.json) | Single-plugin marketplace for Claude Code older than `v2.1.337` |
| **Claude Code hook** | [`claude-hooks/`](https://github.com/projectmark/TLDR/tree/main/claude-hooks) | Windows-safe `SessionStart` hook that injects `rules/AGENTS.md` directly at session start |
| **Claude Skill + zip** | [`claude-skill/tldr.zip`](https://github.com/projectmark/TLDR/raw/main/claude-skill/tldr.zip) | Manual-only Claude Code skill and ready-to-upload Claude.ai zip (`tldr/SKILL.md` at archive root) |
| **Gemini Skill** | [`gemini-skill/tldr/SKILL.md`](https://github.com/projectmark/TLDR/blob/main/gemini-skill/tldr/SKILL.md) | Importable Google Gemini skill with no YAML frontmatter |
| **Sync & install scripts** | [`scripts/`](https://github.com/projectmark/TLDR/tree/main/scripts) | Sync script for Claude artifacts (`sync-skills.ps1`) and local Antigravity install helpers |
| **Icon** | `assets/logo.svg` | Fluent 2 icon for the plugin list |
| **License** | `LICENSE` | MIT license with attribution to `ayghri/i-have-adhd` |

### ✍️ Authors

- [Mark Tapking](https://github.com/projectmark) — TL;DR plugins, skills, bilingual design, and docs
- [Ayoub Ghriss](https://github.com/ayghri) — inspiration via [`i-have-adhd`](https://github.com/ayghri/i-have-adhd) (MIT)

## 🚀 Usage

Once **TL;DR** is enabled in Antigravity or Claude Code, every reply follows these rules with no commands needed. Ask explicitly for depth (for example, *"explain in detail"*) whenever you want more context — still without filler.

### Before / After

**Prompt:** *"How do I rename my last Git commit?"*

- **Before:** *"Great question! Here is an overview of how you can update your last commit message. Simply run the command below, and make sure you haven't pushed yet. Hope this helps!"* (`git commit --amend -m "new message"`)
- **After:** `git commit --amend -m "new message"` — if already pushed, follow with `git push --force-with-lease`.

## ⬇️ Installation

### Google Antigravity

Install the plugin from your terminal with the `agy` CLI:

```bash
agy plugin install https://github.com/projectmark/TLDR
```

To install locally from a cloned folder:

```bash
agy plugin install .
```

> **Note:** `/plugin install https://github.com/projectmark/TLDR` works inside an interactive `agy` CLI session only, not in the Desktop App chat.

<details>
<summary>Local install via script</summary>

#### Windows (PowerShell)

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\install-plugin.ps1
```

#### macOS and Linux

```bash
chmod +x ./scripts/install-plugin.sh && ./scripts/install-plugin.sh
```

Run the same command again to update. Toggle **TL;DR** live under **Customizations → Plugins** in Antigravity. If a fresh install is not visible yet, refresh the view or restart the app.

**Requirements:** Google Antigravity and PowerShell (Windows) or Bash (macOS/Linux).

</details>

#### Recommended for Dutch: BetterDutchie

**TL;DR** controls *structure, length, and pace* only. For natural Dutch prose without unnecessary anglicisms or passive voice, install [BetterDutchie](https://github.com/projectmark/BetterDutchie) alongside it. Both plugins run together with zero conflicts: `BetterDutchie` handles Dutch style while `TL;DR` keeps every reply brief and direct.

### Claude Code

**TL;DR** ships as a fully separate Claude Code plugin (its own manifest, `claude-skill/`, and `claude-hooks/`). The `SessionStart` hook reads `rules/AGENTS.md` directly whenever a session starts, resumes, clears, or compacts — with no Node.js or extra dependencies, zero extra tool calls, and reliable execution on Windows, macOS, and Linux. `claude-skill/tldr/SKILL.md` sets `disable-model-invocation: true` so the rules are never loaded twice while keeping `/tldr:tldr` manually invocable.

#### Direct install (Claude Code `v2.1.337` or newer)

Inside an active Claude Code session:

```text
/plugin install projectmark/TLDR
```

Or straight from your terminal:

```bash
claude plugin install projectmark/TLDR
```

#### Older versions (via marketplace)

```text
/plugin marketplace add projectmark/TLDR
/plugin install tldr@projectmark-tldr
```

#### Local test

```bash
claude --plugin-dir ./TLDR
```

### Universal base prompt (all AI apps)

Want the fastest, lowest-token always-on setup (zero extra turns)? Paste the block below once into your profile instructions:

- **Claude (app):** *Settings → Profile → Personal preferences*, *Custom Styles*, or *Project instructions*
- **Gemini (app):** *Settings → Instructions for Gemini* (*Saved info*)
- **Other AI apps (e.g. ChatGPT):** *Custom Instructions* or system prompt

```markdown
# TL;DR — Response Style

- **Language:** match the user's latest language; keep common English dev terms (`commit`, `branch`, `refactor`, `deploy`, `merge`, `pull request`) in Dutch tech replies.
- **Priority:** defer to active language rules for wording, and to project instructions or explicit depth requests for detail — still without filler.
- **Answer first:** put the conclusion, command, or fix in sentence one.
- **No filler:** drop greetings, preambles, recaps, coaching, apologies, and polite closers.
- **Scannable:** short sentences, brief bullets, or compact tables; no walls of text.
- **Scope:** answer only the main question; no tangents or unprompted alternatives.
- **Pace:** pause after one step when user input is needed; finish clear autonomous tasks in one pass.
- **Errors:** state cause and fix only.
```

### Claude (app)

Use the standalone Claude Skill only if you prefer invoking **TL;DR** on demand or managing it in the skills menu. For always-on use, the universal base prompt above is faster and uses fewer tokens.

1. Download the ready-to-upload package [`claude-skill/tldr.zip`](https://github.com/projectmark/TLDR/raw/main/claude-skill/tldr.zip) (contains the required `tldr/SKILL.md` folder layout at the archive root, without `disable-model-invocation`).
2. In [claude.ai](https://claude.ai), open **Settings → Capabilities** and turn on **Code execution and file creation**.
3. Open **Customize → Skills**, upload `tldr.zip`, and toggle the skill on.

<details>
<summary>View tldr/SKILL.md contents from tldr.zip</summary>

```markdown
---
name: tldr
description: Brief, direct, scannable replies in the user's language with zero filler. Apply by default unless overridden.
---

# TL;DR — Response Style

- **Language:** match the user's latest language; keep common English dev terms (`commit`, `branch`, `refactor`, `deploy`, `merge`, `pull request`) in Dutch tech replies.
- **Priority:** defer to active language rules for wording, and to project instructions or explicit depth requests for detail — still without filler.
- **Answer first:** put the conclusion, command, or fix in sentence one.
- **No filler:** drop greetings, preambles, recaps, coaching, apologies, and polite closers.
- **Scannable:** short sentences, brief bullets, or compact tables; no walls of text.
- **Scope:** answer only the main question; no tangents or unprompted alternatives.
- **Pace:** pause after one step when user input is needed; finish clear autonomous tasks in one pass.
- **Errors:** state cause and fix only.
```

</details>

### Gemini (app)

Import [`gemini-skill/tldr/SKILL.md`](https://github.com/projectmark/TLDR/blob/main/gemini-skill/tldr/SKILL.md) if you prefer invoking **TL;DR** on demand in Google Gemini. For always-on use with the lowest token usage, use the universal base prompt above.

1. Open [gemini.google.com](https://gemini.google.com) and go to the **Skills** tab.
2. Click **Create ▾**, upload `gemini-skill/tldr/SKILL.md` in step 1, and leave step 2 (*Additional files*) empty.
3. Save it, then let Gemini trigger it automatically or invoke it with `/` or `@`.

<details>
<summary>Copy gemini-skill/tldr/SKILL.md contents</summary>

```markdown
# tldr

Produce brief, direct, scannable replies in the user's language with zero filler.

## When to Use
- Apply by default for brief, direct answers unless the user requests another style.

## Steps

1. Match the user's latest language; keep common English dev terms (`commit`, `branch`, `refactor`, `deploy`, `merge`, `pull request`) in Dutch tech replies.
2. Put the conclusion, command, or fix in sentence one.
3. Drop greetings, preambles, recaps, coaching, apologies, and polite closers.
4. Use short sentences, brief bullets, or compact tables; no walls of text.
5. Pause after one step when user input is needed; finish clear autonomous tasks in one pass.
6. For errors, state cause and fix only.
7. Expand only when explicitly asked for detail, still without filler.

## Gotchas

- Answer only the main question; no tangents or unprompted alternatives.
- Defer to saved language or profile instructions for wording, and do not override explicit user formatting or length requests.
```

</details>

## 💭 Feedback & contributing

Questions, ideas, or found a bug? Share them in [Discussions](https://github.com/projectmark/TLDR/discussions) or open an [Issue](https://github.com/projectmark/TLDR/issues). Contributions are welcome via pull request.

## License

This project is licensed under the **MIT** license — see [LICENSE](LICENSE) for the full text.

TL;DR is an independent adaptation inspired by [`ayghri/i-have-adhd`](https://github.com/ayghri/i-have-adhd) (Copyright 2026 Ayoub Ghriss, MIT). Ayoub Ghriss is not affiliated with this project and does not endorse this plugin.
