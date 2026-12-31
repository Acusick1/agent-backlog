---
name: setup
description: Set a project up for the shared backlog and the engineering skills it uses, with Linear or GitHub Issues, in one pull request.
disable-model-invocation: true
---

# Set a project up

`mattpocock-skills` has its own setup, which only a person can start. This skill gets it run, adds what the shared backlog needs, and opens one pull request for both.

## 1. Look

The code must be on GitHub; if it is not, say that the shared backlog needs GitHub and stop. The checkout must have no uncommitted changes to tracked files; if it has some, ask the user to deal with them first.

Run `git fetch origin` and `git switch -c agent-backlog-setup origin/<default>`. Then read `docs/agents/`, `CLAUDE.md`, `AGENTS.md`, and anything else that says or automates how issues are tracked or claimed, or how branches and commits are named. Look up how the default branch is protected, and how many people can write to the repo.

## 2. Have their setup run

When `docs/agents/` already has `issue-tracker.md`, `triage-labels.md` and `domain.md`, ask whether the tracker they name is still where the team tracks work. If it is, or the team has moved to Linear, go on to step 3.

Otherwise finish your turn with this message, and wait:

> Type `/mattpocock-skills:setup-matt-pocock-skills` and answer its questions. If you use Linear, choose **Other** for the tracker and answer "Linear, agent-backlog will fill this in". I'll carry on from there.

When the project has neither `CLAUDE.md` nor `AGENTS.md`, add: "If it asks which file to create, choose `AGENTS.md`, because most agent tools read it."

When their setup has written its files, go straight on to step 3 in the same turn.

## 3. Add the shared backlog

Ask what you still need, in one message, with a recommended answer for each:

- For Linear: the team, and the project when the team's work covers more than this repo. Look both up first.
- For Linear: any label the team already uses for the same job as one in `docs/agents/triage-labels.md`, under another name. Recommend keeping the team's name.
- Should ready pull requests merge automatically once their checks pass? Recommend that people merge until they trust the results.
- Where does the team record its agents' sessions, so that other agents can search them? Recommend recording them: they hold what never reached a ticket, such as why an idea was dropped. Suggest agentsview only if they have nothing yet:
  - **[agentsview](https://agentsview.io/docs/)**: reads the sessions agent tools already save, and shares them through a Postgres database the team runs. People can leave folders out, but secrets are shared unmasked.
  - **[Phoenix](https://arize.com/docs/phoenix)**: run by the team. It masks most secrets, but slows each command by a second or so.
  - **[Langfuse](https://langfuse.com/docs)**: hosted or run by the team. It loses the last turn of a killed session, and secrets are shared unmasked.
  - **Other**: any tool that holds the whole team's sessions and lets an agent search their prompts and replies.

  Say that everyone who can open the tool sees the prompts, commands and output of each person who shares, from every project on their computer unless they leave some out. "No" is a fine answer. Otherwise ask who gives out access, and for the tool's address (not agentsview's, which holds a password). For Phoenix, also ask for the one Phoenix project that holds every repo's sessions.
- When the default branch lacks any of the protection below: should you add it once this pull request has merged? Recommend yes, and say what is missing:
  - For a team: changes need a pull request, passing checks and, unless merging is automatic, an approval from someone other than the last person to push.
  - For someone who works alone: changes need a pull request and passing checks. Leave approval out, since GitHub does not let people approve their own pull requests.
- When the project's own rules clash with how agents work here, which is to claim a ticket by pushing a commit called `Claim <id>` to the branch `agent/<id>`, the id in lowercase: name each clash, and recommend that this way wins for tickets agents work, and the project's rules stay for everything else.
- Which of the leftovers you found, that track or claim issues another way, to remove. Leave this out when there are none.

Then:

- For Linear, replace `docs/agents/issue-tracker.md` with [issue-tracker-linear.md](./issue-tracker-linear.md), its `<PLACEHOLDERS>` filled in, without the project line when there is no project. Correct the tracker's summary in the `## Agent skills` section, put the team's own label names in `docs/agents/triage-labels.md`, and create each label there that Linear lacks.
- For automatic merging, write `docs/agents/backlog.md` from [backlog.md](./backlog.md), with the merge method the repo uses.
- For past sessions, write `docs/agents/past-sessions.md` from [past-sessions.md](./past-sessions.md) followed by the chosen tool's part, its `<PLACEHOLDERS>` filled in: [agentsview](./past-sessions-agentsview.md), [Phoenix](./past-sessions-phoenix.md) or [Langfuse](./past-sessions-langfuse.md). Leave the lowercase ones, such as `<session id>`, for the reader. For another tool, write a part with the same headings: open the tool's docs and a real session first, and write only what they or the user confirm. Never write a key or a password in it. Then add this once, to the file that holds the `## Agent skills` section:

  ```markdown
  ### Past sessions

  Before you plan, investigate, or take over work, search the team's past sessions as `docs/agents/past-sessions.md` describes, and tell the user what they say about it, even if that is nothing.
  ```

- For each clash, write what the user decided beside the project's own rule, so that the two no longer disagree.
- Remove the leftovers the user chose.

## 4. Finish

For past sessions, run the search in `docs/agents/past-sessions.md` once, and correct the file if a command is wrong.

When nothing changed, say so and skip the pull request. Otherwise commit, push, and open it, calling the Skill tool with `mattpocock-skills:pr` for its body.

For Linear, look that pull request up in Linear by its URL. When Linear has no record of it after a minute, Linear's GitHub integration does not cover this repo, so merging will not close tickets. Tell the user that first, and that someone who runs the Linear workspace can add the repo under **Settings > Integrations > GitHub**.

Give the user the link, and tell them which of these the project still needs:

- Protection for the default branch, if they agreed to it: ask them to tell you when the pull request has merged, then add it as a ruleset with `gh api`, requiring the checks that ran on the pull request, and show them the result. If they declined, or GitHub's plan does not allow it, say that anyone who can write to the repo can push straight to it.
- For automatic merging, **Allow auto-merge** is on in the repo's settings. Without required checks, GitHub merges straight away.
- For past sessions, the result of that search, or what stopped it. Each person then follows the file's last section to search, and to share their own sessions if they agree to.

Once it is merged, label a ticket `ready-for-agent` and ask an agent to check the backlog, or leave `agent-backlog watch` running as the plugin's README describes.
