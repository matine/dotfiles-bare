---
name: address-pr-comments
description: Address review comments on the current branch's GitHub PR. Use whenever the user asks to address, fix, handle, or go through PR comments or review feedback.
---

# Address PR comments

1. **Fetch unresolved comments** for the current branch's PR:
   - PR number: `gh pr view --json number,url`
   - Review threads (with resolved state) via GraphQL:
     ```
     gh api graphql -f query='query($owner:String!,$repo:String!,$n:Int!){repository(owner:$owner,name:$repo){pullRequest(number:$n){reviewThreads(first:100){nodes{id isResolved isOutdated path line comments(first:20){nodes{databaseId author{login} body}}}}}}}' -F owner=<owner> -F repo=<repo> -F n=<number>
     ```
   - General PR comments: `gh pr view <n> --comments`
   - Skip resolved threads and the PR author's own comments unless they're replies in an open thread.

2. **Reply in the chat first — don't touch any files and don't reply on GitHub.** List the comments as a numbered table: #, reviewer, `file:line`, short summary of the ask, and your response (agree and how you'd fix it / push back and why / question). Then stop and wait.

3. **Fix only after the user gives the go-ahead**, and only the comments they approve. Keep changes minimal and scoped to each comment. Run the repo's checks (lint / type check) afterwards.

4. **Report** with the usual two-column table (file changed, short note), mapping changes back to comment numbers.

5. **Replies and resolving threads**: don't post replies, resolve threads, commit, or push unless the user asks. If they ask to reply, write each reply to a body file in the scratchpad and post with `gh api` (`repos/<owner>/<repo>/pulls/<n>/comments/<id>/replies -F body=@<file>`) — never escaped backticks.
