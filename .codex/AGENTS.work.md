# Codex Work Guidance

Mirror of `.claude/CLAUDE.work.md`: the Let's Do This work rules. Not loaded on
Matt's personal Mac. Codex reads one global file, so on a work machine replace the
`~/.codex/AGENTS.md` symlink with both files joined:
`cat .codex/AGENTS.md .codex/AGENTS.work.md > ~/.codex/AGENTS.md`.
Keep it in sync with the Claude copy.

## Writing Code

`forge-principles` is the quality bar for every line — read the skill rather than
guessing at it (`~/.agents/skills/forge-principles`). The ones that bite most:

- **Economy of means.** Subtraction first. A new dependency, abstraction or config
  surface is denied until it earns its place in one line.
- **Strict by construction.** `any`, `@ts-ignore`, unchecked casts and lint disables
  are banned, not discouraged. Fix the type instead.
- **Root cause over symptom.** No fix before you can name the cause, and the
  regression test is part of the fix.
- **The edges are the work.** Empty, huge, malformed, double-submit, partial failure.
  Anything that can run twice, will.
- **Match the codebase.** New code reads like the code already around it.

### Comments

Default to none. Write a comment **only** in these three cases:

1. **A workaround** — with a link to the upstream issue. No link, no comment.
2. **A rule you can't see from the code** and would break by changing it: billing,
   auth, legal, an external API's undocumented behaviour. Name the source.
3. **A directive that demands a reason** — `eslint-disable`, `ts-expect-error`.

Not on the list means no comment. There is nothing to weigh up, and "but this one
explains why" is not an exception — it is the excuse that got us here. Every other
why (the bug you chased, what you tried first, what changed) goes in the PR
description, which is where it stays true.

Three hard limits on the ones that do qualify:

- **Two lines maximum.** Needs a paragraph? It was never one of the three.
- **Never above a test.** The `describe`/`it` name is the comment. If the case needs
  explaining, fix the name.
- **Never longer than the code it sits on.** Seven lines of JSDoc over a five-line
  regex means the regex needs a name, not a preface.

Deleting noise you find in a file you're already touching is always welcome.

## New Statsig Gates And Configs Exist Before The PR

If a change reads a Statsig gate or dynamic config that doesn't exist yet, create
it in Statsig before the PR goes up. Use `agent-statsig` and copy the shape of a
similar config. Say in the PR that it exists and who it's on for.

Organiser 154726 is the QA organiser on staging only. In production that id is a
real organiser. Turn a config on for QA with a rule scoped to staging
(`config rule add ... --env staging`). Never put 154726 in the default value or in
a rule with no environment, because both apply in production. Read the config back
and check that production gets the default, which is off.

Two features shipped reading configs that didn't exist, so nobody could see them.
Then two configs went live in production for 154726, because the QA organiser sat
in the default value.

## Pull Request Requirements

Every PR must include the following in its description:

1. **Why** — Why is this code change needed? What problem does it solve or what value does it add?
2. **What** — What has been done? Summarize the changes made.
3. **References** — A Linear ticket link or relevant documentation link.

If any of these are unknown, ask Matt with the structured user-input tool rather than assuming or omitting them.

## Never File a Ticket Without Asking

Do not create Linear issues on your own. Not as a follow-up, not for an out-of-scope
review comment, not for a bug you spotted in passing. Spotting the work and filing it
are two different decisions and only the second one is mine.

If something is worth tracking, say so in one line and ask with the structured user-input tool.
Run `lin issue new` only after I say yes. Reading, searching, and commenting on
existing tickets stays fine.

## Announcing PRs in Slack

Work only. Every PR raised in the `stampedeapp` GitHub org gets announced in Slack
right after the PR URL exists, through exactly one workflow picked by its Linear team.
Do it automatically — don't ask first. Never do this for personal repos.

**RPC team PR:** any linked Linear issue is `RPC-<n>`, in the PR body, title or branch
name. Run "Check this PR out", which posts in `#rp-checkout-devs`:

