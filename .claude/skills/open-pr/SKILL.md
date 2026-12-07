---
name: open-pr
description: Open a GitHub pull request for the current branch. Use whenever the user asks to open, create, or raise a PR.
---

# Open a PR

1. **Always open as a draft** (`gh pr create --draft`). The user marks it ready themselves once happy — never run `gh pr ready` or remove draft status.
2. **Base branch**: the repo's main branch from git status (e.g. `develop`), not `main` by assumption.
3. **Body structure**: use these `##` sections, in this order, omitting any with no content. Content that fits one of them goes there; add extra sections only for content that fits none. Bullet points throughout.
   - `## Summary` — what changed
   - `## Notes` — caveats, intentional omissions, follow-ups
   - `## Questions` — open questions for reviewers
   - `## ⚠️ Migration required` — migration status (e.g. run on staging) and release order
   - `## Related PRs` — `owner/repo#n` references
   
   If the repo has a template (`.github/pull_request_template.md` or `.github/PULL_REQUEST_TEMPLATE/`), fill it in while keeping this structure.
4. **Title**: match the repo's convention, e.g. ticket prefix from the branch name (`TIME-609 ...`).
5. **Body — avoid escaped backticks**: write the body to a file in the scratchpad with the Write tool, then pass `--body-file <path>`. Don't use `--body "$(cat <<'EOF' ...)"` — escaping backticks as `` \` `` inside a quoted heredoc leaves literal backslashes, so code spans don't render.
6. **Verify** after creating: `gh pr view <n> --json body,isDraft` — confirm `isDraft` is true and the body contains no `` \` ``.
7. **Open in Chrome**: `open -a "Google Chrome" <pr-url>`.

Same rule for `gh pr edit` and PR comment replies: use a body file, never escaped backticks.
