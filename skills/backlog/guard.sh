#!/usr/bin/env bash
# Runs before each command or MCP call while the backlog skill is loaded.
# Exit 2 blocks the call and shows the agent the reason.
block() { echo "Blocked: $1" >&2; exit 2; }
scan() { betterleaks stdin --redact --no-banner -l error >&2 || block "this contains a secret, or betterleaks could not run."; }

call=$(cat)
text=$(jq -r '.tool_name, (.tool_input | .. | strings)' <<< "$call") || block "could not read the call."
command=$(jq -r '.tool_input.command // ""' <<< "$call")

repo='( (-R|--repo)[ =][^ ]+)?'
grep -qiE "gh$repo pr$repo (merge|review.* (-a|--approve)( |$))|pulls/[0-9]+/merge|event[=:] *\"?APPROVE|^APPROVE$|auto_?merge|merge_?pull_?request" <<< "$text" &&
  block "a person approves and merges, on GitHub."
grep -qE 'gh (issue|pr) [^|]*(--body-file|-F )|gh api .*(body=@|--input )|gh .*(--body|-b)[ =]"?\$([A-Za-z{]|\([^c]|\(cat [^<])' <<< "$command" &&
  block "write the text itself inside the command, so it can be scanned."
scan <<< "$text"

if grep -qE '(^|&&|;) *git( -C [^ ]+)? push' <<< "$command"; then
  [[ $command == "git push"* || $command == *--allow-empty* ]] ||
    block "run git push as a command of its own, from inside the worktree."
  cd "$(jq -r '.cwd' <<< "$call")" && git log -p HEAD --not --remotes | scan
fi
