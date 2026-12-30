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

## Record your sessions

If your team searches past sessions, share yours with [opentelemetry-hooks](https://github.com/o11y-dev/opentelemetry-hooks). It works with Claude Code, Codex, Cursor and others.

1. Run `uv tool install opentelemetry-hooks`.
2. Save this as `~/.local/share/opentelemetry-hooks/otel_config.json`, with your team's Phoenix address:

   ```json
   {
     "OTEL_EXPORTER_OTLP_ENDPOINT": "<URL>/v1/traces",
     "OTEL_EXPORTER_OTLP_PROTOCOL": "http/protobuf",
     "OTEL_EXPORTER_OTLP_TIMEOUT": "1",
     "OTEL_RESOURCE_ATTRIBUTES": "openinference.project.name=agent-sessions",
     "batch": { "on_stop": false },
     "capture": { "mode": "full", "mask": true }
   }
   ```

3. Run `otel-hook setup`, then restart your agent tool.

This records **every project on your computer**, including prompts, commands and their output. To record only one, run `otel-hook setup --no-global` inside it instead, and keep the file it writes out of git. It adds about a second to each command your agent runs.

If Phoenix needs a key, set `OTEL_EXPORTER_OTLP_HEADERS="authorization=Bearer <key>"` to record, and `PHOENIX_API_KEY` to search.

## Every day

- Label tickets `ready-for-agent`, or create them with `/to-tickets` or `/triage`.
- Tell your agent "work ABC-12", "check the backlog" or "what's going on?".
- Answer an agent's question by replying on its ticket.
- Review and merge ready pull requests, unless the project merges them automatically. To send one back, comment on it or review it.
- To take a ticket away from the agents, remove its `ready-for-agent` label.

## While you are away

Schedule the prompt "Use the backlog skill: check the backlog" hourly, in auto mode, with a new session and worktree each time: a local scheduled task in the Claude desktop app, or **Settings > Scheduled tasks** in T3 Code. Each run takes one ticket. Watch the first one, and keep the computer awake.
