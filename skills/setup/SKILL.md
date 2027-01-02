---
name: setup
description: Set a project up for the shared backlog and the engineering skills it uses, with Linear or GitHub Issues, in one pull request.
disable-model-invocation: true
---

# Set a project up

Take a person who has never seen the shared backlog to one pull request that sets their project up.

The quoted messages are a **script**. Post each one word for word, in order, with the `<...>` parts filled in and only the lines that apply. `<main>` is the default branch. Between messages, work silently unless something fails or the person asks you something.

## 1. Open

Post:

> **Setting up the shared backlog**
>
> This lets you hand tickets from your issue tracker to AI agents. You label a ticket, an agent claims it and does the work, and it ends as a pull request. Everyone on the project, and all their agents, work from the same tickets.
>
> 1. **Check** what this repo already has.
> 2. **Ask** a few questions, one at a time, skipping any the repo already answers.
> 3. **Show you the plan** for your approval.
> 4. **Open one pull request.** Apart from adding ticket labels, nothing changes until it's merged, unless the plan says so.

The code must be on GitHub, and tracked files must have no uncommitted changes. If not, say what the person needs to do, and stop.

Note the branch the person is on, or the default branch if that is one of setup's own, and run `git fetch --prune origin`. Setup has run before when any of these is true:

- `docs/agents/backlog.md` is on `origin/<default>`, or on a branch `agent-backlog-setup` here or on GitHub
- `gh pr list --head agent-backlog-setup --state merged` finds a pull request

Then read [again.md](./again.md) now, because it changes the steps below, starting with the branch. Otherwise switch to the branch `agent-backlog-setup`. Start it from `origin/<default>`, or, when it already exists here or on GitHub, merge `origin/<default>` into it and carry on.

## 2. Check

Read `docs/agents/`, `CLAUDE.md`, `AGENTS.md`, and whatever else says or automates how issues are tracked or claimed, or how branches and commits are named. Look up the default branch's rules, who can write to the repo, the tracker's labels, and, when you have Linear tools, this repo's project and tickets there.

Give each row a status: **Set**, **Partly set**, **Not set** or **Unclear**. Protection is **Not available** when GitHub answers the lookup with "Upgrade to GitHub Pro": this repo cannot have rules, so plan none.

| Row | Set when |
| --- | --- |
| Where tickets live | `issue-tracker.md` names GitHub Issues, or Linear and its team. Unclear when this repo has open tickets in the other tracker too, unless the file says they stay there |
| Ticket labels | The tracker, or the one you will suggest, has every label in `triage-labels.md`, or the five defaults when there is no such file |
| Who merges | `backlog.md` says |
| Past sessions agents can search | `past-sessions.md` exists |
| Protection for `<main>` | It has every rule step 4 asks for |

Post this, followed in the same message by the first question of step 3, or by the plan when there is none:

> **What I found**
>
> | | Status | Detail |
> | --- | --- | --- |
> | Where tickets live | <status> | <detail> |
> | Ticket labels | <status> | <detail> |
> | Who merges | <status> | <detail> |
> | Past sessions agents can search | <status> | <detail> |
> | Protection for `<main>` | <status> | <detail> |
>
> I'll only ask about rows that aren't fully set. If a row is wrong, or you want to change one, tell me.

## 3. Ask

Ask in this order, for each row that is anything but **Set**. Step 4 covers labels and protection. Ask one question, end your turn, and wait. Skip what the person has already answered. Start your next message by confirming the answer:

> **<Row>: <answer>.** <If you worked something out: what, and "Tell me if that's wrong.">

After "I suggest", you may add one sentence about this repo that bears on the choice, such as that a merge to `<main>` deploys.

**Where tickets live**

> **Where do your tickets live?**
> Agents pick up work there, and ask you questions there.
>
> - **GitHub Issues**
> - **Linear**
>
> I suggest **<choice>**, because <what you found>.

For Linear, take the team and project from what you found. Ask only when several fit or none does:

> **Which Linear team and project hold this repo's tickets?**
> Agents will only look there. I suggest **<team, and project if the team's work covers more than this repo>**.

**Who merges**

> **Who merges finished work?**
> Either way, the agent has its work reviewed by other agents and fixes what they find first.
>
> - **A person** on the project reviews and merges each pull request.
> - **GitHub** merges it once the required checks pass, without a person looking. <`<main>` already requires an approval:> This repo requires an approval, so each one would still wait for a person, unless you ask me to remove that rule.
>
> I suggest **a person** to start.
>
> <This repo can have rules:> I'll protect `<main>` to match the choice, and show the exact rules in the plan.

