### Prototype first, polish later

Build features end to end fast. Get to a working state, deploy to the phone, test with real people, then fix and polish in quick rounds. A rough working version teaches more than a perfect plan.

### Project agent docs

Every project gets a `CLAUDE.md` and an `AGENTS.md`; keep both updated. When a repo has both, make `CLAUDE.md` a one-line `@AGENTS.md`. Cover architecture, API endpoints, structure, dev and deploy commands, and hard-won gotchas. Keep it under about 200 lines and link longer docs, because it loads on every turn.

### Skills: Synapse first

- **Personal and company skills come from Synapse.** That covers `matt-*`, Wiki, Neon and ViableCloud skills, and the Framewright video skills (`show-*`, `video-*`). Change them in Synapse and publish there. Never edit the installed copy.
- **Product and open-source skills install the normal way** from their own repo: Arnold, Loupe, Safe Inbox, TinyOrbit, Vercel and similar. So do the shared brands, `neon-brand` and `viablecloud-brand`: keep them out of Synapse.

### Loupe in Forge

Use Loupe for the choice rounds in `forge-design-explore` and `forge-design-system` when its MCP is available. Follow the Loupe skill's "With forge" steps instead of Forge's HTML board. Use the HTML fallback when Loupe is unavailable. For these rounds, I choose in the Pick bar; if a required pick has no answer, report the pending choice.

Outside those Forge steps, use Loupe when I ask for it or when implementing an existing Loupe design. Routine pages, layout changes, styling and missing UI states can be built directly using the project's design guidance. Do not turn a build request into a shotgun or require a design pick. Run an extra choice round only when I explicitly ask for alternatives or a shotgun.
