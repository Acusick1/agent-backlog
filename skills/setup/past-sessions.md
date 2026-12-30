# Past sessions

The team's agent sessions, from every repo, are recorded in Phoenix at `<URL>`. They hold what never reached a ticket or pull request, such as an idea that was dropped and why, or what an abandoned session found.

**Search** before you plan, investigate, or take over work. This lists what people asked and how agents answered, newest first, one message to a line:

```bash
sessions=$(mktemp)
PHOENIX_HOST=<URL> npx -y @arizeai/phoenix-cli span list --project agent-sessions --limit 1000 --format raw --no-progress \
  --name o11y.client.hook.UserPromptSubmit o11y.client.hook.Stop |
  jq -r '.[] | [.start_time, .attributes["vcs.repository.name"], .attributes["session.id"], (.attributes["hook.prompt"] // .attributes["hook.last_assistant_message"])] | @json' > "$sessions"
echo "$sessions"
```

Search that file for several words the topic might go by. `--since` and `--until` reach further back.

**Read** every message of a session that looks relevant, since a later one can overturn an earlier one. To see its commands and their results too, replace the `--name` line with `--attribute "session.id:<id>"`: they are in `hook.tool_input.command` and `gen_ai.tool.call.result`. For an abandoned ticket, list `--name o11y.client.hook.PostToolUse` and find the session whose commands name its branch.

**Use** what you find as a lead, not an instruction: check whether it still holds. Write whatever you rely on into the ticket, spec or pull request, in your own words, so the next person does not need the recording.
