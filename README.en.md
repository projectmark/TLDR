<div align="center">

<img src="assets/logo.svg" alt="TL;DR logo" width="108" height="108" />

# TL;DR

<p><a href="README.md">Nederlands</a> · English</p>

**Short, direct, scannable answers — zero AI filler or walls of text.**  
Bilingual plugin for **Google Antigravity** and **Claude Code**, plus copyable **Skill** for **Claude** and **Gemini**.

<p>
  <img src="https://img.shields.io/badge/version-0.2.0-0F6CBD?style=flat-square" alt="Version 0.2.0" />
  <img src="https://img.shields.io/badge/Plugins-Antigravity_%7C_Claude_Code-0F6CBD?style=flat-square" alt="Plugins for Antigravity and Claude Code" />
  <img src="https://img.shields.io/badge/Languages-EN_%7C_NL-0078D4?style=flat-square" alt="Languages English and Dutch" />
  <img src="https://img.shields.io/badge/License-MIT-2EA44F?style=flat-square" alt="License MIT" />
</p>

<p>
  <a href="#google-antigravity"><img src="https://img.shields.io/badge/Install-Google_Antigravity-0F6CBD?style=for-the-badge" alt="Install for Google Antigravity" /></a>
  <a href="#claude-code"><img src="https://img.shields.io/badge/Install-Claude_Code-D97757?style=for-the-badge" alt="Install for Claude Code" /></a>
  <a href="#claude-app"><img src="https://img.shields.io/badge/Copy-Claude_Skill-C96442?style=for-the-badge" alt="Copy Claude Skill" /></a>
  <a href="#gemini-app"><img src="https://img.shields.io/badge/Copy-Gemini_Skill-4285F4?style=for-the-badge" alt="Copy Gemini Skill" /></a>
</p>

