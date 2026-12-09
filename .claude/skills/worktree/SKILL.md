---
name: worktree
description: Create or remove a git worktree in its own Herdr workspace with the herdr-worktree script. Use whenever the user asks to make, set up, start, open, remove or clean up a worktree.
---

# Worktree

`herdr-worktree` (aliased `wt`/`wtr` in the user's shell, but aliases don't exist in Claude's Bash) must run inside Herdr (`HERDR_ENV=1`) from a checkout of the target repo. If not inside Herdr, say so and stop.

## Create

1. Gather, asking in plain chat only for what the request doesn't already give:
   - **Ticket ID** (required by the script) — uppercase, e.g. `TIME-123`. Valid prefixes per repo are in the table in `~/.claude/skills/new-branch/SKILL.md`.
   - **Type** — `feature` (default), `fix` or `chore`. Infer from wording ("fix the FAQ spacing" → `fix`).
   - **Title** — shorten to ~5 key words, dropping filler (`should`, `use`, `new`, `the`).
2. Run from the repo root:

   ```sh
   herdr-worktree TIME-123 short title words -t fix
   ```

   It fetches, branches from `origin/develop` (else main/master) into `~/Sites/.worktrees/<repo>/<TICKET>`, opens a background workspace with the usual Work and Lazygit tabs, copies `.env*`/`.vercel`, and runs the install. Don't repeat any of that by hand.
3. Reply with the branch name and the new workspace's label and number (`herdr workspace list`).

## Remove

```sh
herdr-worktree rm TIME-123
```

Run from any checkout of that repo. It refuses if the worktree has uncommitted changes — report that and ask before retrying with `--force`. The branch is kept; only delete it if the user asks.
