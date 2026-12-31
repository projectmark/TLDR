# TL;DR — Maintainer Context (`v0.3.1`)

> Lees eerst dit bestand. De eigenlijke pluginregels staan in `rules/AGENTS.md` en blijven compact (~145 tokens).

## Doel & Structuur
Bronrepo van **TL;DR** (`v0.3.1`) voor korte, directe antwoorden in Nederlands en Engels op Google Antigravity, Claude Code, Claude, Gemini en andere AI-apps.
- `plugin.json` — Antigravity-manifest en versiebron (`name: tldr`, `version: 0.3.1`, `logo: assets/logo.svg`).
- `.claude-plugin/plugin.json` — Los Claude Code-manifest met `"skills": "./claude-skill/"` en `"hooks": "./claude-hooks/hooks.json"` (bewust geen `skills/` of `hooks.json` in de hoofdmap zodat Antigravity die niet laadt).
- `.claude-plugin/marketplace.json` — Enkele-plugin marketplace voor Claude Code ouder dan `v2.1.337`.
- `rules/AGENTS.md` — Eén gedeelde bron met compacte kernregels voor Antigravity en Claude Code (~145 tokens, conflictvrij met BetterDutchie).
- `claude-hooks/hooks.json` — Windows-veilige `SessionStart`-hook die `rules/AGENTS.md` zonder Node.js-afhankelijkheid via `cat "$CLAUDE_PLUGIN_ROOT/rules/AGENTS.md"` rechtstreeks bij elke Claude Code-sessie injecteert (nul extra tool-aanroepen).
- `claude-skill/tldr/SKILL.md` en `claude-skill/tldr.zip` — Handmatig oproepbare Claude Code-skill (`disable-model-invocation: true`) en kant-en-klaar uploadpakket voor Claude.ai (zonder `disable-model-invocation`, POSIX-pad `tldr/SKILL.md` in de ziproot).
- `gemini-skill/tldr/SKILL.md` — Gedeelde instructiebron (zonder YAML-frontmatter) voor de Google Gemini Skill, de universele basisinstructie in beide README's en de inhoud van `claude-skill/tldr.zip`.
- `scripts/sync-skills.ps1` — Genereert en controleert (`-Check`) `claude-skill/tldr/SKILL.md` vanuit `rules/AGENTS.md`, en `claude-skill/tldr.zip` plus de kopieerblokken in `README.md` en `README.en.md` vanuit `gemini-skill/tldr/SKILL.md`.
- `scripts/install-plugin.ps1` en `scripts/install-plugin.sh` — Lokale installatie voor Antigravity naar `~/.gemini/config/plugins/tldr` via allowlist `INCLUDE_ITEMS` (inclusief opruimen van verborgen mappen in Bash).
- `README.md` en `README.en.md` — Documentatie in Chassis-indeling met klikbare installatiebadges, één universeel kopieerblok en losse skill-instructies.

## Actieve Chassis-regels
- **SemVer & Changelog:** houd `MAJOR.MINOR.PATCH` synchroon in `plugin.json`, `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`, `.chassis.json`, `CHANGELOG.md`, `AGENTS.md` en de `README.md`-badge (`README.en.md` mee bijwerken). Gebruik `/chassis-update-changelog` voor updates en bumps (`patch`/`minor`/`major`).
- **Git-workflow (auto-commit):** commit na elke afgeronde prompt met wijzigingen lokaal met een Conventional Commit (`feat:`, `fix:`, `docs:`, `chore:`, `refactor:`). Commit nooit geheimen (`.env`, keys, certs) of build-mappen. Push **nooit** automatisch naar `origin`.
- **README-structuur:** houd `README.md` en `README.en.md` bij via `/chassis-update-readme` met gecentreerde kop, dynamische badges en verplichte `> [!IMPORTANT]` AI-disclaimer. Gebruik voor NL de BetterDutchie-skill `dutch-style-guide` indien beschikbaar.
