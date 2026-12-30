## Search

Sessions are in the team's Langfuse at `<URL>`. These commands only read them, and need `curl` and `jq`. Put your words in the first line. Only whole words match, so list each form:

```bash
for w in "cache" "caching" "cached"; do for c in input output; do
  curl -sS --fail-with-body -u "$LANGFUSE_SEARCH_PUBLIC_KEY:$LANGFUSE_SEARCH_SECRET_KEY" -G <URL>/api/public/v2/observations -d limit=1000 --data-urlencode 'filter=[{"type":"string","column":"'$c'","operator":"matches","value":"'"$w"'"}]' |
    jq -r --arg w "$w" --arg c $c '(.data[] | [.startTime[:10], .sessionId, $w] | @tsv), (.meta.cursor // empty | "more for \($w) in \($c): \(.)")'
done; done | sort | uniq -c
```

For a line that says `more`, run that word and column again with `-d cursor=<the value>`.

## Read a session

```bash
curl -sS --fail-with-body -u "$LANGFUSE_SEARCH_PUBLIC_KEY:$LANGFUSE_SEARCH_SECRET_KEY" -G <URL>/api/public/v2/observations -d limit=1000 -d fields=core,io,metadata -d isRootObservation=true -d 'sessionId=<session id>' |
  jq -r '.data | sort_by(.startTime)[] | "\n\(.startTime) \(.metadata.project) \(.metadata.git_branch)\nPROMPT \(.input)\nREPLY \(.output)"'
```

For its commands and their results, replace `isRootObservation=true` with `type=TOOL`.

## Find who worked on a ticket

Search for the ticket id and its branch. A turn arrives once the agent finishes replying, so a session killed partway leaves nothing from its last turn.

## Search and record yours

1. Get a read-only key from <PERSON OR PLACE>, and set it as `LANGFUSE_SEARCH_PUBLIC_KEY` and `LANGFUSE_SEARCH_SECRET_KEY`. Under Langfuse's usual names it would replace the key that records.
2. To share your sessions, follow Langfuse's guide for [Claude Code](https://langfuse.com/integrations/developer-tools/claude-code) or [Codex](https://langfuse.com/integrations/developer-tools/codex). Set its keys only in the projects you want to share.