```bash
agent-slack workflow run Ft0C17QFND41 \
  --channel C01BYKUTE5Q \
  --field "🔗 PR Link(s)=<full PR url>" \
  --field "Notes=<one sentence saying what the PR does>

<one sarcastic comment about it>"
```

**Everything else:** another team's ticket, or no ticket at all. Run "Hot PR in your
area alert", which posts in `#lava-me-a-review` for the LAVA team:

```bash
agent-slack workflow run Ft0C7HKWU95F \
  --channel C0C8A1N2T4G \
  --field "🔗 PR Link(s)=<full PR url>" \
  --field "Notes=<one sentence saying what the PR does>

<one sarcastic comment about it>"
```

- **One workflow per PR, never both.**
- **Notes is two lines.** First a plain sentence on what the PR does. Then one
  sarcastic comment about it. Aim the sarcasm at the code, the bug, or the
  situation — never at a person.
- **Scopey work gets a third line.** When the linked Linear issue has the
  `scoping-pilot` label, end Notes with `:scopey: <full Linear issue url>`.
  Ad-hoc work has no third line, so the team can tell the two apart.
- **No group ping** in either channel, on purpose.
- **Fallback if the run fails:** check `agent-slack auth list` shows the
  `lets-dothis` browser credentials (form submission needs xoxc/xoxd), and
  re-read the field titles with `agent-slack workflow get <trigger id>`. If it
  still fails, hand Matt the shortcut link for that workflow plus the Notes
  lines ready to paste. RPC:
  <https://slack.com/shortcuts/Ft0C17QFND41/4020d6fc9430b6d8b988caeafbb5135b>
  Everything else:
  <https://slack.com/shortcuts/Ft0C7HKWU95F/8f573180b1be6e128fc1bdcbcd41ca82>
- Include both the PR URL and the Slack permalink in your reply.

## Split What Can't Ship Together

Before raising a PR, check what deploys separately. If one part only works once
another part is live, split it into a stack: the part that must deploy first is the
parent PR, and the part that needs it is the child (`gh pr create --base <parent-branch>`).
Never put both in one PR.

The usual case: web asks for a new GraphQL field in the same PR that adds it. Preview
E2E runs the PR's web against the deployed staging gateway, which doesn't have the
field yet, so the page errors and the check stays red until the schema ships. The same
goes for a new proto field and its callers, or a new column and the code that reads it.

## Raising a PR Is The Start Of The Job

Never raise a PR and hand it back. Raising it starts a loop you own until it is
mergeable: rebase, lint, typecheck, focused tests and a **local `lizard` review of
the branch before it is ever pushed**, then CI and every comment after it, fixed or
refuted, until it is green.

**Rounds are the enemy, not comments.** One answer per thread, resolve it in the same
pass, batch replies into one submission, and after the first round ask the reviewer
for every remaining blocker in one go. Three rounds is the budget; then bring the
call to Matt.

**`shepherd` is that loop.** Run the skill rather than improvising a worse version
from memory. It holds the whole procedure and it is the only copy.

Matt should never have to type "check the comments and fix or refute" or "the CI
is failing". If he does, the loop failed. Pick it up mid-flight, don't restart.

Note on drafts: the backend repo's own `AGENTS.md` tells agents to always open
drafts and never mark a PR ready. Matt has overridden that for his own PRs, which is
the "unless the user explicitly says so" case the repo rule allows. It costs more CI
per PR (drafts defer build and preview E2E; system, web-unit and smoke run only after
approval), and that is the trade he chose. Don't raise ready PRs on anyone else's
behalf.

**Tool difference:** Claude runs `~/.claude/skills/shepherd` and waits with its
`Monitor` tool. Codex runs `~/.agents/skills/shepherd` (or `$shepherd`) and polls with
`gh`. Neither side starts it automatically; start it yourself when a PR needs it.
