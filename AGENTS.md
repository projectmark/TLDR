# TL;DR — Maintainer Context (`v0.1.2`)

> Lees eerst dit bestand. De eigenlijke pluginregels staan in `rules/AGENTS.md` en blijven compact (~190 tokens).

## Doel & Structuur
Bronrepo van de tweetalige Google Antigravity-plugin **TL;DR** (`v0.1.2`) voor korte, directe antwoorden in Nederlands en Engels.
- `plugin.json` — Manifest en versiebron (`name: tldr`, `version: 0.1.2`, `logo: assets/logo.svg`).
- `rules/AGENTS.md` — Altijd-actieve, token-efficiënte kernregels (NL/EN, conflictvrij met BetterDutchie).
- `gemini-skill/tldr/SKILL.md` — Losse, importeerbare Google Gemini Skill (buiten Antigravity-plugin, zonder BetterDutchie- of IDE-verwijzingen).
- `scripts/install-plugin.ps1` en `scripts/install-plugin.sh` — Installatie naar `~/.gemini/config/plugins/tldr` (sluit repo-bestanden zoals `.chassis.json`, `AGENTS.md`, `CHANGELOG.md`, `gemini-skill/` en `scripts/` uit).
- `README.md` en `README.en.md` — Documentatie in Chassis-indeling met kopieerbare Gemini Skill.

## Actieve Chassis-regels
- **SemVer & Changelog:** houd `MAJOR.MINOR.PATCH` synchroon in `plugin.json`, `.chassis.json`, `CHANGELOG.md`, `AGENTS.md` en de `README.md`-badge (`README.en.md` mee bijwerken). Gebruik `/chassis-update-changelog` voor updates en bumps (`patch`/`minor`/`major`).
- **Git-workflow (auto-commit):** commit na elke afgeronde prompt met wijzigingen lokaal met een Conventional Commit (`feat:`, `fix:`, `docs:`, `chore:`, `refactor:`). Commit nooit geheimen (`.env`, keys, certs) of build-mappen. Push **nooit** automatisch naar `origin`.
- **README-structuur:** houd `README.md` en `README.en.md` bij via `/chassis-update-readme` met gecentreerde kop, dynamische badges en verplichte `> [!IMPORTANT]` AI-disclaimer. Gebruik voor NL de BetterDutchie-skill `dutch-style-guide` indien beschikbaar.
