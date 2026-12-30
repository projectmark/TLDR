<div align="center">

<img src="assets/logo.svg" alt="Logo van TL;DR" width="108" height="108" />

# TL;DR

<p>Nederlands · <a href="https://github.com/projectmark/TLDR/blob/main/README.en.md">English</a></p>

**Korte, directe en overzichtelijke antwoorden — zonder AI-vulwoorden of lappen tekst.**  
Losse plugins voor **Google Antigravity** en **Claude Code**, plus één universele instructie en kant-en-klare **Skills** voor **Claude** en **Gemini**.

<p>
  <img src="https://img.shields.io/badge/versie-0.3.1-0F6CBD?style=flat-square" alt="Versie 0.3.1" />
  <img src="https://img.shields.io/badge/Plugins-Antigravity_%7C_Claude_Code-0F6CBD?style=flat-square" alt="Plugins voor Antigravity en Claude Code" />
  <img src="https://img.shields.io/badge/Talen-NL_%7C_EN-0078D4?style=flat-square" alt="Talen Nederlands en Engels" />
  <img src="https://img.shields.io/badge/Licentie-MIT-2EA44F?style=flat-square" alt="Licentie MIT" />
</p>

<p>
  <a href="#google-antigravity"><img src="https://img.shields.io/badge/Installeer-Google_Antigravity-0F6CBD?style=for-the-badge" alt="Installeer voor Google Antigravity" /></a>
  <a href="#claude-code"><img src="https://img.shields.io/badge/Installeer-Claude_Code-D97757?style=for-the-badge" alt="Installeer voor Claude Code" /></a>
  <a href="#universele-basisinstructie-alle-ai-apps"><img src="https://img.shields.io/badge/Kopieer-Basisinstructie-5C2D91?style=for-the-badge" alt="Kopieer universele basisinstructie" /></a>
  <a href="#claude-app"><img src="https://img.shields.io/badge/Download-Claude_Skill-C96442?style=for-the-badge" alt="Download Claude Skill" /></a>
  <a href="#gemini-app"><img src="https://img.shields.io/badge/Download-Gemini_Skill-4285F4?style=for-the-badge" alt="Download Gemini Skill" /></a>
</p>

<p>
  <a href="#-kenmerken">Kenmerken</a> ·
  <a href="#-overzicht">Overzicht</a> ·
  <a href="#-gebruik">Gebruik</a> ·
  <a href="#-installatie">Installatie</a> ·
  <a href="#universele-basisinstructie-alle-ai-apps">Basisinstructie</a> ·
  <a href="#claude-app">Claude Skill</a> ·
  <a href="#gemini-app">Gemini Skill</a> ·
  <a href="#licentie">Licentie</a>
</p>

</div>

---

**TL;DR** zet de conclusie of oplossing altijd in de eerste zin en schrapt inleidingen, herhalingen en beleefdheidsfrasen. De plugin antwoordt automatisch in de taal van jouw laatste bericht.

> [!IMPORTANT]
> **Disclaimer AI-ontwikkeling:** TL;DR komt hoofdzakelijk tot stand met AI (**Antigravity**). Door AI gegenereerde code of tekst kan onvoorziene fouten, logicafouten of beveiligingsrisico's bevatten. Test alle functies eerst in een veilige omgeving voordat je ze in productie gebruikt. De ontwikkelaar aanvaardt geen aansprakelijkheid voor systeeminstabiliteit of gegevensverlies door gebruik van deze software.

## 🌟 Kenmerken

