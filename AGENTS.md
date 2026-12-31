# Working on agent-backlog

Read [docs/architecture.md](docs/architecture.md) first. It holds the goal, use cases, safeguards, decisions and open questions. Judge every change against them. When a requirement or decision changes, update it there in the same pull request, not in an agent's memory.

## Rules

- **Add the least that works.** Before writing a skill, script or setting, look for it in `mattpocock-skills`, GitHub, the tracker and the agent tools. Agree new parts with the maintainer first.
- **No lock-in.** A change works in Claude Code and T3 Code, and with Linear and GitHub Issues. If it cannot, say so as a gap.
- **Skills give concrete steps.** Say what the skill is responsible for, then the steps. Leave out fallbacks for missing tools, and anything that is someone else's job.
- **One place for each thing.** When two skills need the same step, both point to it. The exception is what makes a ticket available: "Find a ticket" in the `backlog` skill and `available()` in `agent_backlog.py` must change together.
- **Written for any team.** Name no person, team or private project.

## Checks

- `uv run pytest` for the command.
- `claude plugin validate . --strict` after changing anything in `.claude-plugin/`.
- When how agents are started or woken changes, also put one ticket through Claude Code and one through T3 Code, from new to ready for review, with a question and a reply. This starts real agents, so use a project kept for testing, and ask first.
