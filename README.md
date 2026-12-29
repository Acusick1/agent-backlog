# Shared backlog

Several people's agents work one ticket backlog, each on their own computer, in Claude Code or in T3 Code with Claude.

## Each project, once

1. Run `/setup-matt-pocock-skills`. For Linear, choose **Other** and point it at [`setup/issue-tracker-linear.md`](./setup/issue-tracker-linear.md). Create the triage labels in Linear, and connect Linear's GitHub integration.
2. Protect the default branch on GitHub: require a pull request, your CI checks, and an approval from someone other than the last person to push.
3. To be asked questions as options instead of text, add this line to the project's `CLAUDE.md`, or to `AGENTS.md` if it has no `CLAUDE.md`: "When grilling, ask through the question tool."

## Each person, once

Install `gh`, `jq` and [Betterleaks](https://github.com/betterleaks/betterleaks), and sign in to GitHub and the tracker. Then install this plugin, which brings the skills it depends on:

```bash
claude plugin install agent-backlog --marketplace Acusick1/agent-backlog
```

## Every day

- Label tickets `ready-for-agent`, or create them with `/to-tickets` or `/triage`.
- Tell your agent "work ABC-12", "check the backlog" or "what's going on?".
- Answer an agent's question by replying on its ticket.
- Review and merge ready pull requests. To send one back, comment on it and turn it into a draft.
- To take a ticket away from the agents, remove its `ready-for-agent` label.

## While you are away

Schedule the prompt "Use the backlog skill: check the backlog" hourly, in auto mode, with a new session and worktree each time: a local scheduled task in the Claude desktop app, or **Settings > Scheduled tasks** in T3 Code. Each run takes one ticket. Watch the first one, and keep the computer awake.