- **Conclusie eerst:** het antwoord, commando of de oplossing staat altijd op regel één
- **Altijd actief zonder extra beurten:** `rules/AGENTS.md` in Antigravity (~145 tokens) en een Windows-veilige `SessionStart`-hook in Claude Code
- **Twee gescheiden plugins:** Antigravity en Claude Code laden elk uitsluitend hun eigen bestanden zonder dubbele regels
- **Eén universele basisinstructie:** kopieer één kort tekstblok voor profielinstellingen in Claude, Gemini en andere AI-apps
- **Kant-en-klare Skills:** directe download van [`tldr.zip`](https://github.com/projectmark/TLDR/raw/main/claude-skill/tldr.zip) voor Claude en [`SKILL.md`](https://github.com/projectmark/TLDR/blob/main/gemini-skill/tldr/SKILL.md) voor Gemini
- **Antwoordt in jouw taal:** schrijf je Engels of Nederlands, dan volgt het antwoord direct in diezelfde taal

## ℹ️ Overzicht

In Antigravity en Claude Code kost een losse skill op aanvraag een extra tool-aanroep per gesprek. **TL;DR** is daar daarom altijd actief met nul extra beurten. Voor Claude (app) en Gemini (app) is de **universele basisinstructie** in je profiel of Custom Style het snelst en zuinigst (nul extra beurten). Gebruik de losse skill alleen als je **TL;DR** liever op aanvraag inzet.

| Onderdeel | Pad | Omschrijving |
| :--- | :--- | :--- |
| **Kernregels (gedeelde bron)** | `rules/AGENTS.md` | Compacte regels voor structuur, lengte en tempo (~145 tokens), gebruikt door Antigravity en Claude Code |
| **Antigravity-manifest** | `plugin.json` | Antigravity-metadata en voorbeeldprompts |
| **Claude Code-manifest** | [`.claude-plugin/plugin.json`](https://github.com/projectmark/TLDR/blob/main/.claude-plugin/plugin.json) | Los pluginmanifest dat verwijst naar `claude-skill/` en `claude-hooks/` |
| **Claude Code-marketplace** | [`.claude-plugin/marketplace.json`](https://github.com/projectmark/TLDR/blob/main/.claude-plugin/marketplace.json) | Enkele-plugin marketplace voor Claude Code ouder dan `v2.1.337` |
| **Claude Code-hook** | [`claude-hooks/`](https://github.com/projectmark/TLDR/tree/main/claude-hooks) | Windows-veilige `SessionStart`-hook die `rules/AGENTS.md` direct bij sessiestart injecteert |
| **Claude Skill + zip** | [`claude-skill/tldr.zip`](https://github.com/projectmark/TLDR/raw/main/claude-skill/tldr.zip) | Handmatig oproepbare Claude Code-skill en kant-en-klaar uploadpakket voor Claude.ai (`tldr/SKILL.md` in de ziproot) |
| **Gemini Skill** | [`gemini-skill/tldr/SKILL.md`](https://github.com/projectmark/TLDR/blob/main/gemini-skill/tldr/SKILL.md) | Importeerbare vaardigheid voor Google Gemini zonder YAML-frontmatter |
| **Sync- en installatiescripts** | [`scripts/`](https://github.com/projectmark/TLDR/tree/main/scripts) | Synchronisatie van Claude-pakketten (`sync-skills.ps1`) en lokale Antigravity-installatie |
| **Icoon** | `assets/logo.svg` | Fluent 2-icoon voor het pluginoverzicht |
| **Licentie** | `LICENSE` | MIT-licentie met bronvermelding naar `ayghri/i-have-adhd` |

### ✍️ Auteurs

- [Mark Tapking](https://github.com/projectmark) — TL;DR plugins, skills, tweetalige opzet en documentatie
- [Ayoub Ghriss](https://github.com/ayghri) — inspiratie via [`i-have-adhd`](https://github.com/ayghri/i-have-adhd) (MIT)

## 🚀 Gebruik

Zodra **TL;DR** aanstaat in Antigravity of Claude Code, gelden de regels voor elk antwoord. Vraag je expliciet om diepgang (zoals *'leg kort uit waarom'*), dan krijg je meer detail — nog steeds zonder opvulling.

### Voor / Na

**Vraag:** *'Hoe hernoem ik mijn laatste Git-commit?'*

- **Voor:** *'Zeker, goede vraag! Hier is hoe je dat aanpakt. Met onderstaand commando wijzig je het laatste bericht. Let op dat je nog niet gepusht hebt. Hopelijk helpt dit!'* (`git commit --amend -m "nieuw bericht"`)
- **Na:** `git commit --amend -m "nieuw bericht"` — nog niet gepusht? Klaar. Al wel gepusht? Voer daarna `git push --force-with-lease` uit.

## ⬇️ Installatie

### Google Antigravity

Installeer de plugin rechtstreeks vanuit je terminal via de `agy` CLI:

```bash
agy plugin install https://github.com/projectmark/TLDR
```

Lokaal vanuit een gekloonde map gebruik je:

```bash
agy plugin install .
```

> **Let op:** `/plugin install https://github.com/projectmark/TLDR` werkt alleen binnen een interactieve `agy` CLI-sessie en niet in de Desktop App-chat.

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

**TL;DR** bepaalt uitsluitend *structuur, lengte en tempo*. Voor natuurlijk Nederlands zonder onnodige anglicismen of passieve zinnen installeer je [BetterDutchie](https://github.com/projectmark/BetterDutchie) ernaast. Beide plugins werken zonder conflicten naast elkaar: `BetterDutchie` regelt de Nederlandse taalstijl en `TL;DR` houdt elk antwoord kort.

### Claude Code

**TL;DR** is voor Claude Code opgezet als een volledig losse plugin (met eigen manifest, `claude-skill/` en `claude-hooks/`). De `SessionStart`-hook leest `rules/AGENTS.md` direct in bij het starten, hervatten, wissen of comprimeren van een sessie. De hook werkt zonder Node.js, extra afhankelijkheden of extra tool-aanroep op Windows, macOS en Linux. `claude-skill/tldr/SKILL.md` zet `disable-model-invocation: true`, zodat Claude Code de regels niet dubbel laadt terwijl `/tldr:tldr` handmatig oproepbaar blijft.

#### Direct installeren (Claude Code `v2.1.337` of nieuwer)

Binnen een actieve Claude Code-sessie:

```text
/plugin install projectmark/TLDR
```

Of rechtstreeks vanuit je terminal:

```bash
claude plugin install projectmark/TLDR
```

#### Oudere versies (via marketplace)

```text
/plugin marketplace add projectmark/TLDR
/plugin install tldr@projectmark-tldr
```

#### Lokaal testen

```bash
claude --plugin-dir ./TLDR
```

### Universele basisinstructie (alle AI-apps)

Wil je de snelste en zuinigste altijd-actieve variant (nul extra beurten en het laagste tokenverbruik)? Plak onderstaand blok één keer in je profielinstellingen:

- **Claude (app):** *Settings → Profile → Personal preferences*, *Custom Styles* of *Project instructions*
- **Gemini (app):** *Instellingen → Instructies voor Gemini* (*Saved info*)
- **Overige AI-apps (zoals ChatGPT):** *Custom Instructions* of systeemprompt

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

Gebruik de losse Claude Skill alleen als je **TL;DR** op aanvraag of via het skills-menu wilt inzetten. Voor standaardgebruik is de universele basisinstructie hierboven sneller en zuiniger.

1. Download het kant-en-klare pakket [`claude-skill/tldr.zip`](https://github.com/projectmark/TLDR/raw/main/claude-skill/tldr.zip) (bevat de verplichte mapstructuur `tldr/SKILL.md` in de root, zonder `disable-model-invocation`).
2. Zet in [claude.ai](https://claude.ai) via **Settings → Capabilities** de optie **Code execution and file creation** aan.
3. Ga naar **Customize → Skills**, upload `tldr.zip` en schakel de skill in.

<details>
<summary>Inhoud van tldr/SKILL.md uit tldr.zip bekijken</summary>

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

Gebruik de losse, importeerbare versie [`gemini-skill/tldr/SKILL.md`](https://github.com/projectmark/TLDR/blob/main/gemini-skill/tldr/SKILL.md) als je **TL;DR** op aanvraag wilt activeren. Voor altijd-actief gebruik met het laagste tokenverbruik kies je de universele basisinstructie hierboven.

1. Open [gemini.google.com](https://gemini.google.com) en ga naar het tabblad **Vaardigheden**.
2. Klik op **Maken ▾**, upload `gemini-skill/tldr/SKILL.md` in stap 1 en laat stap 2 (*Aanvullende bestanden*) leeg.
3. Sla de vaardigheid op. Laat Gemini die automatisch gebruiken of roep die op met `/` of `@`.

<details>
<summary>Inhoud van gemini-skill/tldr/SKILL.md kopiëren</summary>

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

## 💭 Feedback en bijdragen

Vragen, ideeën of een fout gevonden? Deel ze via [Discussions](https://github.com/projectmark/TLDR/discussions) of open een melding in [Issues](https://github.com/projectmark/TLDR/issues). Bijdragen zijn welkom via een wijzigingsverzoek (pull request).

## Licentie

Dit project valt onder de **MIT**-licentie — zie [LICENSE](LICENSE) voor de volledige tekst.

TL;DR is een onafhankelijke bewerking geïnspireerd door [`ayghri/i-have-adhd`](https://github.com/ayghri/i-have-adhd) (Copyright 2026 Ayoub Ghriss, MIT). Ayoub Ghriss is niet betrokken bij dit project en keurt deze plugin niet goed.
