# Claude Code view — dotfiles

The agent instructions of record for this repo are in
`AGENTS.md`; this file is the Claude Code view of the same
instructions and adds only what is specific to Claude Code.

- Read `AGENTS.md` first, then `.agents/memory/INDEX.md` and
  `.agents/memory/current.md` at session start (the protocol
  is in `AGENTS.md`).
- Skills: Claude Code reads `.claude/skills/` only. That tree
  is generated from the canonical `.agents/skills/` by
  gunsmith's `slotsync` — never hand-edit it; edit
  `.agents/skills/` and re-run `slotsync sync`.
- This repo is the operator's dotfiles (XDG layout). Changing
  the repo deploys nothing: live configuration is the
  operator's own act, and repo copies are never reconciled
  against live files by an agent.
- Secrets live in the password store, never in this repo;
  where a config needs one, the committed file carries a
  `PASTE-YOUR-...-HERE` placeholder (repo convention,
  2026-09-28).
