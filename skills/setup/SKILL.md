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
- Should ready pull requests merge automatically once their checks pass? Recommend that people merge until they trust the results.
- Should agents' sessions be recorded, so that another agent can see what an abandoned one was doing? If so, the address of the team's Phoenix. Say that this shares each person's prompts, commands and their output with everyone who can open it, with secrets masked as far as the recorder recognises them. Recommend it only when the team has a Phoenix everyone can reach.
- Which of the leftovers you found, that track or claim issues another way, to remove. Leave this out when there are none.

Then:

- For Linear, replace `docs/agents/issue-tracker.md` with [issue-tracker-linear.md](./issue-tracker-linear.md), its `<PLACEHOLDERS>` filled in, without the project line when there is no project. Correct the tracker's summary in the `## Agent skills` section, put the team's own label names in `docs/agents/triage-labels.md`, and create each label there that Linear lacks.
- For options, end the `## Agent skills` section with "When grilling, ask through the question tool."
- For automatic merging or recording, write `docs/agents/backlog.md` from [backlog.md](./backlog.md) with only the lines they chose, and the merge method the repo uses. For recording, also write `docs/agents/traces.json` from [traces.json](./traces.json). Name the Phoenix project after the repo.
- Remove the leftovers the user chose.

## 4. Finish

Commit, push, and open the pull request, calling the Skill tool with `mattpocock-skills:pr` for its body.

For Linear, look that pull request up in Linear by its URL. When Linear has no record of it after a minute, Linear's GitHub integration does not cover this repo, so merging will not close tickets. Tell the user that first, and that someone who runs the Linear workspace can add the repo under **Settings > Integrations > GitHub**.

Give the user the link, and tell them which of these the project still needs:

- The default branch requires a pull request, passing CI and, unless merging is automatic, an approval from someone other than the last person to push.
- For automatic merging, **Allow auto-merge** is on in the repo's settings. Without required checks, GitHub merges straight away.
- For recording, each person who wants their sessions recorded runs `uv tool install opentelemetry-hooks`. If Phoenix needs a key, they set `OTEL_EXPORTER_OTLP_HEADERS="authorization=Bearer <key>"` to record and `PHOENIX_API_KEY` to read.

Once it is merged, label a ticket `ready-for-agent` and ask an agent to check the backlog.
