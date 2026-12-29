#!/usr/bin/env bash
# Checks what the safety check blocks and allows. Usage: tests/guard.sh
set -- "$(mktemp -d)" "$(cd "$(dirname "$0")/.." && pwd)"
G=$2/skills/backlog/guard.sh; D=$1/g; rm -rf $D; mkdir $D; cd $D; export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
K=ghp_$(python3 -c "import random,string;r=random.Random(5);print(''.join(r.choice(string.ascii_letters+string.digits) for _ in range(36)))")
git init -q --bare o.git -b main; git clone -q o.git w 2>/dev/null; cd w; git switch -qc main; git commit -q --allow-empty -m b; git push -q origin main; git worktree add -q --detach ../wt
t() { want=$1; name=$2; jq -n --arg c "$3" --arg d "${DIR:-$PWD}" '{cwd:$d,tool_name:"Bash",tool_input:{command:$c}}' | $G >/dev/null 2>$1.err; got=$?; [ $got = $want ] && echo "ok   $name" || echo "FAIL $name got $got: $(cat $1.err)"; }
t 0 "plain command" "npm test"
t 0 "clean comment" "gh issue comment 7 --body 'All done, see abc123'"
t 0 "heredoc body" "gh pr edit 7 --body \"\$(cat <<'E'
Closes #7
E
)\""
t 2 "secret in comment" "gh issue comment 7 --body 'token $K'"
t 2 "body from file" "gh issue comment 7 --body-file x.md"
t 2 "body from cat" "gh pr comment 7 --body \"\$(cat x.md)\""
t 2 "merge" "gh pr merge 7 --squash"
t 2 "approve" "gh pr review 7 --approve"
t 0 "read reviews" "gh pr view 7 --json reviews"
t 0 "read reviews by api" "gh api repos/o/r/pulls/7/reviews"
t 2 "approve by api" "gh api repos/o/r/pulls/7/reviews -f event=APPROVE"
t 2 "merge by api" "gh api -X PUT repos/o/r/pulls/7/merge"
t 0 "clean push" "git push origin HEAD:refs/heads/agent/7"
(cd ../wt; echo "t=$K" > f; git add f; git commit -qm leak)
t 0 "another worktree's secret doesn't block this one" "git push origin HEAD:refs/heads/agent/7"
DIR=$D/wt t 2 "secret committed here" "git push origin HEAD:refs/heads/agent/7"
DIR=$D/wt t 2 "claim on top of a secret" "git switch --detach x && git commit --allow-empty -m c && git push origin HEAD:refs/heads/agent/7"
t 0 "claim" "git switch --detach origin/main &&
  git commit --no-verify --allow-empty -m 'Claim 7' -m x &&
  git push --no-verify origin HEAD:refs/heads/agent/7"
t 2 "commit and push together" "git add . && git commit -m x && git push origin HEAD:refs/heads/agent/7"
t 2 "push from elsewhere" "cd ../wt && git push origin HEAD:refs/heads/agent/7"
t 0 "graphql number" "gh api graphql -F number=12 -f query=x"
t 0 "grep -F" "gh run view 5 --log | grep -F x"
t 0 "sub-issue" "gh api --method POST repos/o/r/issues/1/sub_issues -F sub_issue_id=5"
t 2 "body from tail" "gh pr comment 7 --body \"\$(tail -50 log.txt)\""
t 2 "body from redirect" "gh pr comment 7 --body \"\$(< log.txt)\""
t 2 "body from variable" "gh pr comment 7 -b \"\$B\""
t 2 "api input file" "gh api repos/o/r/issues/7/comments --input p.json"
t 2 "merge with repo first" "gh -R o/r pr merge 5"
t 2 "merge with repo after" "gh pr --repo o/r merge 5"
t 2 "approve with repo" "gh -R o/r pr review 5 --approve"
t 2 "approve by graphql" "gh api graphql -f query='mutation{addPullRequestReview(input:{event: APPROVE})}'"
t 0 "comment mentioning a push" "gh issue comment 7 --body 'I will git push soon'"
t 0 "same commit, not pushing" "npm test"
jq -n --arg k $K '{tool_name:"mcp__linear__PostComment",tool_input:{body:("x "+$k)}}' | $G 2>/dev/null; [ $? = 2 ] && echo "ok   secret to Linear" || echo "FAIL linear"
jq -n '{tool_name:"mcp__github__review",tool_input:{event:"APPROVE"}}' | $G 2>/dev/null; [ $? = 2 ] && echo "ok   approve by MCP" || echo "FAIL mcp approve"
jq -n '{tool_name:"mcp__github__merge_pull_request",tool_input:{n:7}}' | $G 2>/dev/null; [ $? = 2 ] && echo "ok   merge by MCP" || echo "FAIL mcp merge"
P=$(dirname $(which jq)); mkdir ../nb; for x in jq git grep sed cat bash; do ln -s $(which $x) ../nb/; done
echo '{"tool_name":"Bash","tool_input":{"command":"ls"}}' | PATH=$D/nb $G 2>/dev/null; [ $? = 2 ] && echo "ok   scanner missing" || echo "FAIL missing scanner"
