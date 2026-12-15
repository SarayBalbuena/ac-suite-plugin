# ac-suite

A Claude Code plugin to build and validate Acceptance Criteria per feature.

- **`spec-builder`** (automatic): creates/updates `docs/features/<feature>.md`: Gherkin, `AC-XX` IDs, `layer` (`ac`/`regression`/`manual`), `critical`, scope (route, variants, devices). If there is a ticket, its criteria are copied verbatim.
- **`spec-validator`** (`/ac-suite:spec-validator [feature] [url]`): validates with evidence and a verdict per AC (✅ ❌ 👀 ⚠️), following independence rules. Only checks `[x]` for what was verified.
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

Validate in a **new session** (not the one that wrote the code).
