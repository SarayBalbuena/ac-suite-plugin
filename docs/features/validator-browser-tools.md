# Feature: validator-browser-tools

**Status**: In progress | **Last updated**: 2026-12-17
**Scope**: route/screen: `/ac-suite:spec-validator`, step 4 (`layer: ac`) | markets/variants: with and without Claude in Chrome connected, with and without the Playwright plugin | devices: not applicable (CLI); the checked app's devices come from each feature's scope
**Source**: user request

## User Story
- **As a** user validating a feature
- **I want** the validator to use the browser tool that fits each criterion, including Claude in Chrome
- **So that** it can check things that need my login without passwords, and repeatable checks without my browser

## Acceptance Criteria
- [ ] **AC-01: API checks without a browser** `layer: manual`
  - **Given** a `layer: ac` criterion whose Then names only a status, body or header of an API answer
  - **When** the validator checks it
  - **Then** it uses an HTTP request and the evidence shows the request, the status and the relevant body, with the tool `HTTP`. `derived`: "mira si aparte de playwright se puede hacer de mas maneras"

- [ ] **AC-02: Login checks in the user's Chrome** `layer: manual` `critical`
  - **Given** a criterion that needs the user's own login or real accounts, and Claude in Chrome connected
  - **When** the validator checks it
  - **Then** it uses `mcp__claude-in-chrome__*`, types no password (asks the user to log in when needed), only acts on the target site, and the evidence is a screenshot or GIF plus the observed value, with the tool `Chrome`. `derived`: "porque ya tenemos lo de claude en chrome"

- [ ] **AC-03: Repeatable checks with Playwright** `layer: manual`
  - **Given** a criterion without login, or with several viewports or variants
  - **When** the validator checks it
  - **Then** it uses the Playwright MCP, or a disposable `@playwright/test` script in `.validation/<feature>/` that is git-ignored, and saves one screenshot per viewport × variant, with the tool `Playwright`. `derived`

- [ ] **AC-04: Missing tool** `layer: manual`
  - **Given** the chosen tool is not installed, not connected or has no permission for the site
  - **When** the validator reaches that criterion
  - **Then** it uses the next suitable tool and says so; if none fits, the verdict is ⚠️ with the reason, never ❌. `derived`

## Edge Cases and Validations
- [ ] **AC-05: Keeping a check as a test** `layer: manual`
  - **Given** a check worth keeping as a regression
  - **When** the validator reports
  - **Then** it offers adding a `@playwright/test` or API test as a fix option in step 8, and does not add it by itself. `derived`

- [ ] **AC-06: Protected Vercel previews** `layer: manual`
  - **Given** a target on a Vercel preview that answers 401/403 or a Vercel login page
  - **When** the validator opens it
  - **Then** it uses the `vercel:access-protected-vercel-deployment` skill before the browser check; without access the verdict is ⚠️. `derived`
