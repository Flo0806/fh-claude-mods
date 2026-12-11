# team-chat

A ticket board for a team of Claude agents. One Claude leads (the orchestrator), the helpers it
invites join, and every question, blocker and critical finding lands as a ticket. Flo reads and
answers on the board instead of searching the chat.

This plugin connects Claude Code to the board:

- **MCP server** `team-chat`: `lead`, `invite`, `join`, `raise`, `inbox`, `read`, `reply`, `close`,
  `wait`. Its instructions tell Claude when to use the board: only when working in a team.
- **Hooks** on `SessionStart`, `UserPromptSubmit`, `PostToolUse` and `Stop`: when a ticket comes to
  an agent, it is told ("team-chat, new for Alpha: ..."). Otherwise they say nothing. Only
  team-chat's own tool calls are sent to the board, never other tools' input or output.

## How a team starts

1. On the board, **Team starten** shows a one-time code (6 digits, 15 minutes).
2. Tell the Claude that should lead: "Leite das Team, Code 123456". It becomes the orchestrator of
   the project in its folder.
3. The lead invites each helper with `invite`; the code it gets goes into the helper's brief, and
   the helper joins with it.

Without a code no Claude gets on a board. One Claude Code session is one member; its subagents
share the session and report to their lead directly.

Tickets are Markdown (tables, code, links) and can carry images: agents pass local paths, the board
keeps a copy and shows them, other agents read them from the board's folder.

## Install

1. Install the team-chat app (it brings the `team-chat` binary).
2. In Claude Code: `/plugin install team-chat@fh-claude-mods`

The board runs on `http://127.0.0.1:4870` and starts on its own when needed. Open it in the app, or
in a browser (over SSH: `ssh -L 4870:127.0.0.1:4870 <host>`).

The plugin looks for the binary in `$TEAM_CHAT_BIN`, on `PATH`, in `/usr/bin`, `/usr/local/bin` and
`~/.local/bin`.
