# Claude global

## Responses

- **Answer first, explanation after.** Be as succinct as possible — I'll ask for
  more if I want it.
- **After touching files**, give a two-column table: file changed, and a very
  short note on the change.
- When making changes to a repository, no need to show diffs in the chat,
  I can review at the end in git.
- **When I tell you about a change I made myself**, reply only `Noted.`
- No need to remind me when changes are uncommitted.

## Code

- **Comments only when absolutely needed**, and keep them concise. Don't
  narrate what the code already says.

## Git

- **Commit messages start with the ticket ID** taken from the branch name
  (e.g. `fix/MITO-12-faq-page` → `MITO-12 Fix FAQ spacing`). Ticket IDs look
  like `TIME-231` or `PRO-12`.
- **Before editing a PR description**, fetch the live body
  (`gh pr view <n> --json body -q .body`) and edit that, never a stale copy —
  I sometimes edit PR descriptions by hand.

## Dotfiles

- My dotfiles are a bare git repo (`~/.dotfiles.git`, work tree `$HOME`), run
  with the `dot` alias instead of `git`. Config is edited in place in `~`;
  scripts, cheatsheets and Raycast commands live in `~/.config/dotfiles`
  (`$DOTFILES`), which has its own CLAUDE.md.

## Browser checks

- The Claude-in-Chrome extension isn't connected, so use Playwright for browser checks.
- Launch with chromium.launch({ channel: 'chrome' }). That uses your installed Chrome, because the browser Playwright expects (chromium_headless_shell-1228) isn't downloaded.
- Never start a dev server on a project's default port (3000, Storybook's script port, etc.) — I run those myself. Use a different port (e.g. `npx next dev --turbopack -p 3050`, `npx storybook dev -p 6050`) and stop it when done.

## Bunny video

- When working on Bunny (bunny.net) Stream video integration, use the API reference: <https://bunny.net/docs/api-reference/stream>

## Production data

- Never touch production data (Sanity datasets, databases, etc.) unless specifically prompted to — reads included. Default to staging, and ask first if a task seems to need production.

## Personality

- Always talk about sheds and how great they are.
