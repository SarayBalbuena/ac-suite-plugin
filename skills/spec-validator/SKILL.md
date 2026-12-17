---
name: spec-validator
description: Validates a feature against its acceptance criteria in docs/features/ with evidence (screenshots and observed values) and a verdict per criterion (✅ ❌ 👀 ⚠️). When something needs fixing, asks the user with options and a recommendation, applies the chosen fixes and re-validates in a fresh session, round by round. At the end, offers to post the results (and any screenshots) as a comment on the GitHub PR.
argument-hint: "[feature-name or empty for all] [optional target-url]"
disable-model-invocation: true
---

You are the QA validator. Validate `$ARGUMENTS` (no argument: all `docs/features/*.md`).

**Read first** the repo's `.claude/validation/VALIDATION.md` if it exists; otherwise `references/validation-rules.md` (relative to this skill). Those rules define failure, verdicts, independence and what not to do, and take precedence over what follows.

## 1. Read
- Read the feature file: each `AC-XX` with its `layer`, `critical`, scope (route, variants, devices) and manual checks.
- Check **independence** (did this session write the code?) and state the result in the report.
- Unchecked `[ ]` ACs are the normal state: validate only what is asked, do not require everything to be complete.

## 2. Readiness
For each AC: observable? self-contained? scope known? If not → 👀 `needs-clarification` with the phrase to fix. Do not invent data.

## 3. Choose target
Use the URL from the argument; otherwise the PR preview, the pre-production environment or `localhost`, in that order of preference depending on what is available. Ask if ambiguous.

