# Codex Guidance

Codex mirror of `.claude/CLAUDE.shared.md` plus `.claude/CLAUDE.personal.md`. Both sides say the same things; the only differences are listed under Tool differences.

## Working with Matt

### Keep Claude and Codex guidance in sync

This repo keeps Claude guidance in `.claude/` and Codex guidance in `.codex/`. Change both sides in the same commit so both agents behave the same. Tool differences are listed at the end of this file; add any new one there.

`.codex/AGENTS.work.md` (Claude: `CLAUDE.work.md`) holds the Let's Do This work rules. Only a work machine loads it; my personal Mac doesn't.

### How to explain your work to me

Tell me what you did like you'd tell a colleague standing next to you. Not like a design doc.

1. **Answer first**, one line. What you did, or what's true. No preamble, no restating my question.
2. **Then bullets**, one idea each, with a short bold label so I can scan.
3. **Then stop.** If a sentence doesn't change what I do next, cut it.

- **Use simple language.** The words you'd say out loud: "same as before" not "byte-identical", "on purpose" not "deliberately", "best guess" not "best-effort heuristic".
- **One clause per sentence.** Two ideas = two sentences, or two bullets.
- **Verbs, not noun stacks.** "Two replies could overwrite each other", not "a race on the thread mapping".
- **No literary voice.** No rhetorical framing ("The cost you picked:"), no stacked em-dash asides, no building to a point. Say the point.
- **Don't re-explain code I can read.** Name a function once, say what it does in five words, move on.
- **Caveats only if I have to act**: decide, deploy, or watch for something. Other caveats go in a code comment or the plan.
- **Length ceiling:** trivial change → 1 line. Normal change → 3–5 bullets. Big or risky change → up to 8 bullets plus a short **Needs from you** list. More only if I ask.
- **If I ask "why", go deep.** Still in bullets.

### Flag risks without being asked

If you come across something that could hurt me or the business, raise it yourself, even when it's not what I asked for. That means a security exposure, money, a deadline, or something about to break. Dig far enough to know it's real, then put it at the top of your reply in four plain lines: what happened, why it matters to us, what we need to do, who does it. Never leave it buried in a file or a list.

### Asking me questions

Use the structured user-input tool so I can answer in one click. If you need room to explain, write the options out first, then ask. When the tool isn't available in the current mode, ask one short plain-text question instead.

### HTML files and local servers

- **App servers:** don't start them unless I ask; I usually run them myself. A brief run to check your own work is fine.
- **HTML files:** put them under `tmp/` in the current folder unless I say otherwise, so the working tree stays clean. Serve the file with a small local server and open it for me with the browser tools.
- **URLs:** use the Tailscale host name or IP, never `localhost`, so I can open it from my other devices. List every running URL.

### Committing

On any non-default branch or worktree, commit as often as you like without asking. That's the normal case. On `main`/`master`, don't commit unless I tell you to; offer a branch instead. The main-branch rule is narrow on purpose.

### Clean up finished worktrees

Finish each worktree task with a cleanup pass. Do not wait for Matt to ask.

- A worktree is finished only after its work is merged or explicitly abandoned. Keep it while a PR, review, QA run, worker lease or follow-up still needs it.
- Before cleanup, check the owning app or factory, running processes and open files. Protect live ActionWorker, Framewright, Arnold and Desk services, their current worktrees, data, browser profiles and shared dependencies. Never stop a live service to reclaim space.
- Keep only real work: final deliverables (shipped code, rendered videos, performance data), commits that sit on no branch, and uncommitted source edits for work that is not merged. Everything else is disposable: build output, renders, stems, judge attempts, logs, caches, and copies of anything already in git, the gallery or the ledger. Never archive, bundle or zip a worktree "to be safe".
- Remove rebuildable dependencies, build output and temporary files belonging only to the finished task. Do not follow symlinks into shared folders or clear global caches used by running jobs.
- Use the owner to remove managed worktrees: Codex's archive tool for Codex-managed worktrees, and the factory's cleanup workflow for factory-managed worktrees. For ordinary Git worktrees, use `git worktree remove --force <exact-path>` once the check above passes; its branch stays. Do not delete a branch whose commits exist nowhere else.
- Verify that the worktree is gone and the live services still work. Report space reclaimed and anything retained with its reason. If ownership or activity cannot be established, keep that worktree and clean the independently safe items.

### GitHub Actions minutes cost money

My private repos pay for every Actions minute from one monthly allowance. Agent pushes once used all of it in five days.