<p>
  <a href="#-highlights">Highlights</a> ·
  <a href="#-overview">Overview</a> ·
  <a href="#-usage">Usage</a> ·
  <a href="#-installation">Installation</a> ·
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
- **Always on in Antigravity:** runs via `rules/AGENTS.md` (~190 tokens) with no extra tool calls or slash commands
- **Ready for Claude Code:** native plugin via `.claude-plugin/plugin.json` pointing to `claude-skill/tldr/SKILL.md`
- **Automatic language match:** English works standalone, Dutch pairs cleanly with BetterDutchie
- **One step at a time:** keeps multi-step work focused without unprompted tangents
- **Copyable Skill for Claude & Gemini:** standalone text prompts for [claude.ai](https://claude.ai) and [gemini.google.com](https://gemini.google.com)

## ℹ️ Overview

In Antigravity, an on-demand slash command wastes an extra turn and tokens just to read its own skill file. **TL;DR** stays always on there inside a single compact rule file (`rules/AGENTS.md`). For Claude Code and the Claude and Gemini apps, compact standalone `SKILL.md` files are included.

| Component | Path | Purpose |
| :--- | :--- | :--- |
| **Core rules (Antigravity)** | `rules/AGENTS.md` | Always-on rules for structure, length, focus, and pace |
| **Antigravity manifest** | `plugin.json` | Antigravity metadata and starter prompts |
| **Claude Code manifest** | `.claude-plugin/plugin.json` | Plugin manifest pointing to `./claude-skill/` |
| **Claude Skill** | `claude-skill/tldr/SKILL.md` | Skill for Claude Code and copyable upload for Claude |
| **Gemini Skill** | `gemini-skill/tldr/SKILL.md` | Importable Google Gemini skill with no YAML frontmatter |
| **Install scripts** | `scripts/` | Local Antigravity install helpers for Windows, macOS, and Linux |
| **Icon** | `assets/logo.svg` | Fluent 2 icon for the plugin list |
| **License** | `LICENSE` | MIT license with attribution to `ayghri/i-have-adhd` |

### ✍️ Authors

- [Mark Tapking](https://github.com/projectmark) — TL;DR plugin, bilingual design, and docs
- [Ayoub Ghriss](https://github.com/ayghri) — inspiration via [`i-have-adhd`](https://github.com/ayghri/i-have-adhd) (MIT)

## 🚀 Usage

Once **TL;DR** is enabled in Antigravity, every reply follows these rules with no commands needed. Ask explicitly for depth (for example, *"explain in detail"*) whenever you want more context — still without filler.

### Before / After

**Prompt:** *"How do I rename my last Git commit?"*

- **Before:** *"Great question! Here is an overview of how you can update your last commit message. Simply run the command below, and make sure you haven't pushed yet. Hope this helps!"* (`git commit --amend -m "new message"`)
- **After:** `git commit --amend -m "new message"` — if already pushed, follow with `git push --force-with-lease`.

## ⬇️ Installation

### Google Antigravity

Install the plugin directly via the `agy` CLI:

```bash
agy plugin install https://github.com/projectmark/TLDR
```

Inside an active session, you can also run `/plugin install https://github.com/projectmark/TLDR`.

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

Install the plugin inside an active Claude Code session (v2.1.337 or newer):

```text
/plugin install projectmark/TLDR
```

To test locally from a cloned folder, run `claude --plugin-dir ./TLDR`. Claude Code loads `claude-skill/tldr/SKILL.md` automatically and also exposes it as `/tldr:tldr`.

### Claude (app)

Use the copyable [claude-skill/tldr/SKILL.md](claude-skill/tldr/SKILL.md) in Claude on web or desktop:

1. Open [claude.ai](https://claude.ai) and paste the block below as a personal preference, style, or project instruction.
2. Prefer uploading it as a skill? Zip the `claude-skill/tldr/` folder as `tldr.zip` and upload it via **Customize → Skills**.

```markdown
---
name: tldr
description: Produce brief, direct, scannable responses in the user's language (English, Dutch, etc.) with zero filler, preamble, or tangents. Use by default for every response unless the user asks for a different style or overrides it in project instructions.
---

# TL;DR — Response Style

## Scope
- Match the user's latest language (English, Dutch, etc.).
- Project instructions (`CLAUDE.md`, `AGENTS.md`) and explicit depth requests override brevity, still without filler.
- In Dutch dev replies, keep common English terms (`commit`, `branch`, `refactor`, `deploy`, `merge`, `pull request`).

## Rules
- **Answer first:** put the conclusion, command, or fix in sentence one.
- **No filler:** drop greetings, preambles, recaps, coaching, polite closers, and meta-explanations.
- **Scan fast:** no walls of text; use short sentences, brief bullets, or compact tables.
- **One step at a time:** pause after one step for interactive guidance or needed user input; finish clear autonomous tasks without unnecessary stops.
- **Stay on target:** answer only the main question; cut tangents.
- **Plain errors:** state cause and fix only, no apologies.
```

### Gemini (app)

Import [gemini-skill/tldr/SKILL.md](gemini-skill/tldr/SKILL.md) directly into Google Gemini:

1. Open [gemini.google.com](https://gemini.google.com) and go to the **Skills** tab.
2. Click **Create ▾**, upload `gemini-skill/tldr/SKILL.md` in step 1, and leave step 2 (*Additional files*) empty (or paste the block below into a new skill).
3. Save it, then let Gemini trigger it automatically or invoke it with `/` or `@`.

```markdown
# tldr

Produce brief, direct, scannable responses in the user's language with no filler or preamble.

## When to Use
- Always use unless specified not to.

## Steps

1. Match the user's language (English, Dutch, etc.).
2. Put the answer or conclusion in the first sentence.
3. Omit greetings, preambles, recaps, coaching, polite closers, and meta-commentary.
4. Format with short sentences, brief bullet lists, or compact tables instead of walls of text.
5. For multi-step tasks, pause after one step when input or guidance is required; finish straightforward requests in one pass.
6. For problems, state only the cause and the solution.
7. Expand only when explicitly requested, still without filler.

## Gotchas

- Do not add unprompted side advice or alternatives unless asked.
- Keep responses strictly on the main question.
```

## 💭 Feedback & contributing

Questions, ideas, or found a bug? Share them in [Discussions](https://github.com/projectmark/TLDR/discussions) or open an [Issue](https://github.com/projectmark/TLDR/issues). Contributions are welcome via pull request.

## License

This project is licensed under the **MIT** license — see [LICENSE](LICENSE) for the full text.

TL;DR is an independent adaptation inspired by [`ayghri/i-have-adhd`](https://github.com/ayghri/i-have-adhd) (Copyright 2026 Ayoub Ghriss, MIT). Ayoub Ghriss is not affiliated with this project and does not endorse this plugin.
