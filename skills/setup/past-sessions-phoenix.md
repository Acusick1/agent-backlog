## Search

Sessions are in the team's own Phoenix at `<URL>`, project `<PROJECT>`. These commands only read them, and need `curl` and `jq`. Each returns the newest 1000 entries: when you get that many, add `--data-urlencode 'end_time=<oldest time you have>'` for the ones before.

This saves every prompt and final reply, newest first, one to a line:

```bash
sessions=$(mktemp)
curl -sS --fail-with-body -H "Authorization: Bearer $PHOENIX_API_KEY" -G <URL>/v1/projects/<PROJECT>/spans -d limit=1000 \
  -d name=o11y.client.hook.UserPromptSubmit -d name=o11y.client.hook.Stop |
  jq -r '.data[] | [.start_time, .attributes["vcs.repository.name"], .attributes["session.id"], (.attributes["hook.prompt"] // .attributes["hook.last_assistant_message"])] | @json' > "$sessions"
wc -l "$sessions"
```

Search it with `grep -iE 'word|other word'`.

## Read a session

This prints a session's prompts, replies, commands and results in order:

```bash
curl -sS --fail-with-body -H "Authorization: Bearer $PHOENIX_API_KEY" -G <URL>/v1/projects/<PROJECT>/spans -d limit=1000 \
  -d 'attribute=session.id:<session id>' -d name=o11y.client.hook.UserPromptSubmit -d name=o11y.client.hook.MessageDisplay \
  -d name=o11y.client.hook.PreToolUse -d name=o11y.client.hook.PostToolUse -d name=o11y.client.hook.Stop |
  jq -r '.data | sort_by(.start_time)[] | [.start_time, (.name | ltrimstr("o11y.client.hook.")), (.attributes | .["hook.prompt"] // .["hook.delta"] // .["hook.last_assistant_message"] // .["gen_ai.tool.call.result"] // .["gen_ai.tool.call.arguments"])] | @json'
```

## Find who worked on a ticket

Search the saved file for the ticket id. If no prompt names it, save the commands, and search them with `grep -wF '<branch>'`:

```bash
ticket_commands=$(mktemp)
curl -sS --fail-with-body -H "Authorization: Bearer $PHOENIX_API_KEY" -G <URL>/v1/projects/<PROJECT>/spans -d limit=1000 -d name=o11y.client.hook.PreToolUse |
  jq -r '.data[] | [.start_time, .attributes["session.id"], .attributes["gen_ai.tool.call.arguments"]] | @json' > "$ticket_commands"
wc -l "$ticket_commands"
```

## Search and record yours

1. If Phoenix has sign-in on, get a key from <PERSON OR PLACE> and set it as `PHOENIX_API_KEY`. That is enough to search.
2. To share your sessions, install [opentelemetry-hooks](https://github.com/o11y-dev/opentelemetry-hooks). It records every project on your computer, unless you set it up inside each project you want to share. Searching depends on these settings. With sign-in on, add `"OTEL_EXPORTER_OTLP_HEADERS": {"Authorization": "Bearer <key>"}`, with a key that can write:

```json
{
  "OTEL_EXPORTER_OTLP_ENDPOINT": "<URL>/v1/traces",
  "OTEL_EXPORTER_OTLP_PROTOCOL": "http/protobuf",
  "OTEL_EXPORTER_OTLP_TIMEOUT": "1",
  "OTEL_RESOURCE_ATTRIBUTES": "openinference.project.name=<PROJECT>",
  "batch": { "on_stop": false },
  "capture": { "mode": "full", "mask": true }
}
```
