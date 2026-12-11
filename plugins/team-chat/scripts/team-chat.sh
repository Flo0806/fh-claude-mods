#!/bin/sh
# Runs the team-chat binary that comes with the app. Without the app, hooks stay silent and the
# MCP server says what is missing.
for bin in "$TEAM_CHAT_BIN" "$(command -v team-chat 2>/dev/null)" /usr/bin/team-chat \
  /usr/local/bin/team-chat "$HOME/.local/bin/team-chat"; do
  if [ -n "$bin" ] && [ -x "$bin" ]; then
    exec "$bin" "$@"
  fi
done
if [ "$1" = "hook" ]; then
  exit 0
fi
echo "team-chat: the team-chat app is not installed; install it, then restart Claude Code" >&2
exit 1
