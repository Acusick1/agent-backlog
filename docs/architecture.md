# Architecture

**Goal:** a team hands tickets to agents, each person on their own computer with the agent tool they prefer, and everyone can see what is happening.

**Rule:** add only what the goal needs and nothing else provides. Steps for users count as a cost, like text and code.

## Use cases

1. **Set up:** someone who has never seen this gets a project ready by answering a few plain questions, and running `setup` again asks only about what is missing.
2. **Share a backlog:** people work from one backlog, each with their own computer and agent tool.
3. **See what is happening:** anyone can ask what is going on and what needs them.
4. **Ask a person:** an agent asks on the ticket, anyone answers, and work resumes.
5. **Take over:** another agent picks up an abandoned ticket, seeing what was tried and, if the team records sessions, the previous agent's session.
6. **Finish:** a ticket ends as a reviewed pull request with passing checks. A person merges it, or it merges automatically if the project has opted in.

## Safeguards

1. Two agents never hold the same ticket.
2. Nothing merges without a person's approval, unless the project has opted in to automatic merging.
3. Agents never post secrets.

Git enforces the first. The other two are instructions in `backlog`, which a team can back up on GitHub with required approvals and push protection.

## Parts

```mermaid
flowchart LR
  subgraph computer["Each person's computer"]
    setup["setup"]
    command["agent-backlog (optional)"]
    backlog["backlog"]
    recorder["The team's recorder (optional)"]
    matt["mattpocock-skills"]
  end
  subgraph shared["Shared by the team"]
    github["GitHub: code, PRs, CI"]
    tracker["Linear or GitHub Issues"]
    sessions["Past sessions (optional)"]
  end
  setup -->|"writes docs/agents/"| github
  setup -->|follows its setup| matt
  command -->|"starts, wakes"| backlog
  command -.->|checks| github
  command -.->|checks| tracker
  backlog -->|builds with| matt
  backlog -->|"claims, pushes"| github
  backlog -->|"picks, asks"| tracker
  matt -->|creates tickets| tracker
  backlog -.->|searches| sessions
  matt -.->|searches| sessions
  recorder -.->|records| sessions
```

`setup` and `backlog` are this plugin's two skills. They run in Claude Code, or in T3 Code with Claude, and `backlog` reads each project's `docs/agents/`. `mattpocock-skills` is a separate plugin that installs with this one.

`agent-backlog` is a command a person can leave open. It looks for tickets and replies without using a model, and starts or wakes a session for each. The session still makes the claim, so it does not matter how many people run one.

There is no server. Agents coordinate only through GitHub and the tracker.

| Part | Owns |
| --- | --- |
| `setup` | Writing what `mattpocock-skills` needs, Linear, the project's choices and the pull request |
| `backlog` | Choosing, claiming, handing over and reporting on tickets |
| `agent-backlog` command | Noticing work, and starting or waking a session for it. Finding work and starting sessions are separate, so another place to run agents only needs the second |
| `mattpocock-skills` | The templates for the tracker, label names and domain docs, planning, building, reviewing and writing pull requests |
| `docs/agents/` in each project | What differs between projects: tracker, label names, domain docs, automatic merging, how to search past sessions |
| A recording tool, if the team chooses one | Recording and storing the sessions people choose to share |
| People | Answering, reviewing, and merging unless the project has opted in to automatic merging |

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
  Review --> Available: change requested or merge conflict
  Review --> [*]: merged
```

A ticket becomes available when it is labelled `ready-for-agent`. Any agent can claim an available ticket, so a different person's agent can pick up where another stopped. One that a person sends back with a comment or review, or whose pull request gets a merge conflict, is available straight away.

A claim is an empty commit pushed to `agent/<id>`. Git accepts only one of two competing pushes, so two agents cannot hold one ticket.

## Decisions

| Decision | Why |
| --- | --- |
| A plugin that depends on `mattpocock-skills`, not a fork | We change none of its skills, so there is nothing to merge |
| Its version is pinned to a commit | Its changes reach a team only after we have tried them |
| Claims are git pushes | Neither tracker can give a ticket to exactly one agent |
| People merge until a project opts in to automatic merging | Trust comes first. When a project opts in, GitHub merges once the required checks pass, so the agent never decides |
| No script blocks merges or secrets | It would need a version for each agent tool, and would refuse merges people ask for. Nothing stops a secret pasted into a comment by mistake |
| `setup` recommends searching past sessions, and explains what recording shares | In a small trial, agents planning around an idea that had been dropped and never written up found 6 of 6 key facts with recordings, and 2 of 6 without. Where a ticket or pull request already explained things, recordings made little difference |
| What an agent relies on from a session goes into the ticket, spec or pull request | Those stay the record, so nobody needs the recording to follow a decision |
| Each team chooses its recording tool, as it does its tracker | Only `docs/agents/past-sessions.md` names it. A tool gets a ready-made part once we have tried it, and it holds the whole team's sessions and lets agents search prompts and replies |
| `setup` suggests Langfuse to a team with nothing | In a trial, agents found every key fact with agentsview, Phoenix and Langfuse alike. Langfuse is the only one of the three a team can use without running anything. It does not mask secrets, and loses the last turn of a killed session |
| `setup` follows a script: fixed messages, one question at a time, and a plan to approve before it writes | When the skill only listed topics, the questions changed from run to run and made little sense to a new user. Published setup skills mostly work this way too |
| `setup` offers automatic merging only with required checks, and adds them before its own pull request can merge | Without them, GitHub merges as soon as an agent says the work is ready. Merging setup's pull request turns automatic merging on |
| `docs/agents/backlog.md` records each choice, including "no" | Otherwise running `setup` again asks the same questions |
| This plugin records nothing itself | Each tool has its own recorder, for more agent tools than we could support |
| A command starts agents, not a scheduled prompt | A scheduled check costs money when there is nothing to do, and leaves replies waiting |
| The command lives in this repo, with its own install | It repeats the `backlog` skill's rules for what is available, so one pull request can change and test both. A plugin cannot add a command to people's terminals |
| A reply is left for two hours to the computer that made the last claim | That one has the session. Otherwise every computer running the command wakes an agent, and one without the conversation can win. Git's own log of pushes shows who claimed, so nothing extra is stored |
| The command checks every 10 seconds | A reply should be picked up quickly, and Linear allows 2,500 requests an hour across all of a person's projects and computers. GitHub is read in full only after something changes, and at least every five minutes |
| Stopping the command leaves its agents working | Agents finish what they claimed. Each agent tool already has its own way to stop one |
| Up to 3 agents at once, unless a person changes it | It limits cost and overlapping pull requests, while leaving room for replies |
| Each ticket has one progress comment, edited as work goes on | People follow the work where they already look. Questions are new comments, because edits notify nobody |
| Only a person puts `ready-for-agent` back after removing it | Removing it is how people take control back |
| Agents run on people's own computers | No server to run, and people keep their own agent tool |
| `setup` follows `mattpocock-skills`' setup itself, reading its steps and templates from the installed plugin | When `setup` asked the user to run theirs, the first real run stopped there. Reading the files means there is no copy to keep up with, but moving them in that plugin would break ours |

## Open questions

1. **Other agent tools.** The skills have only been tried with Claude. Codex can install this plugin, but did not find `mattpocock-skills` through it.
2. **Following `mattpocock-skills`.** Nothing moves the pin yet.
3. **Sandboxes.** Agents run with the person's own access.
4. **Separate computers and people.** Two copies on one computer shared a backlog correctly. Two computers, two people's accounts, and waking after a computer sleeps have not been tried.
