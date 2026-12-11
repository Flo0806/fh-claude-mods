# fh-claude-mods

A Claude Code plugin marketplace with small mods that change Claude Code's own interface.

## Mods

| Mod                            | What it does                                                                                              |
| ------------------------------ | --------------------------------------------------------------------------------------------------------- |
| [clausage](plugins/clausage)   | Usage and context progress bars above the prompt: 5-hour limit, 7-day limit, context window               |
| [clauinfo](plugins/clauinfo)   | Model and effort above the prompt, with a toast at start and on every change                              |
| [clauguard](plugins/clauguard) | Usage budget per run and a handoff before the context fills: wrap up, `/remember`, compact, carry on      |
| [clautodo](plugins/clautodo)   | Project todo list in `.todo/*.md`, progress shown under the prompt                                        |
| [flo-code](plugins/flo-code)   | Calm desktop look: tinted grays, a slowly flowing backdrop behind frosted glass, a clock above the prompt |
| [team-chat](plugins/team-chat) | Ticket board for a team of Claude agents; needs the team-chat app                                         |

## Install

In a Claude Code session, with `<mod>` one of the mods above:

```
/plugin install <mod> --marketplace Flo0806/fh-claude-mods
```

Answer `y` to add the marketplace, then pick a scope.

## Development

```bash
pnpm install
pnpm lint          # oxlint
pnpm fmt           # oxfmt
pnpm typecheck     # needs the mod loaded once, see below
claude plugin validate plugins/<mod>
claude plugin test plugins/<mod>
```

Run a mod straight from its folder with hot reload:

```bash
claude --plugin-dir plugins/<mod>
```

The first load writes the API types to `plugins/<mod>/.claude-plugin/types/` (git-ignored), which the editor and `pnpm typecheck` read.

### Adding a mod

1. Create `plugins/<mod>/` with `.claude-plugin/plugin.json`, `hooks/hooks.json` and `hooks/register.tsx`
2. Copy `tsconfig.json` from an existing mod
3. Add an entry to `.claude-plugin/marketplace.json`
