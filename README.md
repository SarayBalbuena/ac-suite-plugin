# ac-suite

A Claude Code plugin to build and validate Acceptance Criteria per feature.

- **`spec-builder`** (automatic): creates/updates `docs/features/<feature>.md`: Gherkin, `AC-XX` IDs, `layer` (`ac`/`regression`/`manual`), `critical`, scope (route, variants, devices). If there is a ticket, its criteria are copied verbatim.
- **`spec-validator`** (`/ac-suite:spec-validator [feature] [url]`): validates with evidence and a verdict per AC (✅ ❌ 👀 ⚠️), following independence rules. Only checks `[x]` for what was verified.
- **Fix rounds**: when the validator finds something to fix, it asks you one question per finding, with 2–4 concrete options and the recommended one first. It applies what you choose, records each round in `docs/features/<feature>.fixes.md`, and re-validates in a fresh session (a new agent with no shared context, or a new session you open). It repeats until no ❌ remains, you stop it, or 3 rounds pass.
- **Tool per criterion**: API-only checks use HTTP requests; checks that need your login use Claude in Chrome (your browser and sessions, no passwords typed); checks without login, across viewports or repeatable use Playwright (MCP plugin or a disposable `@playwright/test` script). A missing tool gives ⚠️, never ❌. Optional: `claude plugin install playwright@claude-plugins-official`.
- **Publish the results**: at the end, the validator asks whether to post them. The default is a comment on the branch's GitHub PR (updated in place on later runs), with the AC table, % ✅, pending items and the rounds. If screenshots were taken, it also asks whether they can be uploaded (public repo or not, quoting any rule of the repo about screenshots); they go to an `ac-evidence/<feature>` branch, never to the PR branch. Nothing is posted without your answer.
- Unchecked ACs are normal: there is no hook that blocks commits.
- If the repo has `.claude/validation/VALIDATION.md`, the validator reads it first and it takes precedence over the default rules (`skills/spec-validator/references/validation-rules.md`).

## Installation (user)

```bash
claude plugin marketplace add /path/to/ac-suite-plugin   # or  your-username/ac-suite-plugin
claude plugin install ac-suite@ac-suite-marketplace --scope user
```

## Automatic activation

Add to `~/.claude/CLAUDE.md`:

```markdown
Whenever you implement or modify a feature, invoke the `ac-suite:spec-builder` skill to keep `docs/features/<feature>.md` up to date.
```

Validate in a **new session** (not the one that wrote the code). The session that applies fixes never grades them: re-validation always runs in a fresh one.
