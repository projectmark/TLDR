# TL;DR — Maintainer Context (`v0.2.0`)

> Lees eerst dit bestand. De eigenlijke pluginregels staan in `rules/AGENTS.md` en blijven compact (~190 tokens).

## Doel & Structuur
Bronrepo van **TL;DR** (`v0.2.0`) voor korte, directe antwoorden in Nederlands en Engels op Google Antigravity, Claude Code, Claude en Gemini.
- `plugin.json` — Antigravity-manifest en versiebron (`name: tldr`, `version: 0.2.0`, `logo: assets/logo.svg`).
- `.claude-plugin/plugin.json` — Claude Code-manifest met `"skills": "./claude-skill/"` (bewust geen `skills/` in de hoofdmap zodat Antigravity die niet dubbel laadt).
- `rules/AGENTS.md` — Altijd-actieve, token-efficiënte kernregels voor Antigravity (NL/EN, conflictvrij met BetterDutchie).
- `claude-skill/tldr/SKILL.md` — Claude Code-vaardigheid en kopieerbare Claude-vaardigheid met draagbare YAML-frontmatter (`name` en `description`).
- `gemini-skill/tldr/SKILL.md` — Losse, importeerbare Google Gemini Skill (zonder YAML-frontmatter, zonder BetterDutchie- of IDE-verwijzingen).
- `scripts/install-plugin.ps1` en `scripts/install-plugin.sh` — Installatie naar `~/.gemini/config/plugins/tldr` (sluit repo-bestanden zoals `.chassis.json`, `.claude-plugin/`, `AGENTS.md`, `CHANGELOG.md`, `claude-skill/`, `gemini-skill/` en `scripts/` uit via allowlist `INCLUDE_ITEMS`).
- `README.md` en `README.en.md` — Documentatie in Chassis-indeling met klikbare installatiebadges en kopieerbare Claude- en Gemini-vaardigheden.

## Actieve Chassis-regels
- **SemVer & Changelog:** houd `MAJOR.MINOR.PATCH` synchroon in `plugin.json`, `.claude-plugin/plugin.json`, `.chassis.json`, `CHANGELOG.md`, `AGENTS.md` en de `README.md`-badge (`README.en.md` mee bijwerken). Gebruik `/chassis-update-changelog` voor updates en bumps (`patch`/`minor`/`major`).
- **Git-workflow (auto-commit):** commit na elke afgeronde prompt met wijzigingen lokaal met een Conventional Commit (`feat:`, `fix:`, `docs:`, `chore:`, `refactor:`). Commit nooit geheimen (`.env`, keys, certs) of build-mappen. Push **nooit** automatisch naar `origin`.
- **README-structuur:** houd `README.md` en `README.en.md` bij via `/chassis-update-readme` met gecentreerde kop, dynamische badges en verplichte `> [!IMPORTANT]` AI-disclaimer. Gebruik voor NL de BetterDutchie-skill `dutch-style-guide` indien beschikbaar.
