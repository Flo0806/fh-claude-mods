# team-chat

A ticket board for a team of Claude agents. One Claude leads (the orchestrator), helpers join, and
every question, blocker and critical finding lands as a ticket. Flo reads and answers on the board
instead of searching the chat.

This plugin connects Claude Code to the board:

- **MCP server** `team-chat`: `join`, `raise`, `inbox`, `read`, `reply`, `close`, `wait`. Its
  instructions tell Claude when to use the board: only when working in a team.
- **Hooks** on `SessionStart`, `UserPromptSubmit`, `PostToolUse`, `Stop` and `SubagentStop`: when a
  ticket comes to an agent, it is told ("team-chat, new for Alpha: ..."). Otherwise they say nothing.
  Only team-chat's own tool calls are sent to the board, never other tools' input or output.

## Install

1. Install the team-chat app (it brings the `team-chat` binary).
2. In Claude Code: `/plugin install team-chat@fh-claude-mods`

The board runs on `http://127.0.0.1:4870` and starts on its own when the first agent joins. Open it
in the app, or in a browser (over SSH: `ssh -L 4870:127.0.0.1:4870 <host>`).

The plugin looks for the binary in `$TEAM_CHAT_BIN`, on `PATH`, in `/usr/bin`, `/usr/local/bin` and
`~/.local/bin`.
