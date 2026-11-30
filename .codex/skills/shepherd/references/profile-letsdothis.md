# Profile: Let's Do This monorepo (`stampedeapp/*`)

Loaded by shepherd when the remote owner is `stampedeapp`. Work rules for this org
(PR body, Slack announce) live in `CLAUDE.work.md` on Claude and the work section of
`AGENTS.md` on Codex.

## Packages

Turbo filters use the `package.json` name: `services/graphql`→`graph-q-l`,
`services/booking`→`booking-service`, `services/event`→`event-service`,
`services/user`→`user-service`, `services/integration`→`integration-service`,
`apps/web`→`@letsdothis/web`, `apps/gateway`→`gateway`.

## Preflight commands

- Codegen: `.graphql` changed → root `yarn gen`. Other generated inputs (protobuf) →
  `yarn turbo run gen --filter=<package-name>`. `Generation Check` catches a skip.
- Format, lint, typecheck:
  ```bash
  yarn turbo run lint:fix --filter=<package-name>
  yarn turbo run lint typecheck --filter=<package-name> --only
  ```
- Tests: `yarn turbo run test --filter=<package-name> --only`. Never unfiltered
  `yarn test`.

## Post-raise: request Lizard and announce

Fire this as soon as the PR URL exists, without asking. Ask Glade's Lizard to review
it now through the Glade MCP's `operate` tool:

- `action`: `execute`, `command`: `request-review`
- `options`: `{ "url": "$PR_URL", "expectedHead": "<full head SHA>" }`
- `reason`: `Shepherd raised this PR`; `requestId`: `<repo>-<PR number>-<short SHA>-<try>`

A repeated `requestId` replays the old answer, so bump `<try>` to retry. The reply's
`result.status` says `started`, `reused` or `deferred`. Only `started` and `reused` mean
Lizard has it. Request again the same way after every push that answers a review.
Don't start a local lizard run on top of it.

If the Glade MCP isn't connected, the call errors or the reply is `deferred`: note it
in the report and carry on. Then announce in Slack per the work rules.

## CI checks

| Check | Treat as |
|---|---|
| `Fast Format & Hygiene Checks`, `Lint (Scoped)`, `Code Quality` | Deterministic — fix. Shouldn't fail if phase 1 ran |
| `Typecheck (Scoped)`, `Build (Scoped, Non-web)`, `Generation Check` | Build — fix. `Generation Check` means you skipped `yarn gen` |
| `Unit Tests`, `System Tests`, `Smoke Tests`, `AI evals` | Test — root-cause it, 3 attempts max |
| `Resolve Approval & Scope`, `Report Required Tests` | Not yours — gated on a human. Check the latest run; older runs stay red forever |
| `Mongo Unique Index Data Preflight`, `Configuration Validation` | Read the log — usually a real data or config problem |

## Other

- Ready, not draft: Matt overrode the repo's draft rule for his own PRs. Don't
  re-litigate it.
- New files and directories need `.github/CODEOWNERS` coverage.
- No Graphite; stacks are GitHub-native.
