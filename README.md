<div align="center">

<img src="assets/logo.svg" alt="Logo van TL;DR" width="108" height="108" />

# TL;DR

<p>Nederlands · <a href="README.en.md">English</a></p>

**Korte, directe en overzichtelijke antwoorden — zonder AI-vulwoorden of lappen tekst.**  
Tweetalige plugin voor **Google Antigravity** en **Claude Code**, plus kopieerbare **Skill** voor **Claude** en **Gemini**.

<p>
  <img src="https://img.shields.io/badge/versie-0.2.0-0F6CBD?style=flat-square" alt="Versie 0.2.0" />
  <img src="https://img.shields.io/badge/Plugins-Antigravity_%7C_Claude_Code-0F6CBD?style=flat-square" alt="Plugins voor Antigravity en Claude Code" />
  <img src="https://img.shields.io/badge/Talen-NL_%7C_EN-0078D4?style=flat-square" alt="Talen Nederlands en Engels" />
  <img src="https://img.shields.io/badge/Licentie-MIT-2EA44F?style=flat-square" alt="Licentie MIT" />
</p>

<p>
  <a href="#google-antigravity"><img src="https://img.shields.io/badge/Installeer-Google_Antigravity-0F6CBD?style=for-the-badge" alt="Installeer voor Google Antigravity" /></a>
  <a href="#claude-code"><img src="https://img.shields.io/badge/Installeer-Claude_Code-D97757?style=for-the-badge" alt="Installeer voor Claude Code" /></a>
  <a href="#claude-app"><img src="https://img.shields.io/badge/Kopieer-Claude_Skill-C96442?style=for-the-badge" alt="Kopieer Claude Skill" /></a>
  <a href="#gemini-app"><img src="https://img.shields.io/badge/Kopieer-Gemini_Skill-4285F4?style=for-the-badge" alt="Kopieer Gemini Skill" /></a>
</p>

<p>
  <a href="#-highlights">Highlights</a> ·
  <a href="#-overzicht">Overzicht</a> ·
  <a href="#-gebruik">Gebruik</a> ·
  <a href="#-installatie">Installatie</a> ·
  <a href="#claude-app">Claude Skill</a> ·
  <a href="#gemini-app">Gemini Skill</a> ·
  <a href="#licentie">Licentie</a>
</p>

</div>

---

**TL;DR** zet de conclusie of oplossing altijd in de eerste zin en schrapt inleidingen, herhalingen en beleefdheidsfrasen. De plugin antwoordt automatisch in de taal van jouw laatste bericht.

> [!IMPORTANT]
> **Disclaimer AI-ontwikkeling:** TL;DR komt hoofdzakelijk tot stand met AI (**Antigravity**). Door AI gegenereerde code of tekst kan onvoorziene fouten, logicafouten of beveiligingsrisico's bevatten. Test alle functies eerst in een veilige omgeving voordat je ze in productie gebruikt. De ontwikkelaar aanvaardt geen aansprakelijkheid voor systeeminstabiliteit of gegevensverlies door gebruik van deze software.

## 🌟 Highlights

