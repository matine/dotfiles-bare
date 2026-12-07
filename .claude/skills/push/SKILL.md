---
name: push
description: Commit any pending changes, push the current branch, and update the open PR's description if it no longer matches the branch. Use when the user types /push.
disable-model-invocation: true
---

# Push

1. **Branch check**: if on the repo's main branch, stop and ask. Don't push to it.
2. **Commit pending changes** (if `git status --porcelain` shows anything):
   - Follow repo rules first (e.g. a changeset if shipped code changed, per AGENTS.md/CLAUDE.md).
   - Stage the relevant files by name, not `git add -A`. Leave out secrets, scratch files and unrelated changes, and mention anything you left out.
   - Message: match recent commits (`git log -5 --oneline`), e.g. ticket prefix from the branch name (`TIME-603 ...`). Keep it short and in the imperative mood.
   - If a pre-commit hook fails, fix the cause and make a new commit. Never use `--no-verify`.
3. **Sync with base**: base is the PR's `baseRefName` (`gh pr view --json baseRefName`), else the repo's default branch. `git fetch origin <base>`; if `origin/<base>` isn't an ancestor of HEAD, `git merge origin/<base>` (merge, not rebase, so no force-push is needed). On conflicts, resolve them if the intent is clear, else stop and ask. If the merge changed dependencies, reinstall before committing.
4. **Push**: `git push`. Use `git push -u origin HEAD` if there's no upstream. If the push is rejected, stop and report it. Never force-push unless asked.
5. **PR description**: `gh pr view --json number,body,url`.
   - No PR: say so. Don't create one.
   - PR exists: compare the body against the full branch diff (`git diff <main>...HEAD --stat`, plus the commits). Edit it only if it's now inaccurate or incomplete. Keep the existing structure and wording, and change only what's needed.
   - Edit using a body file written to the scratchpad: `gh pr edit <n> --body-file <path>`. Never escape backticks.
6. **Report** in one or two lines: commit hash + message (if any), whether base was merged in, branch pushed, and whether the PR description changed (and what).
