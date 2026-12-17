# Feature: validator-publish-results

**Status**: In progress | **Last updated**: 2026-12-17
**Scope**: route/screen: `/ac-suite:spec-validator` in Claude Code (step 11 of `skills/spec-validator/SKILL.md`) | markets/variants: branch with and without an open GitHub PR; with and without saved images; public and private repo; with and without `AskUserQuestion` | devices: not applicable (CLI)
**Source**: user request

## User Story
- **As a** user validating a feature
- **I want** the validator to ask me at the end whether to post the results, on the GitHub PR by default, images included
- **So that** reviewers see the verdicts and evidence in the PR before merging

## Acceptance Criteria
<!-- layer: ac = checkable in a real Claude Code session · regression = automated test in the repo · manual = judged by a person -->
- [ ] **AC-01: Asked once, at the end** `layer: ac` `critical`
  - **Given** a validation run in the main session
  - **When** it ends (after step 7 with nothing to fix, or after the last round)
  - **Then** the validator asks once where to publish, in the user's language, and posts nothing before the answer; agents launched for re-validation never ask or post. `derived`: "que pregunte al terminar si quiero pintar los resultados"

- [ ] **AC-02: GitHub PR by default** `layer: ac`
  - **Given** the branch has an open PR #N
  - **When** the question is asked
  - **Then** the first option is "Comment on PR #N (Recommended)", followed by "Don't publish" and only the other places whose connector is available. `derived`: "por defecto github"

- [ ] **AC-03: Comment contents** `layer: ac`
  - **Given** the user chose the PR comment
  - **When** it is posted
  - **Then** it starts with `<!-- ac-suite:spec-validator <feature> -->` and holds the AC table with verdicts and evidence, % ✅, pending items, a summary of the rounds from `.fixes.md`, the target URL, the commit checked and the date; the validator replies with the comment URL. `derived`

- [ ] **AC-04: Images, if any were made** `layer: ac`
  - **Given** screenshots or GIFs were saved during the run
  - **When** the question is asked
  - **Then** a second question asks "Can the N screenshots be uploaded?" with "Upload and embed them (Recommended)", "List the file names only" and "Leave them out", in public and private repos alike; it says who will see them and quotes any rule of the repo that restricts screenshots; uploaded images go to the branch `ac-evidence/<feature>`, never to the PR branch, and are embedded next to their AC. `derived`: "también si se han hecho imágenes"
  _Revision 2026-12-17: always ask whether the screenshots can be uploaded, not only warn when the repo is public ("que pregunte si se pueden subir capturas y que no solo si es público")._

## Edge Cases and Validations
- [ ] **AC-05: No open PR** `layer: ac`
  - **Given** the branch has no open PR
  - **When** the question is asked
  - **Then** the validator says so and offers "Don't publish" first. `derived`

- [ ] **AC-06: Run again on the same PR** `layer: ac`
  - **Given** the PR already has a comment with the same marker
  - **When** the user chooses the PR comment again
  - **Then** that comment is updated, and no second one is added. `derived`

- [ ] **AC-07: Private data in images** `layer: ac` `critical`
  - **Given** an image shows a person's name, email, token or other private data
  - **When** the images are uploaded
  - **Then** that image is cropped or skipped, and the validator names the ones it skipped. `derived`

- [ ] **AC-08: Changes not pushed** `layer: ac`
  - **Given** the spec, `.fixes.md` or test changes of the run are uncommitted or unpushed
  - **When** the comment is posted
  - **Then** the comment says the PR does not contain them yet. `derived`

- [ ] **AC-09: Without the question tool** `layer: ac`
  - **Given** a session without `AskUserQuestion`
  - **When** the validator asks
  - **Then** it asks in text with numbered options, recommended first. `derived`

## Manual checks
- [ ] Embedded images render in the PR comment for a reviewer with access to a private repo.
