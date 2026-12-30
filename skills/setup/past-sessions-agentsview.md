## Search

Sessions are in agentsview, a database the team shares. Separate other words for the topic with `|`:

```bash
agentsview session search --pg --include-one-shot --include-children --include-automated --limit 500 --regex '(?i)refund|webhook|chargeback'
```

Each result gives a session id, its project and a snippet. Add `--in messages` to leave out commands and their output. Keep the `--include` options, or some sessions are missed. A session that another one started shows up only if that one is shared too.

## Read a session

```bash
agentsview session messages --pg --limit 1000 <session id>
```

This shows commands without their output. Add `--json` to see the output, under each message's `tool_calls`.

## Find who worked on a ticket

Search for the ticket id, then read each session it finds.

## Search and record yours

1. [Install agentsview](https://agentsview.io/docs/), and ask <PERSON OR PLACE> for the team's database address.
2. Save the address as the [PostgreSQL sync guide](https://agentsview.io/docs/pg-sync/) describes. That is enough to search.
3. To share your sessions, follow the rest of the guide. **The first push shares every session already saved on your computer**, so first choose what to leave out: list the folders to share in `sync_include_cwd_prefixes` before agentsview first runs, or, if it has already run, the projects to leave out in `exclude_projects` under `[pg]`. Name those as search results show them: a `refund-bot` folder is `refund_bot`, and `refund-bot` would still be shared. Set `local_machine_name` to your name.
