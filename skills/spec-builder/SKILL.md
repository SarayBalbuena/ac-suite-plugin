---
name: spec-builder
description: Incrementally creates and updates acceptance criteria (one file per feature in docs/features/<feature>.md) when the user asks to implement a new feature, change a business rule, add validations or change the behavior of an existing feature.
---

Keep the living specification of the current feature up to date:

1. **Identification**: feature name in `kebab-case`; work only on `docs/features/<feature>.md` (create `docs/features/` if missing).
2. **Read first**: if the file exists, read it fully before editing to preserve criteria and IDs.
3. **Template**: follow `references/ac-template.md` (relative to this skill), including the **Scope** block (route, markets/variants, devices).
4. **Source of truth**: if the feature comes from a ticket (Jira, Linear, GitHub) and criteria exist there, copy them **verbatim**, without rephrasing or softening. If you derive them yourself from the user's request, mark them `derived` and quote the originating phrase.
5. **Metadata per AC**: `layer` (`ac` / `regression` / `manual`) and `critical` only for what must not break (calculations, prices, per-market rules).
6. **Observable, self-contained criteria**: each *Then* names a value, text, request parameter or state, with the numbers and texts included. No "fast", "as per the design" or "as in the technical notes" without copying the data. If information is missing, still write the AC with `needs-clarification` and state what is missing.
7. **Traceability**:
   - Sequential, immutable IDs (`AC-01`, `AC-02`...). Never reuse or renumber.
   - If a rule changes, update the AC (do not duplicate it), add a revision note and set it back to `[ ]` if it was `[x]`.
   - Edge cases or errors discovered go under *Edge Cases and Validations*.
   - Update `Last updated`.
8. **Unchecked ACs are normal**: do not mark them `[x]` yourself. Only `spec-validator` checks them, and only with evidence.
9. **Response**: ONE line with the file and affected IDs.
