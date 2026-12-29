---
name: setup
description: Set a project up for the shared backlog and the engineering skills it uses, with Linear or GitHub Issues, in one pull request.
disable-model-invocation: true
---

# Set a project up

`mattpocock-skills` has its own setup, which only a person can start. This skill gets it run, adds what the shared backlog needs, and opens one pull request for both.

## 1. Look

The code must be on GitHub; if it is not, say that the shared backlog needs GitHub and stop. The checkout must have no uncommitted changes to tracked files; if it has some, ask the user to deal with them first.

Run `git fetch origin` and `git switch -c agent-backlog-setup origin/<default>`. Then read `docs/agents/`, `CLAUDE.md`, `AGENTS.md`, and anything else that says or automates how issues are tracked or claimed.

## 2. Have their setup run

When `docs/agents/` already has `issue-tracker.md`, `triage-labels.md` and `domain.md`, ask whether the tracker they name is still where the team tracks work. If it is, or the team has moved to Linear, go on to step 3.

Otherwise finish your turn with this message, and wait:

> Type `/mattpocock-skills:setup-matt-pocock-skills` and answer its questions. If you use Linear, choose **Other** for the tracker and answer "Linear, agent-backlog will fill this in". I'll carry on from there.

When their setup has written its files, go straight on to step 3 in the same turn.

## 3. Add the shared backlog

Ask what you still need, in one message, with a recommended answer for each:

- For Linear: the team, and the project when the team's work covers more than this repo. Look both up first.
- For Linear: any label the team already uses for the same job as one in `docs/agents/triage-labels.md`, under another name. Recommend keeping the team's name.
- When an agent interviews you about a plan, should it offer options to pick from, or ask in text?
- Which of the leftovers you found, that track or claim issues another way, to remove. Leave this out when there are none.

Then:

- For Linear, replace `docs/agents/issue-tracker.md` with [issue-tracker-linear.md](./issue-tracker-linear.md), its `<PLACEHOLDERS>` filled in, without the project line when there is no project. Correct the tracker's summary in the `## Agent skills` section, put the team's own label names in `docs/agents/triage-labels.md`, and create each label there that Linear lacks.
- For options, end the `## Agent skills` section with "When grilling, ask through the question tool."
- Remove the leftovers the user chose.

## 4. Finish

Commit, push, and open the pull request, calling the Skill tool with `mattpocock-skills:pr` for its body. Give the user the link, and tell them which of these the project still needs:

- The default branch requires a pull request, passing CI, and an approval from someone other than the last person to push.
- For Linear, its GitHub integration covers this repo, so merging a pull request closes its ticket.

Once it is merged, label a ticket `ready-for-agent` and ask an agent to check the backlog.
