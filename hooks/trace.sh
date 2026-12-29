#!/usr/bin/env bash
# Records the session, when the project has docs/agents/traces.json and this person has installed the recorder.
# Runs detached, so a slow or missing trace store never holds up the agent.
event=$(cat)
cd "$(git rev-parse --show-toplevel 2>/dev/null)" 2>/dev/null && [[ -f docs/agents/traces.json ]] && command -v otel-hook >/dev/null || exit 0
tool=claude; [[ -n $PLUGIN_ROOT ]] && tool=codex # only Codex sets PLUGIN_ROOT
IDE_OTEL_CONFIG=$PWD/docs/agents/traces.json nohup otel-hook --$tool <<< "$event" >/dev/null 2>&1 &
