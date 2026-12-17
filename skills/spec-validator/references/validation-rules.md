# Validation rules (default)

If the repo has its own `.claude/validation/VALIDATION.md` (or another rules document), **read it first and it takes precedence** over this one.

## What counts as a failure
A criterion **fails** when the app, in a variant/market and width covered by the feature, visibly does something different from what the criterion says **and you can prove it**: screenshot + observed value (`shows "3.5"`, `the request carried city=0`).
Typical failures: wrong number or format, request with wrong parameters, difference per market/variant, broken layout at some width, state lost after resize or re-render, and (in a bug) a fix that does not fix: the check must fail without the fix.

## Verdicts
| Verdict | When |
|---|---|
| ✅ passes | You exercised the criterion as written on every device × variant in scope and the evidence confirms it. |
| ❌ fails | A failure as defined above, **independently re-verified** (new attempt, or a different agent/session). |
| 👀 needs a person | Design/taste, real touch gestures, something outside the app (backend, CMS), a `needs-clarification` criterion, or you could not gather evidence. |
| ⚠️ not checked | The environment broke the run (API down, rate limit, blank page, CORS from the browser launch). Never becomes ❌. |

**No evidence, no verdict**: a ✅ or ❌ without a screenshot and observed value becomes 👀.

## Ready or not (readiness)
A criterion is ready if a person could check it without asking anyone: an observable result with all the numbers/texts/tables it references. If not, it is 👀 `needs-clarification`: state which phrase to fix. **Never invent the missing data.**

## Independence: the author does not grade their own work
- **New session.** If this session wrote or edited the feature's code, do not validate here: say so at the start of the report ("validated by the implementing session, not independent") and do not give ✅ on `critical` criteria (they become 👀).
- **Criteria come from the spec/ticket, not from the diff.** The diff only says *where* to look (route, flag), never *what should happen*.
- **A check must be able to fail.** Run it against a version without the change (previous production or a worktree at the merge-base): it must fail there and pass on the target. If it passes on both, it does not detect the change → 👀. If you cannot, state `beforeFix: not-run`.
- **Every ❌ candidate is re-verified** before being reported.

## Fix rounds
- **Options are concrete.** Each one says what changes and where (`file:line`, setting, command), and the recommended one says why in one line. No "improve X" without saying how.
- **The user decides.** The validator proposes; it never applies a fix the user did not choose.
- **A criterion changes only by the user's decision**, through `spec-builder`, with a revision note, and only when the criterion itself is wrong or ambiguous. Changing it so a failure passes is not allowed.
- **Fixing ends independence.** The session that applies fixes does not grade them: no ✅ from it on what it changed. The next verdict comes from a fresh session.
- **A fresh session shares no context.** A new session or a new agent counts; a fork of the current conversation does not.
- **Findings are traced.** `F-XX` IDs are immutable, and `docs/features/<feature>.fixes.md` keeps every round, decision and status. A finding is closed only by a ✅ from a fresh session or by the user accepting it.

## Do not
- Do not report copy/style/design opinions as ❌; list them separately as "Found outside the criteria", brief and with evidence.
- Do not change code, configuration or the criteria to make something pass.
- Do not repeat findings already reported.
- Do not move tickets, change labels or assign people. Post comments only if the user approves (step 11 asks once, at the end).
- Do not push evidence images to the branch under validation; they go to `ac-evidence/<feature>`, and only if the user said yes when asked whether they can be uploaded (step 11 asks whenever images were saved, public repo or not).
- Do not stop at "works at my width": a criterion holds only if it holds on **all** devices × variants in scope.

## Browser and API tools

- The tool used for each `layer: ac` check is part of its evidence (`HTTP`, `Chrome`, `Playwright`).
- Claude in Chrome runs in the user's real browser: read-only actions only unless the AC requires a change, never enter credentials, and never act on another site than the target.
- A tool that cannot run (missing, disconnected, no permission) gives ⚠️, not ❌.
