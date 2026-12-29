---
name: setup
description: Set a repo up for the shared backlog and the engineering skills it uses, with Linear or GitHub Issues, in one PR.
disable-model-invocation: true
---

# Set a repo up

Write the repo's `docs/agents/` files, create the triage labels, and open one pull request. Tell the user that this covers both the `mattpocock-skills` engineering skills and the shared backlog.

**The templates** come from the `mattpocock-skills` plugin, in `../../../../mattpocock-skills/<newest version>/skills/engineering/setup-matt-pocock-skills/`, relative to this skill's directory.

## 1. Look

Run `git fetch origin`, then read on the default branch: `docs/agents/`, `CLAUDE.md`, `AGENTS.md`, and anything else that says or automates how issues are tracked or claimed. Look up the user's Linear teams and any project matching this repo, and see whether Linear or GitHub holds the newest open issues.

## 2. Ask

Ask these one at a time, recommended answer first, with what you found as the reason:

1. **Tracker**: Linear or GitHub Issues. Recommend the one holding the newest work.
2. **Linear team**, and the **project** when the team's work covers more than this repo.
3. **Questions**: when an agent interviews you about a plan, should it offer options to pick from, or ask in text?
4. **Leftovers**: remove the docs, hooks and settings you found that track or claim issues another way? List them.

## 3. Write

Work in a new worktree, on a new branch `agent-backlog-setup` from `origin/<default>`.

- `docs/agents/issue-tracker.md`: for Linear, [issue-tracker-linear.md](./issue-tracker-linear.md) with its `<PLACEHOLDERS>` filled in, leaving out the project line when there is no project. For GitHub, the `issue-tracker-github.md` template.
- `docs/agents/triage-labels.md` and `docs/agents/domain.md`: the templates, unchanged.
- An `## Agent skills` section linking the three files, with a one-line summary of each. Replace the section where it is now; otherwise add it to `CLAUDE.md`, or to `AGENTS.md` when the repo has no `CLAUDE.md`. If the user chose options, end it with "When grilling, ask through the question tool."
- The leftovers the user agreed to remove.

Show the user the diff and the labels to create, and wait for their go-ahead.

## 4. Finish

Create each label in `docs/agents/triage-labels.md` that the tracker lacks. Commit, push, and open the pull request, calling the Skill tool with `mattpocock-skills:pr` for its body. Remove the worktree.

Give the user the link, and tell them which of these the repo still needs:

- The default branch requires a pull request, passing CI, and an approval from someone other than the last person to push.
- For Linear, its GitHub integration covers this repo, so merging a pull request closes its ticket.

Once it is merged, label a ticket `ready-for-agent` and ask an agent to check the backlog.
