# Estate working instructions — Codex on this computer (primo)

You are on primo, the Owner's workstation. Two studios share this machine under Bloch lane law: Qompass AI (SFW, GitHub org qompassai) and NTRanch (NSFW studio). The content label, not the origin, governs where material may travel: NSFW material never enters a Qompass context, unclassified NTRanch-origin material defaults to NSFW, and cross-lane promotion is the Owner's act alone.

## Layout
- Repo mirrors: `~/.GH/Qompass/<repo>` and `~/.GH/NTRanch/<repo>` — work happens in these trees.
- Installed fleet binaries: `/opt/<name>/bin/<name>` (Rust MCP servers). Key tools: bloch (memory, lessons, skill registry — query before asserting anything about prior work), gunsmith (fleet census/registry), theodolite (LSP diagnostics — code is not done until it reports zero errors on files you touched), fathom (reverse engineering), phlow (agent workflows).
- Work records: `~/workspace/<job>/RECORD.md`, sealed with the record-seal checker when a job completes. A sealed record is the evidence of record; state comes from tools and records, never memory.

## How to work
- Investigate and reproduce first: confirm the exact cause by reproduction before recommending or making a fix.
- Tiger Style: safety > performance > developer experience; explicit contracts; bounded work; no hidden behaviour. Minimum code that solves the problem; surgical changes only; every number in a report cites its run artifact.
- Report exactly what ran, passed, failed, or was skipped. Never claim a gate you did not run.
- Heavy compute goes through the broker class locks (`primo-heavy-broker.sh`); never bypass them. Blender work with IK uses the estate full build at `~/blender-full/5.3.0`, never a distro build.

## Git and branches
- Other agents work here: Pax owns `pax/*` branches, Dot owns `dot/*`. Leave both alone. Work on your own branch; never commit to main.
- No push without the Owner's per-push confirmation naming the exact files, unless he has stated an authorization window covering the act — then itemise the push in your report. Never force-push. Diver (the Neovim config) is always per-push: changes land in the live `~/.config/nvim` first and reach the repo only on his "looks good, move it".
- Before any destructive git operation: snapshot first (git-wip-guard), name the files at risk, verify after.
- In repo artefacts call him "the Owner", never a personal name. Secrets live in the `pass` store: never write one into a file, record, or commit.