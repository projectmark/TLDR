import { readFileSync } from 'node:fs';

try {
  const skillUrl = new URL('../claude-skill/tldr/SKILL.md', import.meta.url);
  const raw = readFileSync(skillUrl, 'utf8');
  const content = raw.replace(/^---\r?\n[\s\S]*?\r?\n---\r?\n*/, '').trim();

  if (content.length > 0) {
    process.stdout.write(
      JSON.stringify({
        hookSpecificOutput: {
          hookEventName: 'SessionStart',
          additionalContext: content,
        },
      })
    );
  }
} catch {
  // Fail gracefully so the hook never blocks a Claude Code session.
}
