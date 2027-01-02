# Shared backlog

Several people's agents work one ticket backlog, each on their own computer, in Claude Code or in T3 Code with Claude.

[How it fits together](docs/architecture.md)

## Each person, once

Install `gh`, and sign in to GitHub and the tracker. Then install this plugin, which brings the skills it depends on:

```bash
claude plugin install agent-backlog --marketplace Acusick1/agent-backlog
```

Later, `claude plugin update agent-backlog@agent-backlog` updates it. Restart Claude Code afterwards.

To set preferences for yourself and not the team, add them to your personal `AGENTS.md` or `CLAUDE.md`. For example, to pick from options when an agent interviews you about a plan:

```markdown
When grilling, ask through the question tool.
```

## Each project, once

Run `/agent-backlog:setup` in the project. It asks a few questions, shows a plan to approve, then opens one pull request. Run it again at any time to change a choice or finish a part you left. It works with Linear and GitHub Issues, for code on GitHub.

## Every day

- Label tickets `ready-for-agent`, or create them with `/to-tickets` or `/triage`.
- Tell your agent "work ABC-12", "check the backlog" or "what's going on?".
- Follow an agent's progress in its comment on the ticket, and answer its questions by replying there.
- Review and merge ready pull requests, unless the project merges them automatically. To send one back, comment on it or review it. An agent acts on that at its next backlog check, or, if `agent-backlog` is running, as soon as there is room for it.
- To take a ticket back from the agents, remove its `ready-for-agent` label. An agent working on it stops before its next push. Put the label back to return it: agents pick it up two hours after the last push.

## Let agents pick up tickets themselves

Install the command once, with [uv](https://docs.astral.sh/uv/). Later, `uv tool upgrade agent-backlog` updates it.

```bash
uv tool install git+https://github.com/Acusick1/agent-backlog
```

Then run it in the project's folder, and leave it open:

```bash
agent-backlog
```

It starts an agent on each ready ticket that is unassigned or yours, and lists what they are doing, how to open each one, and which pull requests are ready for review. When someone replies to a question, or comments on a pull request, it wakes the agent that did the work. It checks every 10 seconds, and uses no model until there is something to do.

- **How many**: up to 3 agents work at once. Change that with `--max 5`.
- **T3 Code**: add the folder as a project and choose its default model, then run `agent-backlog --t3`.
- **Claude Code**: run `claude` in the folder once first, to trust it.
- **Linear**: it asks once for your own Linear API key, and saves it in your computer's password store. Where there is none, set `LINEAR_API_KEY`. The key is not passed on to the agents.
- **Permissions**: agents run in auto mode in Claude Code, and in the project's own mode in T3 Code. The list shows when one is waiting for you.
- **Several people or computers**: each runs their own. A reply on a ticket another computer worked on is left to that computer for two hours first.

Keep the computer awake. Ctrl-C stops the command, and leaves the agents working.
