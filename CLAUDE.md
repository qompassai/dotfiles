# CLAUDE.md — Dotfiles

Read `AGENTS.md` first: it is the primary instruction file for this repo.
This file only adds Claude Code notes specific to Dotfiles.

## What this repo is

The Owner's actual dotfiles — "Qompass AI dotfiles (ie xdg .config
files)" (README) — in an XDG Base Directory layout. This is a live
configuration tree, not a mirror: `.config/`, `.bashrc`, `.local/`,
`.envrc`/`.direnv/`, `scripts/`, `docs/`, and `qonfig.yaml` all ship
here, with submodules (`.gitmodules`) and a `.jj` directory alongside
git.

Per `.ai/memory/current.md` (2026-10-04): primo uses this XDG layout,
and `~/.config/nvim` symlinks to the diver repo — edits here can be
live on the machine, so treat config changes as changes to a running
system, not to a sample tree.

## Build / tooling

- `flake.nix` is a flake-parts flake ("Qompass AI Dotfiles Flake")
  using devshell, treefmt-nix and nvfetcher, tracking both
  nixpkgs-unstable and nixos-25.05. Prefer the flake's own devshell /
  formatting route over ad-hoc tool installs.
- `create_zenodo.py` is the Zenodo metadata helper; `CITATION.cff`,
  `citation.bib` and `.zenodo.json` are the citation set (DOI in the
  README).

## Claude Code notes

- XDG discipline is the point of this repo: new files belong in their
  XDG location under `.config/`, `.local/`, etc. — never invent a new
  top-level layout.
- Skills shipped from here, per `.ai/memory/current.md`: nvim-specific
  skills live at `$XDG_DATA_HOME/nvim/skills/` and general skills at
  `$XDG_DATA_HOME/skills/`, byte-identical into Diver's `skills/`;
  the Salesforce skills (salesforce-trailblazer, apex-dev) ship here.
  Keep those copies in sync rather than editing one side only.
- `todo.md` at the root is the repo's own working list — check it
  before starting, and don't treat it as documentation.
- Commit/push only once WIP is resolved, per the Owner's direction
  recorded in `.ai/memory/current.md`.
