# Feature: validator-fix-rounds

**Status**: In progress | **Last updated**: 2026-12-17
**Scope**: route/screen: `/ac-suite:spec-validator` in Claude Code (steps 8–10 of `skills/spec-validator/SKILL.md`) | markets/variants: with and without the `AskUserQuestion` and `Agent` tools | devices: not applicable (CLI)
**Source**: user request

## User Story
- **As a** user validating a feature
- **I want** the validator to give me options and a recommendation, as questions, for each thing to fix
- **So that** I can fix it round by round and re-validate in another session

## Acceptance Criteria
<!-- layer: ac = checkable in a real Claude Code session · regression = automated test in the repo · manual = judged by a person -->
- [ ] **AC-01: Findings listed with IDs** `layer: ac`
  - **Given** a validation whose report has at least one ❌, 👀 or ⚠️, or a finding outside the criteria
  - **When** the report ends
  - **Then** each finding is listed as `F-01`, `F-02`… with its AC (or "outside the criteria"), verdict, evidence, expected vs observed and likely cause, ordered `critical` ❌, other ❌, 👀 and ⚠️, then outside the criteria. `derived`: "una vez encuentre fallos a arreglar"

- [ ] **AC-02: Options with a recommendation, as questions** `layer: ac` `critical`
  - **Given** the findings of AC-01 and the `AskUserQuestion` tool available
  - **When** the validator asks the user
  - **Then** there is one question per finding, at most 4 per call, in the user's language, each naming the AC, expected and observed; each has 2–4 concrete options and the first one is labelled "(Recommended)" with a one-line reason. `derived`: "give me options and recommendations as questions to go on"

- [ ] **AC-03: Fallback without the question tool** `layer: ac`
  - **Given** a session without `AskUserQuestion`
  - **When** the validator asks the user
  - **Then** it asks in text with numbered options, one finding per line, recommended option first. `derived`

- [ ] **AC-04: Decisions recorded per round** `layer: ac`
  - **Given** the user answered the questions
  - **When** the round ends
  - **Then** `docs/features/<feature>.fixes.md` has a new section with the date and, per finding, ID, AC, decision and status (`to fix`, `accepted` or `waiting`); earlier rounds are unchanged. `derived`: "arreglar de forma iterativa"

- [ ] **AC-05: Only the chosen fixes are applied** `layer: ac` `critical`
  - **Given** decisions recorded
  - **When** the fixes are applied
  - **Then** only the options the user chose are applied, criterion changes go through `spec-builder` and set the AC back to `[ ]`, no AC is marked `[x]` in that session, and each finding shows `fixed (pending re-validation)`. `derived`

- [ ] **AC-06: Re-validation in a fresh session** `layer: ac` `critical`
  - **Given** fixes applied and the `Agent` tool available
  - **When** the round re-validates
  - **Then** a new general-purpose agent (not a fork) re-checks the ACs affected by the fixes plus every `critical` AC, following steps 1–7; without the `Agent` tool, the user is told to open a new session and run `/ac-suite:spec-validator <feature> [url]`. `derived`: "luego volver a validar en otra sesión"

- [ ] **AC-07: Next round only with open findings** `layer: ac`
  - **Given** a re-validation report
  - **When** the next round starts
  - **Then** it asks only about findings still open or newly found, keeps numbering (`F-XX` never reused), and a finding closes only with a ✅ from a fresh session or the user accepting it. `derived`

## Edge Cases and Validations
- [ ] **AC-08: Nothing to fix** `layer: ac`
  - **Given** a report with no ❌, 👀, ⚠️ or findings outside the criteria
  - **When** step 8 starts
  - **Then** the validator says there is nothing to fix and stops, with no questions. `derived`

- [ ] **AC-09: Round limit** `layer: ac`
  - **Given** 3 rounds done and findings still open
  - **When** a 4th would start
  - **Then** the validator asks the user before continuing. `derived`

- [ ] **AC-10: The user fixes later** `layer: ac`
  - **Given** the user chooses to fix later
  - **When** step 9 starts
  - **Then** nothing is changed and the validator lists the open findings. `derived`

## Manual checks
- [ ] The questions read clearly in Spanish and English and each one stands on its own.
