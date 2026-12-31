# Shared backlog

Several people's agents work one ticket backlog, each on their own computer, in Claude Code or in T3 Code with Claude.

[How it fits together](docs/architecture.md)

## Each person, once

Install `gh`, and sign in to GitHub and the tracker. Then install this plugin, which brings the skills it depends on:

```bash
claude plugin install agent-backlog --marketplace Acusick1/agent-backlog
```

To set preferences for yourself and not the team, add them to your personal `AGENTS.md` or `CLAUDE.md`. For example, to pick from options when an agent interviews you about a plan:

```markdown
When grilling, ask through the question tool.
```

## Each project, once

Run `/agent-backlog:setup` in the project. It asks you to run the `mattpocock-skills` setup too, then opens one pull request for both. It works with Linear and GitHub Issues, for code on GitHub.

## Every day

- Label tickets `ready-for-agent`, or create them with `/to-tickets` or `/triage`.
- Tell your agent "work ABC-12", "check the backlog" or "what's going on?".
- Follow an agent's progress in its comment on the ticket, and answer its questions by replying there.
- Review and merge ready pull requests, unless the project merges them automatically. To send one back, comment on it or review it. An agent acts on that at its next backlog check. To have it done now, ask your agent.
- To take a ticket back from the agents, remove its `ready-for-agent` label. An agent working on it stops before its next push. Put the label back to return it: agents pick it up two hours after the last push.

## While you are away

Schedule the prompt "Use the backlog skill: check the backlog" hourly, in auto mode, with a new session and worktree each time: a local scheduled task in the Claude desktop app, or **Settings > Scheduled tasks** in T3 Code. Each run takes one ticket. Watch the first one, and keep the computer awake.
