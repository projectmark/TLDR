# Changelog

## [v0.2.0] — 30-12-2026

### Toegevoegd
- Ondersteuning voor Claude Code toegevoegd via `.claude-plugin/plugin.json` en `claude-skill/tldr/SKILL.md` (zonder extra `skills/`-map in de hoofdmap zodat Antigravity die niet dubbel laadt).
- Kopieerbare Claude-vaardigheid toegevoegd met draagbare YAML-frontmatter voor Claude.ai.
- Klikbare installatiebadges en CLI-installatiecommando's toegevoegd voor Google Antigravity en Claude Code in beide handleidingen.

### Gewijzigd
- `CLAUDE.md` opgenomen naast `AGENTS.md` en `GEMINI.md` in `rules/AGENTS.md`.
- Installatiesecties in `README.md` en `README.en.md` heringedeeld in vier onderdelen: Google Antigravity, Claude Code, Claude (app) en Gemini (app).

## [v0.1.2] — 30-12-2026

### Opgelost
- Opmaak van de Google Gemini-vaardigheid aangepast naar de structuur zonder YAML-frontmatter die de importfunctie van Gemini accepteert.
- Uploadstappen in beide handleidingen verduidelijkt zodat stap 2 (*Aanvullende bestanden*) leeg blijft.

## [v0.1.1] — 30-12-2026

### Toegevoegd
- Importeerbare Google Gemini Skill toegevoegd voor direct gebruik op het tabblad Vaardigheden, zonder verwijzingen naar BetterDutchie of ontwikkelomgevingen.
- Automatische regeleinderegels toegevoegd zodat het installatiescript op macOS en Linux goed blijft werken.

### Gewijzigd
- Kernregels aangescherpt met een duidelijke taakverdeling met BetterDutchie en minder onnodige pauzes bij zelfstandige taken.
- Gemini Skill-instructies met kopieerbaar blok verplaatst naast de Antigravity-installatie in beide handleidingen.

## [v0.1.0] — 30-12-2026

### Toegevoegd
- Eerste versie van de tweetalige Google Antigravity-plugin **TL;DR** (Nederlands en Engels) met altijd-actieve kernregels in `rules/AGENTS.md`.
- Tweetalige documentatie (`README.md` en `README.en.md`) met kopieerbare Gemini Skill-variant, Voor/Na-voorbeeld en installatie-instructies.
- Fluent 2 vector-icoon (`assets/logo.svg`) en installatiescripts voor Windows, macOS en Linux.
- MIT-licentie met bronvermelding naar `ayghri/i-have-adhd`.