**Past sessions**

> **Where should past agent sessions be stored?**
> A session is one conversation with an agent. Storing them lets any agent on the project search for what never reached a ticket, such as why an idea was dropped.
>
> Choosing a tool records nothing by itself: each person decides whether to share theirs. Anyone with access can then read those prompts, commands and output. That may include secrets, and other projects on the same computer unless they're left out.
>
> - **[Langfuse](https://langfuse.com/docs)**: hosted by Langfuse, or run by the project. Doesn't hide secrets, and loses an agent's last reply if it's killed partway.
> - **[Phoenix](https://arize.com/docs/phoenix)**: run by the project. Hides most secrets, but slows each command by about a second.
> - **[agentsview](https://agentsview.io/docs/)**: uses a Postgres database, run by the project, that everyone can reach. Doesn't hide secrets.
> - **Another tool** that every agent on the project can search.
> - **None for now**: run setup again to add one later.
>
> I suggest **<the one the project already uses, otherwise Langfuse>**, because <it's already in use, or there's nothing for the project to run>.

After any choice but none, ask:

> **Is <tool> set up already? If so, where?**
>
> - <Langfuse:> **EU cloud**, `https://cloud.langfuse.com`
> - <Langfuse:> **US cloud**, `https://us.cloud.langfuse.com`
> - <All but agentsview:> **Another address**: tell me what it is<, and for Phoenix the one project that holds every repo's sessions>
> - <agentsview:> **Yes**: I don't need the database address, because it holds a password
> - **Not yet**: I'll finish the rest, and add this to the steps at the end
>
> If it's set up, tell me who gives people access too. <One person works on the repo:> I suggest **you**. Please don't paste passwords or keys.

## 4. Plan

The engineering skills need `issue-tracker.md`, `triage-labels.md` and `domain.md` in `docs/agents/`, and an `## Agent skills` section in `AGENTS.md` or `CLAUDE.md`. When any is missing, read `skills/engineering/setup-matt-pocock-skills/SKILL.md` in the folder that `claude plugin list --json` gives as the `installPath` of `mattpocock-skills`. Follow its "Explore" step now and its "Write" step in step 5, with the answers you have in place of its questions, and `AGENTS.md` when neither file exists. Put what it would write in your plan.

Agents claim a ticket by pushing a commit called `Claim <id>` to the branch `agent/<id>`, the id in lowercase. Each thing this setup would contradict, duplicate or lose gets a row in the plan's table, and so does every deletion and closed ticket:

| Look for | Recommend |
| --- | --- |
| Other rules, hooks or automation for claiming, branches or commits | This way for tickets agents work, the project's own for the rest. Delete what only served the old tracker |
| Rules about how people work, in a file you will replace | Keep them, unless they cannot apply in the new tracker. In `issue-tracker.md`, they go under a `## ` heading |
| Tickets open in both trackers | Close the old copy, with a link to the other |
| Tickets and specs only in the old tracker | Leave them, and say so at the end of `issue-tracker.md`, under `## Old tickets`. The `agent-backlog` command takes the tracker from the text above the first `## ` |
| Labels already used for the same job | Keep the team's names |
| Other branches and pull requests from earlier attempts at this setup | Delete or close them |

`<main>` needs these rules. Plan to add those it lacks:

- changes need a pull request
- checks must pass, when the project has any
- when several people can write to the repo and a person merges, an approval from someone other than the last person to push

Closing, deleting and protecting wait until the pull request has merged. The exception is when GitHub is to merge: then protect `<main>` before this pull request is ready to merge, because merging it turns automatic merging on.

Post this, and end your turn. Write nothing until the person agrees:

> **Here's what I'll do**
>
> **In the pull request:** <each file added, changed or deleted, and what for>
>
> **Labels to create now:** <names, or "none, they all exist">
>
> **Before the merge:** <GitHub is to merge: the line about protecting `<main>`, moved here>
>
> **After the merge:**
>
> - Protect `<main>`: <each rule to add, and what stays. Without it, who could push or merge what. For one person, why no approval is needed. Where approval is needed: "Agents push as the person running them, so someone else approves their work.">
> - <each ticket to close and branch to delete>
>
> **Staying as it is:** <what the person might expect to change, and why it won't, or leave this out>
>
> **Conflicts with this repo's existing setup:** <"none", or this table>
>
> | | Found | Why it matters | What I'd do |
> | --- | --- | --- | --- |
> | A | <...> | <...> | <...> |
>
> Reply **go** to approve it all, or name what to change, such as "go, but skip A" to leave what I found in A as it is today, or "go, but don't protect `<main>`".

When GitHub is to merge, and the project has no checks or cannot have rules, ask this before you post the plan. When the person turns the protection down in their reply to the plan, ask it then, post the lines of the plan that change, and wait for **go** again:

> **GitHub needs required checks to merge by itself.** Without them, it would merge as soon as an agent says the work is ready.
>
> - **Require only the checks**, and nothing else<, when the project has checks and can have rules>
> - **Have a person merge** instead
>
> I suggest **<requiring the checks, or a person when that is not possible>**.

## 5. Write

Do what the person approved, and only that:

- **Engineering skills**: write what was missing, as step 4 says.
- **Choices**: write `docs/agents/backlog.md` from [backlog.md](./backlog.md), with the one **Merging** line that applies, the merge method the repo uses, and the other lines only when they are true.
- **Linear**: replace `docs/agents/issue-tracker.md` with [issue-tracker-linear.md](./issue-tracker-linear.md), its `<PLACEHOLDERS>` filled in. Leave out the project line when there is no project, and **Old tickets** when nothing stays in GitHub Issues. Correct the tracker's summary in the `## Agent skills` section.
- **GitHub Issues**, when `issue-tracker.md` names another tracker: replace it with `issue-tracker-github.md` from the same folder as the `SKILL.md` in step 4, and correct the tracker's summary.
- **Labels**: put the team's own names in `docs/agents/triage-labels.md`, and create each label the tracker lacks.
- **Past sessions**, when the tool is running: follow [connect-past-sessions.md](./connect-past-sessions.md). When it is not, or there is none, delete any `docs/agents/past-sessions.md` and the `### Past sessions` section that points to it.
- **Conflicts**: do each row as agreed. Where the project's own rule stays, write beside it when it applies.

Commit, push, and open the pull request, calling the Skill tool with `mattpocock-skills:pr` for its body. List in it what the plan leaves for after the merge, so that a later session can finish it. Run `gh pr checks <number> --watch`, and fix failures until every check passes.

When GitHub is to merge, protect `<main>` now, as step 6 describes. If GitHub refuses, change **Merging** to a person in this pull request, and say so under **Done**.

For Linear, look that pull request up in Linear by its URL. When Linear has no record of it after a minute, its GitHub integration does not cover this repo.

## 6. Finish

Switch back to the branch the person was on, and post:

> **Setup is ready to review: <link>**
>
> **Done:** <one line for each choice, and for the labels created>
>
> **Still to do:**
>
> 1. Review and merge the pull request.
> 2. <Linear does not cover this repo:> Add this repo in Linear under **Settings > Integrations > GitHub**, or ask whoever runs your workspace to. Until then, merging won't close tickets.
> 3. <GitHub merges, and auto-merge is off:> Turn on **Allow auto-merge** in the repo's settings.
> 4. <Past sessions not set up yet:> Set up <tool>, then run `/agent-backlog:setup` again to connect it.
> 5. <Past sessions running:> Each person follows the last section of `docs/agents/past-sessions.md` to search, and to share their own sessions if they agree to. <The search I ran worked, or what stopped it.>
> 6. <Several people on the project:> Have everyone who will run agents install the plugin: `claude plugin install agent-backlog --marketplace Acusick1/agent-backlog`.
> 7. <Anything planned for after the merge:> Tell me when it's merged, and before any more tickets are labelled, so I can <those things>. If this session has closed, run `/agent-backlog:setup` again.
>
> **Then try it:** <No ticket is ready:> label a small ticket `<ready-for-agent>` and tell your agent to work it, by its number. <Some are:> tell your agent "work <id of the smallest ready ticket>". <All of them, by id> are already labelled, so agents can pick them up as soon as this is merged.

When the person says it has merged, check that it has, then do what the plan left for after the merge. Add protection as a new ruleset with `gh api`, changing existing ones only where the plan says so: only the rules that were missing, with the checks that ran on the pull request, and no required approvals unless approval was missing. Read the ruleset back, and turn off any approval setting GitHub added that the plan does not have. Then post:

> **All done.** <One line for each thing closed, deleted or protected, with every rule `<main>` now has.>

When GitHub refuses the protection, say so, and who can still push straight to `<main>`.
