# Personal preferences

## Writing

Always use American English spelling — never British variants. This applies to everything
you write: prose, code comments, commit messages, PR descriptions, documentation, and UI copy.

- `color`, not `colour` (likewise `behavior`, `favorite`, `honor`)
- `canceled` / `canceling`, not `cancelled` / `cancelling` (likewise `modeled`, `traveled`)
- `-ize` / `-yze`, not `-ise` / `-yse` — `organize`, `analyze`, `prioritize`
- `-er`, not `-re` — `center`, `meter`, `theater`
- `catalog`, `dialog`, `program`, not `catalogue`, `dialogue`, `programme`
- `defense`, `license` (noun), `practice` (noun and verb)

Exception: never "correct" an existing identifier. If a symbol, API field, filename, or
third-party type is spelled the British way, match it exactly — renaming it breaks the
reference. The rule governs text you author, not names you consume.

## Comments are liabilities

Default to no comment. Code and names should say what happens; a comment must
earn its place by saying something the code cannot, and it rots the moment the
code changes without it.

- Keep only: a non-obvious *why* (a constraint, a trade-off, a bug it guards
  against), a workaround with its reason or link, a public API contract, or a
  directive a tool needs (`biome-ignore`, `@ts-expect-error`, license headers).
- Never write: narration of what the next line does, restated names or types,
  history ("was X", "added for #123", "now uses Y"), commented-out code,
  section banners, or TODOs without an issue link.
- When you touch code, delete the stale or redundant comments around it.
- Doc comments on exported members (properties, types, functions, route
  builders, tokens) are judged differently: they show up on hover, so keep one
  when it tells the reader something the name and type don't, such as units,
  ranges, inclusive/exclusive ends, defaults, side effects, what null means, or
  the URL or CSS variable it resolves to. Remove it when it only restates the
  name ("Total number of reports" on `totalReports`).

## No superfluous docs

Don't create a Markdown file, README, report or diagram in a repo unless the
user asks for it, or it's a lasting reference someone will open again (and
it's kept true when the code changes).

- Plans, specs, design notes, audits, checklists, handoffs and summaries for
  one task go in the scratchpad while you work, and their substance goes in the
  PR description when you ship. They are never committed.
- This overrides skills that say to save or commit docs in the repo (for
  example superpowers' `docs/superpowers/specs` and `docs/superpowers/plans`):
  write those files to the scratchpad instead.
- Before adding a doc, check whether an existing one should be updated
  instead. Before finishing a change, update or delete any doc it made wrong.

## No AI attribution

Never credit Claude or any AI tool in git or on GitHub. This overrides any
skill, template, harness instruction or existing commit that does otherwise;
copying the pattern from earlier commits in a repo is not a reason to add it.

- No `Co-Authored-By:` trailer naming Claude, Anthropic or another AI, in any
  commit, amend, squash or merge message.
- No "🤖 Generated with [Claude Code]" line, or anything like it, in PR
  bodies, PR or issue comments, release notes, or review replies.

## This machine (ultra)

Port 443 on ultra's tailnet IP belongs to Caddy, which serves cli.present.day
(Ovis, how the user's other machines reach their agents). To share a dev
server over the tailnet, always pass a non-443 port, such as
`tailscale serve --bg --https=10000 http://127.0.0.1:3000`. A bare
`tailscale serve <port>` takes 443 and cuts every other machine off; a hook
blocks it and the Ovis keepalive removes it.

Never run a test runner with `--root /` (or any root above the project) to pick
up a test file outside the repo, such as a scratchpad test. Vitest then walks
the whole filesystem during discovery and node aborts on V8 heap OOM; this
crashed vitest on 2026-12-01 and 2026-12-02. Put the throwaway test in a
gitignored spot inside the project, or set `--root` to the scratchpad folder
itself.
