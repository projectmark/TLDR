<div align="center">

<img src="assets/logo.svg" alt="TL;DR logo" width="108" height="108" />

# TL;DR

<p><a href="README.md">Nederlands</a> · English</p>

**Short, direct, scannable answers in Google Antigravity — zero AI filler or walls of text.**  
Bilingual **Antigravity plugin** and copyable **Gemini Skill** for English and Dutch.

<p>
  <img src="https://img.shields.io/badge/version-0.1.2-0F6CBD?style=flat-square" alt="Version 0.1.2" />
  <img src="https://img.shields.io/badge/Antigravity-plugin-0F6CBD?style=flat-square" alt="Antigravity plugin" />
  <img src="https://img.shields.io/badge/Languages-EN_%7C_NL-0078D4?style=flat-square" alt="Languages English and Dutch" />
  <img src="https://img.shields.io/badge/License-MIT-2EA44F?style=flat-square" alt="License MIT" />
</p>

<p>
  <a href="#-highlights">Highlights</a> ·
  <a href="#-overview">Overview</a> ·
  <a href="#-usage">Usage</a> ·
  <a href="#-installation">Installation</a> ·
  <a href="#google-gemini-skills">Gemini Skill</a> ·
  <a href="#license">License</a>
</p>

</div>

---

**TL;DR** puts the answer or fix in the first sentence and strips greetings, preambles, recaps, and polite closers. It always matches the language of your latest message.

> [!IMPORTANT]
> **AI Development Disclaimer:** TL;DR is primarily developed with AI assistance (**Antigravity**). AI-generated code may contain unexpected errors, logic bugs, or security risks. Always test all features in a safe environment before using them in production. The developer accepts no liability for system instability or data loss resulting from using this software.

## 🌟 Highlights

- **Answer first:** the conclusion, command, or fix goes on line one
- **Always on, low token cost:** runs via `rules/AGENTS.md` (~190 tokens) with no extra tool calls or slash commands
- **Automatic language match:** English works standalone, Dutch pairs cleanly with BetterDutchie
- **One step at a time:** keeps multi-step work focused without unprompted tangents
- **Standalone Gemini Skill:** includes a copy-paste prompt with zero IDE or code references

## ℹ️ Overview

An on-demand slash command wastes an extra turn and tokens just to read its own skill file. **TL;DR** stays always on inside a single compact rule file (`rules/AGENTS.md`). The output tokens saved per reply quickly outweigh the rule itself.

| Component | Path | Purpose |
| :--- | :--- | :--- |
| **Core rules** | `rules/AGENTS.md` | Always-on rules for structure, length, focus, and pace |
| **Gemini Skill** | `gemini-skill/tldr/SKILL.md` | Importable Google Gemini skill with zero IDE references |
| **Manifest** | `plugin.json` | Antigravity metadata and starter prompts |
| **Install scripts** | `scripts/` | Install and sync helpers for Windows, macOS, and Linux |
| **Icon** | `assets/logo.svg` | Fluent 2 icon for the plugin list |
| **License** | `LICENSE` | MIT license with attribution to `ayghri/i-have-adhd` |

### ✍️ Authors

- [Mark Tapking](https://github.com/projectmark) — TL;DR Antigravity plugin, bilingual design, and docs
- [Ayoub Ghriss](https://github.com/ayghri) — inspiration via [`i-have-adhd`](https://github.com/ayghri/i-have-adhd) (MIT)

## 🚀 Usage

Once **TL;DR** is enabled in Antigravity, every reply follows these rules with no commands needed. Ask explicitly for depth (for example, *"explain in detail"*) whenever you want more context — still without filler.

### Before / After

**Prompt:** *"How do I rename my last Git commit?"*

- **Before:** *"Great question! Here is an overview of how you can update your last commit message. Simply run the command below, and make sure you haven't pushed yet. Hope this helps!"* (`git commit --amend -m "new message"`)
- **After:** `git commit --amend -m "new message"` — if already pushed, follow with `git push --force-with-lease`.

## ⬇️ Installation

### Google Antigravity

Run the install script for your OS from the TL;DR directory.

#### Windows (PowerShell)

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\install-plugin.ps1
```

#### macOS and Linux

```bash
chmod +x ./scripts/install-plugin.sh && ./scripts/install-plugin.sh
```

Run the same command again to update. Toggle **TL;DR** live under **Customizations → Plugins** in Antigravity. If a fresh install is not visible yet, refresh the view or restart the app.

#### Recommended for Dutch: BetterDutchie

**TL;DR** controls *structure, length, and pace* only. For natural Dutch prose without unnecessary anglicisms or passive voice, install [BetterDutchie](https://github.com/projectmark/BetterDutchie) alongside it. Both plugins run together with zero conflicts: `BetterDutchie` handles Dutch style while `TL;DR` keeps every reply brief and direct.

**Requirements:** Google Antigravity and PowerShell (Windows) or Bash (macOS/Linux).

### Google Gemini (Skills)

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
