# Changelog

## [v0.3.1] — 30 december 2026

### Toegevoegd
- Synchronisatiescript om de Claude-vaardigheid en het uploadpakket automatisch vanuit de kernregels bij te werken en te controleren.

### Gewijzigd
- Kernregels verder ingekort van circa 200 naar circa 145 tokens per beurt.
- Keuzehulp in beide handleidingen verduidelijkt dat de profielinstructie in Claude en Gemini sneller en zuiniger is dan een losse vaardigheid.

### Opgelost
- Opstarthaak voor Claude Code werkt betrouwbaar op Windows met spaties en backslashes in het gebruikerspad en vereist geen Node.js meer.
- Dubbele skill-activatie in Claude Code voorkomen zodat Claude Code de regels maar één keer laadt.

## [v0.3.0] — 30 december 2026

### Toegevoegd
- Losse opstarthaak voor Claude Code zodat **TL;DR** bij elke sessie automatisch actief is zonder extra tool-aanroep.
- Eigen marketplace-bestand voor Claude Code-versies ouder dan `v2.1.337`.
- Kant-en-klaar zipbestand van de Claude Skill (`claude-skill/tldr.zip`) voor directe upload via *Customize → Skills*.
- Eén universele basisinstructie zonder YAML-frontmatter of IDE-verwijzingen voor profielinstellingen in Claude, Gemini en andere AI-apps.

### Gewijzigd
- Kernregels voor Antigravity, Claude en Gemini gestroomlijnd en gelijkgetrokken (circa 200 tokens in Antigravity).
- Antigravity- en Claude Code-manifesten gelijkgetrokken met hetzelfde auteursobject, startpagina en tweetalige omschrijving.
- Installatie-instructies in beide handleidingen verduidelijkt met het verschil tussen terminalcommando's en sessiecommando's, plus de vereisten voor skill-upload in Claude.
- Licentietekst verbreed van alleen Antigravity naar alle plugins, skills en documentatie.

### Opgelost
- Engelse termen voor Nederlandse ontwikkelantwoorden toegevoegd aan de Gemini Skill en dubbele regel onder *Gotchas* verwijderd.
- Gebroken relatieve links voorkomen na script-installatie door volledige GitHub-links te gebruiken voor repo-specifieke mappen en de Engelse handleiding buiten de lokale installatie te laten.
- Bash-installatiescript ruimt bij herinstallatie nu ook verborgen mappen op en toont dezelfde statusmelding met versienummer als op Windows.

## [v0.2.0] — 30 december 2026

### Toegevoegd
- Ondersteuning voor Claude Code toegevoegd via `.claude-plugin/plugin.json` en `claude-skill/tldr/SKILL.md` (zonder extra `skills/`-map in de hoofdmap zodat Antigravity die niet dubbel laadt).
- Kopieerbare Claude-vaardigheid toegevoegd met draagbare YAML-frontmatter voor Claude.ai.
- Klikbare installatiebadges en CLI-installatiecommando's toegevoegd voor Google Antigravity en Claude Code in beide handleidingen.

### Gewijzigd
- `CLAUDE.md` opgenomen naast `AGENTS.md` en `GEMINI.md` in `rules/AGENTS.md`.
- Installatiesecties in `README.md` en `README.en.md` heringedeeld in vier onderdelen: Google Antigravity, Claude Code, Claude (app) en Gemini (app).

## [v0.1.2] — 30 december 2026

### Opgelost
- Opmaak van de Google Gemini-vaardigheid aangepast naar de structuur zonder YAML-frontmatter die de importfunctie van Gemini accepteert.
- Uploadstappen in beide handleidingen verduidelijkt zodat stap 2 (*Aanvullende bestanden*) leeg blijft.

## [v0.1.1] — 30 december 2026

### Toegevoegd
- Importeerbare Google Gemini Skill toegevoegd voor direct gebruik op het tabblad Vaardigheden, zonder verwijzingen naar BetterDutchie of ontwikkelomgevingen.
- Automatische regeleinderegels toegevoegd zodat het installatiescript op macOS en Linux goed blijft werken.

### Gewijzigd
- Kernregels aangescherpt met een duidelijke taakverdeling met BetterDutchie en minder onnodige pauzes bij zelfstandige taken.
- Gemini Skill-instructies met kopieerbaar blok verplaatst naast de Antigravity-installatie in beide handleidingen.

## [v0.1.0] — 30 december 2026

### Toegevoegd
- Eerste versie van de tweetalige Google Antigravity-plugin **TL;DR** (Nederlands en Engels) met altijd-actieve kernregels in `rules/AGENTS.md`.
- Tweetalige documentatie (`README.md` en `README.en.md`) met kopieerbare Gemini Skill-variant, Voor/Na-voorbeeld en installatie-instructies.
- Fluent 2-vectoricoon (`assets/logo.svg`) en installatiescripts voor Windows, macOS en Linux.
- MIT-licentie met bronvermelding naar `ayghri/i-have-adhd`.
