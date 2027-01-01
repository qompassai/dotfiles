# Roadmap — dotfiles

The repo's forward plan, kept beside its memory
(`.agents/memory/`). Live state is in
`.agents/memory/current.md`; this file is the plan, not the
status.

## Done

- 2027-01-01 — Credential-shaped material scrubbed; history
  rewritten (see CHANGELOG.md).
- 2027-01-01 — MCP Repo Checklist adopted as the repo standard
  (docs/REPO-STANDARD.md); memory converted from `.ai/memory/`
  to `.agents/memory/` under the §9 conversion rule.

## Forward

- Finish the migration of local credential files to the
  password store (the `.gitignore` entries name the files as
  "migrating to pass"); a config that needs a secret reads it
  from the store, never from a committed file.
- Author this repo's own skills into `.agents/skills/` as they
  are written; `.claude/skills/` follows by `slotsync sync`.
- Renormalize the two CRLF config files
  (`.config/audiovitamins/stochas.cfg`, `.config/cava/config`)
  to LF when they are next edited, completing the line-ending
  discipline `.gitattributes` now declares.