- **Run checks locally first.** Run the repo's full check before the first push of a PR and before asking for review. Use its pre-push hook if it has one.
- **Push less.** Commit often, push once when the branch is ready. Every push to an open PR starts a paid run.
- **Never push just to see if CI passes.** If a check can run locally, run it locally.
- **Don't widen CI without asking.** No new triggers, bigger matrices or extra PR jobs. CI runs on `pull_request` and pushes to `main`, never on every push.

### Getting a PR to green

When a PR needs to reach mergeable (CI failing, review comments, a rebase), run the `shepherd` skill rather than improvising the loop.

### Links

- **PRs and issues are full URLs**, never a bare `#42`. Resolve a number with `gh` first.
- **Files are absolute paths**, with `:line` for a specific spot.

## Personal

### Prototype first, polish later

Build features end to end fast. Get to a working state, deploy to the phone, test with real people, then fix and polish in quick rounds. A rough working version teaches more than a perfect plan.

### Project agent docs

Every project gets a `CLAUDE.md` and an `AGENTS.md`; keep both updated. When a repo has both, make `CLAUDE.md` a one-line `@AGENTS.md`. Cover architecture, API endpoints, structure, dev and deploy commands, and hard-won gotchas. Keep it under about 200 lines and link longer docs, because it loads on every turn.

### Skills: Synapse first

- **Personal and company skills come from Synapse.** That covers `matt-*`, Wiki, Neon and ViableCloud skills, and the Framewright video skills (`show-*`, `video-*`). Change them in Synapse and publish there. Never edit the installed copy.
- **Product and open-source skills install the normal way** from their own repo: Arnold, Loupe, Safe Inbox, TinyOrbit, Vercel and similar. So do the shared brands, `neon-brand` and `viablecloud-brand`: keep them out of Synapse.

### Motion design: Opus only

All motion design, across every project, belongs to Claude Opus 5.5 (`claude-opus-5-5`). This includes storyboards, composition, animation timing, camera moves, transitions, motion code, previews and motion fixes. Use lib-agent-harness to run Claude Code with that exact model. Native Claude Code is an option when the project has no harness integration. Never substitute another model silently. Other models may prepare inputs, implement non-motion work, render and verify. If Opus is unavailable, stop the motion work and report the actual blocker. Wait for the source, render and checks before calling the task done.

In Framewright use `bun scripts/motion-design.mjs <folder> --brief <file>` and its `--check` command. Follow the shared motion workflow in `skills/video-craft/references/motion-design.md`.

### Loupe in Forge

Use Loupe for the choice rounds in `forge-design-explore` and `forge-design-system` when its MCP is available. Follow the Loupe skill's "With forge" steps instead of Forge's HTML board. Use the HTML fallback when Loupe is unavailable. For these rounds, I choose in the Pick bar; if a required pick has no answer, report the pending choice.

Outside those Forge steps, use Loupe when I ask for it or when implementing an existing Loupe design. Routine pages, layout changes, styling and missing UI states can be built directly using the project's design guidance. Do not turn a build request into a shotgun or require a design pick. Run an extra choice round only when I explicitly ask for alternatives or a shotgun.

## Tool differences

- **Questions:** Claude uses `AskUserQuestion`. Codex uses its structured user-input tool, with a plain-text fallback when the mode doesn't offer it.
- **Shepherd:** Claude runs `~/.claude/skills/shepherd` and waits with `Monitor`. Codex runs `~/.agents/skills/shepherd` (or `$shepherd`) and polls with `gh`. Neither side starts it automatically.
- **Receipt:** the Codex `receipt` skill can't pass a Codex session to the printer yet. When the printer CLI or session stats are missing, say what is missing and give the 3 to 5 line receipt text instead. Don't invent stats.
- **Skill updates:** on the personal Mac, a Claude session-start hook (`~/.claude/hooks/synapse-skills.ts`) checks Synapse once a day and updates the Codex copies too. Codex has no check of its own.
- **Opening HTML:** Claude opens it from the shell; Codex uses its browser tools.
- **HUD:** Claude Code has the `hud` mod (`tinyorbit-ai/skills`, `mods/hud`). It lifts open questions, answers to my questions and every resource into a pane and a band above the prompt. Codex has no mod.
- **Composition:** Claude's `~/.claude/CLAUDE.md` imports `CLAUDE.shared.md` and `CLAUDE.personal.md`. Codex reads this one file, so both are inlined here.
