# 0023 — Retire Penpot

Date: 2026-12-14. Status: owner-approved maintenance, implemented locally. Supersedes [0015](https://github.com/faroqomar/Dakhl_Restaurant/blob/314769c/docs/decisions/0015-penpot-design-workspace.md) and [0020](https://github.com/faroqomar/Dakhl_Restaurant/blob/314769c/docs/decisions/0020-self-hosted-penpot.md) as to the design tool.

## Decision and reason

The local self-hosted Penpot instance was unavailable (Docker stopped, compose directory missing) during the English localization request. The owner then said Penpot is no longer needed and asked to remove all Penpot-related project files, explicitly including historical designs and evidence.

Removed from the checkout:

- Decisions: `docs/decisions/0015-penpot-design-workspace.md`, `docs/decisions/0020-self-hosted-penpot.md`.
- Phase design reviews (five): `docs/phases/00-penpot-reference-recreation.md`, `docs/phases/00-penpot-ux-review.md`, `docs/phases/01-penpot-design-review.md`, `docs/phases/02-penpot-design-review.md`, `docs/phases/completion-penpot-design-review.md`.
- Logs: `docs/log/2026-10-28-penpot-skill.md`, `docs/log/2026-10-29-phase01-penpot-design.md`.
- Tooling: `scripts/build-penpot-reference-svg.py`, `scripts/penpot-text-outlines.swift`, `scripts/resolve-penpot-source.py`, `scripts/tests/test_resolve_penpot_source.py`.

No `outputs/penpot/` directory existed in the checkout.

Kept: the frozen reference screenshots, the app, Madar, and text mentions of Penpot inside other dated records (they describe what happened at the time). Markdown links in those records to removed files were rewritten to give the exact `git show 314769c:<path>` recovery command. Data files are left as frozen evidence: `docs/phases/02-step5-evidence-manifest.json` still lists `docs/phases/02-penpot-design-review.md` with its recorded hashes, which now describe the file at revision 314769c. The external Penpot workspaces, the global Penpot skill and any local Penpot runtime outside this repository were not touched.

## Consequences

- Penpot is no longer the design destination and no Penpot design approval is required. The owner waived the design gate for the English/Arabic language feature.
- Owner approval of UI changes still applies to future phases; how a design is presented for approval is decided per task.
- Recover a removed file without restoring it: `git show 314769c:<path>`.