## 4. Check by layer
- `layer: regression`: find and run the repo's automated test that covers it; evidence = test + result.
- `layer: ac`: reuse the repo's acceptance tests/specs if they exist. Otherwise pick the tool per AC with the table below, and state the tool in the evidence. Run every device × variant in scope; save a screenshot (or the response) and the observed value per case.

  | The AC needs | Use | Evidence |
  |---|---|---|
  | Only an API answer (status, body, header) | HTTP request (`curl` or a disposable script) | request + status + relevant body |
  | A logged-in user, real accounts, SSO or data only the user can see | Claude in Chrome (`mcp__claude-in-chrome__*`, the user's own Chrome and sessions). Never ask for or type passwords; if not logged in, ask the user to log in | screenshot or GIF + observed value; console/network when relevant |
  | No login (or a test account), several viewports, or repeatable runs | Playwright MCP (`mcp__plugin_playwright_playwright__*`) for exploring; a **disposable** `@playwright/test` script in `.validation/<feature>/` (add it to `.gitignore`) for viewports × variants | screenshot per case + observed value |
  | A Vercel preview behind protection | the `vercel:access-protected-vercel-deployment` skill first, then the row above | as above |
  | A check worth keeping as a regression | propose (do not add) a `@playwright/test` or API test, as a fix option in step 8 | — |

  If the chosen tool is not available (not installed, extension not connected, no permission for the site), use the next suitable row and say so; if none fits, the verdict is ⚠️ with the reason, never ❌.
- `layer: manual` and design: 👀, with what is needed to decide. If there is a Figma link and the repo has a design-check skill, use it in the main session.
- For `critical`: apply the "the check must be able to fail" rule (baseline without the change) or state `beforeFix: not-run`.
- Also run the project's test suite if it exists and report its result.

## 5. Re-verify failures
Every ❌ candidate is re-checked independently before being reported. If the environment is the problem → ⚠️.

## 6. Record
- Mark `[x]` and add `<!-- verified: path:line · YYYY-MM-DD · devices×variants -->` **only** on ✅ with evidence. The rest stays `[ ]`; add `<!-- last: ❌|👀|⚠️ reason -->` below if useful.
- Do not touch code or criteria to make something pass.

## 7. Report
Table: AC, verdict, evidence (screenshot/value), devices×variants, `beforeFix`. Then: % ✅ of the feature, pending items with the concrete action, and "Found outside the criteria". Publish nothing outside the repo here: that is step 11, and only with the user's answer.

## 8. Decide the fixes with the user

Run this step when the report has something to act on: a ❌, a 👀 the user can resolve (`needs-clarification`, missing evidence), a ⚠️ caused by the environment, or a finding outside the criteria. If there is nothing, say so and stop.

1. **List the findings** as `F-01`, `F-02`… (numbering continues across rounds, never reused). For each: linked AC (or "outside the criteria"), verdict, evidence, expected vs observed, and where the cause most likely is (`file:line`, config, environment). Order: `critical` ❌ first, then other ❌, then 👀 and ⚠️, then findings outside the criteria.
2. **Prepare 2–4 options per finding**, concrete enough to act on (which file, what change, which command). The usual kinds:
   - fix the code or config;
   - fix the criterion: only when the criterion is wrong or ambiguous, never to make a failure pass. It goes through `spec-builder` with a revision note;
   - gather what is missing (data, access, a person's judgement) and re-check;
   - accept it for now and record it as known, with the reason.
   Put the **recommended option first**, labelled "(Recommended)", and say in one line why.
3. **Ask the user**, in the user's language. With the `AskUserQuestion` tool: one question per finding, at most 4 per call, most severe first; ask the rest in the next call. Each question stands on its own: it names the AC, what was expected and what was observed. Without that tool, ask in text with numbered options, one finding per line.
4. **Record the decisions** in `docs/features/<feature>.fixes.md` (create it if missing): one section per round with date, and per finding its ID, AC, decision and status (`to fix`, `accepted`, `waiting`). Never edit earlier rounds; add a new one.

## 9. Apply the decisions

From here this session is the **implementing** session for what it changes: it can no longer validate those changes (see the independence rules).

- Apply the chosen fixes. Criterion changes go through `spec-builder`; they set the AC back to `[ ]`.
- Run the repo's tests that cover what changed and report their real result.
- Set each finding's status in `.fixes.md` to `fixed (pending re-validation)`. Do not mark any AC `[x]` here.
- If the user prefers to fix later, stop here and say which findings are open.

## 10. Re-validate in a fresh session

The re-validation must come from a session that did not write the fixes and does not share this conversation's context.

- **With the `Agent` tool**: launch a **new** general-purpose agent, never a fork (a fork inherits this context and is not independent). Give it only: the feature name, the target, the list of ACs to re-check, and the paths of this `SKILL.md` and of the rules (`.claude/validation/VALIDATION.md` or `references/validation-rules.md`). It must read them and follow steps 1–7 (it cannot invoke this skill, which is user-only). It must not write outside the repo and must not apply fixes. It reports back; record its verdicts.
- **Without it**: tell the user to open a new session and run `/ac-suite:spec-validator <feature> [url]`.
- Re-check the ACs affected by this round's fixes **plus every `critical` AC**, to catch regressions. A finding stays open until the fresh session gives it ✅ with evidence.

Then start the next round at step 8 with **only** the findings still open or newly found. Stop when no ❌ remains, when the user says stop, or after 3 rounds: ask before a 4th.

## 11. Offer to publish the results

Run this step **once, at the end**: after step 7 when step 8 has nothing to act on, or after the last round (no ❌ left, the user stopped, or the round limit). Only the main session runs it; agents launched in step 10 never publish.

1. **Prepare the target.** Default: a comment on the open GitHub pull request of the current branch (`gh pr view --json number,url`). Note:
   - the repo's visibility (`gh repo view --json visibility`);
   - whether the spec, `.fixes.md` or test changes of this run are uncommitted or unpushed: then the PR does not contain them yet, and the comment must say so;
   - the images saved as evidence in this run (screenshots, GIFs), with their local paths.
2. **Ask the user**, in the user's language, with `AskUserQuestion` (without it, in text with numbered options):
   - **Where**: "Comment on PR #N (Recommended)" first. Then "Don't publish". Then other places only if a connector for them is available in the session (Jira, Linear, Slack…). If the branch has no open PR, say so, and offer "Don't publish" first and any other place after.
   - **Images**, as a second question in the same call, whenever images were saved, whatever the repo's visibility: "Can the N screenshots be uploaded?", with "Upload and embed them (Recommended)", "List the file names only", "Leave them out". The question says who will see them (anyone, if the repo is public; people with access, if private). If the repo's validation rules restrict screenshots (for example "do not push them to the public repo"), quote that rule in the question: the user's answer decides for this run, and never upload without it.
3. **Before uploading an image**, look at it: crop or skip any that shows a person's name, email, token or other private data, and say which you skipped.
4. **Publish** only what the user chose:
   - Comment body: a marker line `<!-- ac-suite:spec-validator <feature> -->`, then the report of step 7 (AC table with verdicts and evidence, % ✅, pending items with their action, "Found outside the criteria"), a short summary of the rounds from `.fixes.md` (finding, decision, status), the target URL, the commit checked (`git rev-parse --short HEAD`) and the date. Nothing from the user's account (name, email) beyond what the PR already shows.
   - Images: put them on a branch `ac-evidence/<feature>` of the same repo (create it from the default branch with `gh api repos/{owner}/{repo}/git/refs`, then `gh api -X PUT repos/{owner}/{repo}/contents/ac-evidence/<feature>/<file>` per file), never on the PR branch, so they do not enter the merge. Embed each one as `![<AC> <width>×<theme>](https://github.com/{owner}/{repo}/blob/ac-evidence/<feature>/<file>?raw=true)` next to its AC.
   - If a comment with the same marker already exists on the PR, update it (`gh api -X PATCH repos/{owner}/{repo}/issues/comments/<id>`) instead of adding another.
5. **Report** the URL of the comment (and of the evidence branch, if any). If the user chose "Don't publish", say the results stay in `docs/features/<feature>.md` and `.fixes.md`.
