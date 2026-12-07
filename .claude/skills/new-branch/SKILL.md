---
name: new-branch
description: Create a new git branch from the latest base branch (develop/main/master) using the feature|fix|chore/TICKET-ID-title-kebab-case naming convention. Use whenever the user asks to create, start, or make a new branch.
---

# New branch

## 0. Offer to copy a branch from another repo

Look up the current repo's prefixes in the table in step 1. If it has none, skip to step 1.

Otherwise, list candidate **local** branches from the sibling repos (other git repos in the parent folder of the current repo, e.g. `~/Sites/*`):

```sh
for r in "$(dirname "$(git rev-parse --show-toplevel)")"/*/; do
  [ -d "$r/.git" ] && [ "$(realpath "$r")" != "$(git rev-parse --show-toplevel)" ] || continue
  git -C "$r" for-each-ref refs/heads --format="%(committerdate:unix) %(refname:short) $(basename "$r")"
done | sort -rn
```

Keep only branches matching `^(feature|fix|chore)/(<PREFIXES>)[0-9]+` (the current repo's prefixes only), drop any that already exist locally or on origin in the current repo, and dedupe by name (keep the most recent).

If none remain, skip to step 1 silently. Otherwise ask with `AskUserQuestion` ("Copy a branch name from another repo?"): the 3 most recent as options (label = branch name, description = source repo), plus `No, new name`. The user can type another name under "Other".

If a branch is picked, use that exact name and go straight to step 3.

## 1. Gather info

Ask one question at a time with `AskUserQuestion`:

1. **Type** — options: `Feature`, `Fix`, `Chore`.
2. **Ticket ID** — look up the repo folder name (`basename "$(git rev-parse --show-toplevel)"`) in the table below and offer its prefixes as options (e.g. `MITO-`), always plus `None`. Unlisted repo: offer `None` and let the user type the ID under "Other". If the user picks a bare prefix, ask in plain chat for the number. Uppercase the final ID (e.g. `MITO-12`).

   | Repo | Prefixes |
   |---|---|
   | timeline-website, timeline-cms, timeline-longevity-game | `TIME-` |
   | mitopure-website, mitopure-cms | `MITO-` |
   | timeline-hcp, timeline-hcp-cms | `PRO-` |
   | timeline-components | `TIME-`, `PRO-` |
   | timeline-static | `TIME-`, `MITO-`, `PRO-` |
3. **Title** — free text. Ask in plain chat (not `AskUserQuestion`) and wait for the reply.

## 2. Build the name

`<type>/<TICKET-ID>-<title-kebab>` or, with no ticket, `<type>/<title-kebab>`.

- `type`: `feature`, `fix` or `chore`.
- `title-kebab`: lowercase, non-alphanumerics → `-`, collapse repeated `-`, trim leading/trailing `-`.
- If the title-kebab is longer than ~5 words, shorten it to its key words (drop filler like `should`, `use`, `new`, `the`), e.g. "Upsell cart block & sticky CTA should use new subscription icon/label" → `upsell-subscription-icon-label`.

Example: Feature, `MITO-14`, "Add Product Carousel" → `feature/MITO-14-add-product-carousel`.

## 3. Create the branch

1. If `git status --porcelain` is non-empty, tell the user and ask whether to carry the changes over, stash them, or stop.
2. `git fetch origin --prune`
3. Base: first of `develop`, `main`, `master` that exists as `origin/<name>` (`git rev-parse --verify --quiet origin/<name>`).
4. `git switch <base> && git pull --ff-only`, then `git switch -c <branch>`.
5. If the branch already exists locally or on origin, stop and ask.

Reply with just the branch name and its base.
