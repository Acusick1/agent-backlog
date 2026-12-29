# Architecture

**Goal:** a team hands tickets to agents, each person on their own computer with the agent tool they prefer, and everyone can see what is happening.

**Rule:** add only what the goal needs and nothing else provides. Steps for users count as a cost, like text and code.

## Parts

```mermaid
flowchart LR
  subgraph computer["Each person's computer"]
    setup["setup"]
    backlog["backlog + guard.sh"]
    matt["mattpocock-skills"]
  end
  subgraph shared["Shared by the team"]
    config["Project's docs/agents/"]
    github["GitHub: branches, PRs, CI"]
    tracker["Linear or GitHub Issues"]
  end
  setup -->|writes| config
  setup -->|uses templates| matt
  backlog -->|builds with| matt
  backlog -->|"claims, pushes"| github
  backlog -->|"picks, asks"| tracker
  matt -->|creates tickets| tracker
```

`setup` and `backlog` are this plugin's two skills. They run in Claude Code, or in T3 Code with Claude, and `backlog` reads each project's `docs/agents/`. `mattpocock-skills` is a separate plugin that installs with this one.

There is no server. Agents coordinate only through GitHub and the tracker.

| Part | Owns |
| --- | --- |
| `setup` | Preparing a project, including the Linear instructions |
| `backlog` | Choosing, claiming, handing over and reporting on tickets |
| `guard.sh` | Blocking merges, approvals and secrets while `backlog` is loaded |
| `mattpocock-skills` | Planning, building, reviewing and writing pull requests |
| `docs/agents/` in each project | What differs between projects: tracker, label names, domain docs |
| People | Answering, approving and merging |

## A ticket's life

```mermaid
stateDiagram-v2
  direction LR
  [*] --> Available
  Available --> Claimed: claim
  Claimed --> Available: 2h no push
  Claimed --> Question: agent asks
  Question --> Available: person replies
  Claimed --> Review: checks pass
  Review --> Available: back to draft
  Review --> [*]: person merges
```

A ticket becomes available when it is labelled `ready-for-agent`. Any agent can claim an available ticket, so a different person's agent can pick up where another stopped. One sent back to draft waits until its last push is two hours old.

A claim is an empty commit pushed to `agent/<id>`. Git accepts only one of two competing pushes, so two agents cannot hold one ticket.

## Decisions

| Decision | Why |
| --- | --- |
| A plugin that depends on `mattpocock-skills`, not a fork | We change none of its skills, so there is nothing to merge |
| Its version is pinned to a commit | Its changes reach a team only after we have tried them |
| Claims are git pushes | Neither tracker can give a ticket to exactly one agent |
| People merge | Nothing should merge without someone approving it |
| Agents run on people's own computers | No server to run, and people keep their own agent tool |
| Our own `setup`, not `mattpocock-skills`' | Only a person can start theirs, and it has no Linear support, so using it means extra steps for users |

## Open questions

1. **Following `mattpocock-skills`.** Nothing moves the pin yet. Its templates come with the pin, but our `setup` repeats some of its setup steps, and those can fall behind.
2. **Projects of every shape.** `setup` does not yet handle existing label names, several domains in one repo, or code outside GitHub.
3. **Sandboxes.** Agents run with the person's own access.
