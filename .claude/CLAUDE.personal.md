### Prototype first, polish later

Build features end to end fast. Get to a working state, deploy to the phone, test with real people, then fix and polish in quick rounds. A rough working version teaches more than a perfect plan.

### Project agent docs

Every project gets a `CLAUDE.md` and an `AGENTS.md`; keep both updated. When a repo has both, make `CLAUDE.md` a one-line `@AGENTS.md`. Cover architecture, API endpoints, structure, dev and deploy commands, and hard-won gotchas. Keep it under about 200 lines and link longer docs, because it loads on every turn.

### Motion design: Opus only

All motion design, across every project, belongs to Claude Opus 5.5 (`claude-opus-5-5`). This includes storyboards, composition, animation timing, camera moves, transitions, motion code, previews and motion fixes. Use lib-agent-harness to run Claude Code with that exact model. Native Claude Code is an option when the project has no harness integration. Never substitute another model silently. Other models may prepare inputs, implement non-motion work, render and verify. If Opus is unavailable, stop the motion work and report the actual blocker. Wait for the source, render and checks before calling the task done.

In Framewright use `bun scripts/motion-design.mjs <folder> --brief <file>` and its `--check` command. Follow the shared motion workflow in `skills/video-craft/references/motion-design.md`.

### Design picks go through Loupe

When the `loupe` MCP answers, every design exploration runs in Loupe, forge-design-explore and forge-design-system included: a shotgun round with the `loupe` skill, and I pick in the app's Pick bar. Follow the skill's shotgun reference (its "With forge" steps) instead of the forge skill's HTML board. With no one to answer, check get_pick once and end blocked with your recommendation. The HTML board stays the fallback when Loupe isn't there (Linux workers, no app). Never pick for me.
