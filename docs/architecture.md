# Architecture

**Goal:** a team hands tickets to agents, each person on their own computer with the agent tool they prefer, and everyone can see what is happening.

**Rule:** add only what the goal needs and nothing else provides. Steps for users count as a cost, like text and code.

## Parts

```mermaid
flowchart TB
  subgraph computer["Each person's computer"]
    tool["Agent tool<br/>Claude Code, or T3 Code with Claude"]
    subgraph ours["agent-backlog (this plugin)"]
      setup["setup skill"]
      backlog["backlog skill"]
      guard["guard.sh"]
    end
    subgraph theirs["mattpocock-skills (dependency, pinned)"]
      templates["setup templates"]
      building["tdd, code-review, pr"]
      planning["to-spec, to-tickets, triage, ..."]
    end
  end
  subgraph shared["Shared by the team"]
    config["Project repo: docs/agents/"]
    github["GitHub: agent/ branches, pull requests, CI"]
    tracker["Tracker: Linear or GitHub Issues"]
  end
  tool --> setup & backlog & planning
  setup -->|reads| templates
  setup -->|"writes, by pull request"| config
  backlog -->|reads| config
  backlog -->|calls| building
  backlog -->|"claims and pushes"| github
  backlog -->|"picks, asks, labels"| tracker
  planning -->|"create tickets"| tracker
  guard -.->|checks each command| backlog
```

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
  [*] --> New: labelled ready-for-agent
  New --> Claimed: agent pushes a claim
  Claimed --> Question: agent asks, needs-info
  Question --> Claimed: person replies, any agent claims
  Claimed --> Quiet: no push for two hours
  Quiet --> Claimed: any agent claims
  Claimed --> Review: checks pass, pull request ready
  Review --> Quiet: person turns it back into a draft
  Review --> [*]: person merges
```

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