- **Conclusie eerst:** het antwoord, commando of de oplossing staat altijd op regel één
- **Altijd actief in Antigravity:** werkt via `rules/AGENTS.md` (circa 190 tokens) zonder extra tool-aanroepen of slash commands
- **Klaar voor Claude Code:** native plugin via `.claude-plugin/plugin.json` met losse `claude-skill/tldr/SKILL.md`
- **Antwoordt in jouw taal:** schrijf je Engels of Nederlands, dan antwoordt de AI direct in diezelfde taal
- **Eén stap tegelijk:** houdt bij taken met meerdere stappen focus op de hoofdvraag zonder zijsporen
- **Kopieerbare Skill voor Claude en Gemini:** losse tekstvarianten voor [claude.ai](https://claude.ai) en [gemini.google.com](https://gemini.google.com)

## ℹ️ Overzicht

In Antigravity kost een los slash command bij elk gebruik extra tokens omdat het model eerst de skill moet openen. **TL;DR** staat daar daarom standaard aan via één compact regelbestand (`rules/AGENTS.md`). Voor Claude Code en de apps van Claude en Gemini zijn losse, compacte `SKILL.md`-bestanden meegeleverd.

| Onderdeel | Pad | Omschrijving |
| :--- | :--- | :--- |
| **Kernregels (Antigravity)** | `rules/AGENTS.md` | Altijd-actieve regels voor structuur, lengte, focus en tempo |
| **Antigravity-manifest** | `plugin.json` | Antigravity-metadata en voorbeeldprompts |
| **Claude Code-manifest** | `.claude-plugin/plugin.json` | Pluginmanifest dat verwijst naar `./claude-skill/` |
| **Claude Skill** | `claude-skill/tldr/SKILL.md` | Vaardigheid voor Claude Code en kopieerbare upload voor Claude |
| **Gemini Skill** | `gemini-skill/tldr/SKILL.md` | Importeerbare vaardigheid voor Google Gemini zonder YAML-frontmatter |
| **Installatiescripts** | `scripts/` | Lokale installatie voor Antigravity op Windows, macOS en Linux |
| **Icoon** | `assets/logo.svg` | Fluent 2-icoon voor het pluginoverzicht |
| **Licentie** | `LICENSE` | MIT-licentie met bronvermelding naar `ayghri/i-have-adhd` |

### ✍️ Auteurs

- [Mark Tapking](https://github.com/projectmark) — TL;DR plugin, tweetalige opzet en documentatie
- [Ayoub Ghriss](https://github.com/ayghri) — inspiratie via [`i-have-adhd`](https://github.com/ayghri/i-have-adhd) (MIT)

## 🚀 Gebruik

Zodra **TL;DR** aan staat in Antigravity, gelden de regels voor elk antwoord. Je hebt geen commando's nodig. Vraag je expliciet om diepgang (zoals *'leg uitgebreid uit'*), dan krijg je meer detail — nog steeds zonder opvulling.

### Voor / Na

**Vraag:** *'Hoe hernoem ik mijn laatste Git-commit?'*

- **Voor:** *'Zeker, goede vraag! Hier is hoe je dat aanpakt. Met onderstaand commando wijzig je het laatste bericht. Let op dat je nog niet gepusht hebt. Hopelijk helpt dit!'* (`git commit --amend -m "nieuw bericht"`)
- **Na:** `git commit --amend -m "nieuw bericht"` — nog niet gepusht? Klaar. Al wel gepusht? Voer daarna `git push --force-with-lease` uit.

## ⬇️ Installatie

### Google Antigravity

Installeer de plugin rechtstreeks via de `agy` CLI:

```bash
agy plugin install https://github.com/projectmark/TLDR
```

Binnen een actieve sessie kun je ook `/plugin install https://github.com/projectmark/TLDR` gebruiken.

<details>
<summary>Lokaal installeren met script</summary>

#### Windows (PowerShell)

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\install-plugin.ps1
```

#### macOS en Linux

```bash
chmod +x ./scripts/install-plugin.sh && ./scripts/install-plugin.sh
```

Voer hetzelfde commando opnieuw uit om de plugin bij te werken. Beheer **TL;DR** via **Customizations → Plugins** in Antigravity. Zie je de plugin nog niet staan? Vernieuw het overzicht of herstart de app.

**Vereisten:** Google Antigravity en PowerShell (Windows) of Bash (macOS/Linux).

</details>

#### Aanbevolen voor Nederlands: BetterDutchie

**TL;DR** bepaalt uitsluitend *structuur, lengte en tempo*. Voor natuurlijk Nederlands zonder onnodige anglicismen of passieve zinnen installeer je [BetterDutchie](https://github.com/projectmark/BetterDutchie) ernaast. Beide plugins werken zonder conflicten naast elkaar: `BetterDutchie` regelt de Nederlandse taalstijl, `TL;DR` houdt elk antwoord kort en scherp.

### Claude Code

Installeer de plugin binnen een actieve Claude Code-sessie (v2.1.337 of nieuwer):

```text
/plugin install projectmark/TLDR
```

Wil je eerst lokaal testen vanuit een gekloonde map? Start dan met `claude --plugin-dir ./TLDR`. Claude Code laadt `claude-skill/tldr/SKILL.md` automatisch en maakt haar ook oproepbaar via `/tldr:tldr`.

### Claude (app)

Gebruik de kopieerbare versie [claude-skill/tldr/SKILL.md](claude-skill/tldr/SKILL.md) in Claude op web of desktop:

1. Open [claude.ai](https://claude.ai) en plak onderstaand blok als persoonlijke voorkeur, stijl of projectinstructie.
2. Wil je haar als losse skill uploaden? Zip de map `claude-skill/tldr/` als `tldr.zip` en upload die via **Customize → Skills**.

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

Gebruik de losse, importeerbare versie [gemini-skill/tldr/SKILL.md](gemini-skill/tldr/SKILL.md) rechtstreeks in Google Gemini:

1. Open [gemini.google.com](https://gemini.google.com) en ga naar het tabblad **Vaardigheden**.
2. Klik op **Maken ▾**, upload `gemini-skill/tldr/SKILL.md` in stap 1 en laat stap 2 (*Aanvullende bestanden*) leeg (of plak onderstaand blok in een nieuwe vaardigheid).
3. Sla de vaardigheid op. Gebruik haar automatisch of roep haar op met `/` of `@`.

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

## 💭 Feedback en bijdragen

Vragen, ideeën of een fout gevonden? Deel ze via [Discussions](https://github.com/projectmark/TLDR/discussions) of open een melding in [Issues](https://github.com/projectmark/TLDR/issues). Bijdragen zijn welkom via een wijzigingsverzoek (pull request).

## Licentie

Dit project valt onder de **MIT**-licentie — zie [LICENSE](LICENSE) voor de volledige tekst.

TL;DR is een onafhankelijke bewerking geïnspireerd door [`ayghri/i-have-adhd`](https://github.com/ayghri/i-have-adhd) (Copyright 2026 Ayoub Ghriss, MIT). Ayoub Ghriss is niet betrokken bij dit project en keurt deze plugin niet goed.
