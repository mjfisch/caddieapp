# Brief: Capt69 Build Plan v1 Execution (Dec 24, 2026)

Prepared Thursday, Dec 24, 2026 (CT) for one long Claude Code goal session on Opus 5.6 at max effort. The session works only in this repo, on branch `feat/capt69-build-plan-v1`, and opens one pull request at the end. It does not merge to `main`, does not deploy to production, and does not touch the production database.

## 1. Goal

Carry out the Capt69 Build Plan v1 milestones in this order: **P, B, E, F, C**. Leave **D** (Plan Tab) for after the T0 baseline targets exist. Skip **G** (read-only export or MCP) this winter.

| Step | Build | What Changes |
|---|---|---|
| 1 | **P: Go Private** | Every page and every GET read requires the device unlock, not only writes. One unlock per device lasts about a year, matching the existing `/unlock` cookie pattern. |
| 2 | **B: Bag Sync** | The Bag uses the 2026 Trackman numbers (161 shots, May 12 to Jun 14, 2026). The Nov 2022 driver (273 yd) is marked historical, not deleted. Mats vs. grass is flagged. |
| 3 | **E: Partial-Wedge Matrix** | 40 to 100 yd partial-wedge carries and dispersion on the Bag tab. |
| 4 | **F: Sim Intake** | A tool outside the app turns simulator screenshots or CSV exports into JSON, landed by PR like rounds (decision D21: no in-app import). |
| 5 | **C: Fitness And Test-Day Logging** | Migration 016, API, and a third Stats toggle (fitness / test day) beside Rounds and Practice (D28 pattern). |

**Why this order:** P first so every later preview check is private. B next because it is small and makes practice analysis and stats use current numbers. E and F attack the biggest leak (scrambling 32.8%) and remove the logging chore. C is logging that becomes meaningful once baseline numbers exist.

## 2. Current State (Checked Dec 23, 2026)

1. `main` at `f3047ec` (PR #28 repo guardrails). Next free migration: `016`.
2. A, the write lock, is done (PR #22): writes need `CAPT69_WRITE_KEY` or the unlock cookie; reads stay public today. See `apps/web/src/middleware.ts` and `apps/web/src/app/api/unlock/route.ts`.
3. The live Bag tab still shows the driver as 273 yd, dated Nov 16, 2022. The 2026 Trackman sessions put driver carry at 250.8 yd (SD 12.7, n=20).
4. Decision 19: the drills read (`GET /api/practice/drills`) still calls `syncRounds()`. Leave it as is.
5. The bag is read from `club_dispersion` (`services/api/src/bag.ts`). A Trackman CSV importer exists at `services/api/src/importer.ts`.
6. Harness guardrails in `.claude/settings.json` deny `git push`, Vercel deploys, database push and migrate commands, and destructive git or rm commands. Do not edit, disable or work around those rules. Migrations are written as files and tested locally; they are not applied to any shared database in this session.

## 3. Bag Sync Data (B): 2026 Trackman, Mats, May 12 To Jun 14, 2026

| Club | n | Carry (yd) | Lateral SD (yd) | Note |
|---|---|---|---|---|
| Driver | 20 | 250.8 (SD 12.7) | 24.5 | Lateral mean 9.2 left; 60% left; ball speed 150.6 mph |
| 3h | 6 | 194.5 | 8.9 | Lateral mean 13.9 right |
| 3h off tee | 6 | 196.0 | 11.6 | Lateral mean 18.9 left |
| 4i | 6 | 183.0 | 9.5 | Lateral mean 11.9 right |
| 4i off tee | 13 | 185.2 | 18.6 | Wide for a par-3 club |
| 5h | 6 | 184.7 | 7.6 | |
| 6i | 6 | 171.2 | 4.6 | |
| 7i | 11 | 158.0 | 7.8 | |
| 8i | 11 | 149.9 (SD 10.2) | 6.5 | |
| 9i | 11 | 139.5 | 11.0 | |
| PW | 18 | 127.6 | 5.6 | Lateral mean 3.8 left |
| GW | 12 | 113.6 | 5.5 | |
| SW | 11 | 101.1 | 3.4 | |
| LW 60 | 12 | 85.2 | 4.6 | |
| LW 64 | 12 | 80.3 | 3.2 | Flat mat lie only |

Caveats to carry into the UI as labels: 6 to 20 shots per club, on mats, across two venues; wedge carries at one venue ran 8 to 13 yd longer than the other; treat any SD from n=6 as a rough guide. Keep the 2022 driver record as historical.

Deliver B as data files plus a migration or seed file committed to the repo (for example `data/bag/2026-trackman.json` and migration 016 if a schema change is needed, otherwise a data migration file clearly named), with tests proving the Bag shows 250.8 (displayed per existing rounding) for the driver, the 2022 value is kept as historical, and mats vs. grass is flagged. If a schema change for B takes 016, C takes the next number; record which numbers were used.

## 4. Facts Appendix: Five Data Corrections

Where the app or its profile text states any of these, correct it to the data. Do not set goals or targets.

| # | Old Statement | What The Data Shows |
|---|---|---|
| 1 | The "detonator chain" runs: short lag putt, 3-putt, press on the next tee, double. | The double-bogey chain starts at a missed green. None of the 36 doubles came on a green hit in regulation, and only 3 involved a 3-putt. The hole after a 3-putt averages +0.355 vs. a +0.359 baseline. The hole after a double averages +0.62. |
| 2 | Scrambling is a relative strength. | Scrambling is 32.8% (253 missed greens over 30 rounds): 23.0% in rounds of 81 or worse, 43.8% in rounds of 75 or better. |
| 3 | Left is the danger side off the tee. | Right misses cost more: missed right GIR 42.3% and +0.437 per hole; missed left GIR 50.0% and +0.371 (19 rounds). Penalties are not tracked. |
| 4 | Putting practice is avoided. | 12 putting sessions were logged June to August 2026. Practice logging stopped Sep 3, 2026. |
| 5 | Driver carry 273 yd (Nov 16, 2022). | 2026 driver carry is 250.8 yd (SD 12.7, Trackman on mats, n=20, June 2026). |

Supporting facts: 30 rounds, average 77.9; GIR 9.57 per round (53.1%); putts 32.4 per round; 3-putts 6.1% of holes; par 3s average 3.56, GIR 44.9%, 14 of 36 doubles on par 3s.

## 5. Milestone Detail

### P: Go Private
- Extend the middleware so pages and GET API reads require the unlock cookie, except `/unlock`, `/api/unlock`, `/api/health`, and static assets needed by the unlock page.
- Keep the existing one-year unlock lifetime; keep failing closed when `CAPT69_WRITE_KEY` is unset.
- Add `X-Robots-Tag: noindex, nofollow` on responses.
- Tests: unauthenticated page and GET requests redirect or return 401; unlocked requests succeed; writes still need the key; the cookie lifetime is about a year. This is the auth and security block: prove unauthenticated reads are refused.

### B: Bag Sync
- As in section 3. Show source and date per club (for example "Trackman 2026, mats"). Keep invariant 2: confidence flags (`measured | partial | seeded`) stay honest; small samples stay flagged.

### E: Partial-Wedge Matrix
- Bag tab section for 40 to 100 yd partial wedges (PW, GW, SW, LW) with carry and dispersion per swing length where data exists.
- The T0 baseline has not been run yet, so no partial-wedge numbers exist. Build the structure, the data contract and an honest empty state ("No Partial-Wedge Data Yet"), plus a fixture for tests. Do not invent yardages.

### F: Sim Intake
- Outside the app: a script (for example `tools/sim-intake/`) that converts simulator CSV exports into the repo's round or practice JSON shape, validates it, and writes files under `data/` for a PR. Screenshot intake: define the JSON contract and a manual transcription path; if OCR is not available offline, document it rather than adding a paid service.
- Fixtures for Trackman and Uneekor style CSVs (made-up values), with tests. Device tag recorded per entry.

### C: Fitness And Test-Day Logging
- Migration for fitness and test-day entries (next free number), API routes protected by the unlock, and a third Stats toggle beside Rounds and Practice following the D28 pattern.
- No targets: targets wait for T0. Show logged values only.
- Regenerate the migrations manifest and keep `tests/migration-manifest.test.ts` passing.

## 6. Design

- Capt Lab Steel palette for the changed and new screens: ground #E8EBEE, surface #F5F7F8, raised #FFFFFF, ink #121A24, muted #506070, border #CDD4DB, navy #263B55, navy tint #DCE3EB, gray #5F6E7D, success #1D7A4B, danger #AE291E, warning #8F5508, info #28649F. The repo's D16 note records a dark product UI; this brief asks for Steel on the screens this run changes. If a full switch would break untouched screens, apply Steel to changed screens, keep the rest consistent, and record the choice in the build log.
- Title Case on all displays, titles, headers and buttons. Plain readable fonts. Simple drawn icons, no emoji.
- Desktop (1440x900) and phone (390x844). No horizontal scroll. Touch targets at least 44 px.
- Keep every CLAUDE.md invariant: math in code, confidence flags end to end, Anthropic key server-side only, no invented URLs, locked personas.

## 7. Closed-Loop Method

Brief, plan (`docs/build-plan-v1/plan.md`), build, self-evaluate, independent verify, write back, next milestone. Run P, B, E, F, C back to back.

- **Self-evaluation checkpoint during each milestone:** run the checks, compare with the milestone detail above, write PASS or FAIL per line in `docs/build-plan-v1/build-log.md`.
- **Independent end-of-milestone verifier:** a fresh checker on Opus 5.5 at high where it can be started, otherwise a fresh Opus 5.6 at high, reporting its model. It runs a clean install, lint, typecheck, `npm test`, build, and headless Chrome visual checks at 1440x900 and 390x844 (screenshots under `docs/build-plan-v1/screens/<step>/`), plus the milestone's own proofs, and returns a findings table by severity. Fix every high and medium finding and re-verify.
- **Writeback:** one build-log entry per milestone, then a commit "P: Go Private", "B: Bag Sync", and so on.
- Visual helpers get the line "Make visuals look better."

Commands: `npm ci`, `npm test`, `npm run build`, `npm run lint --workspace apps/web`, and `npx tsc --noEmit -p apps/web` (add a root typecheck script only if none exists). The verify skill at `.claude/skills/verify/SKILL.md` explains how to drive the UI with Playwright and stub APIs when no database is present.

## 8. Fences

- Work only in this repository, on `feat/capt69-build-plan-v1`. Never merge to `main`. Never deploy. Never apply migrations to a shared or production database.
- Do not change `.claude/`, `.github/` or existing tests except to add new tests; CODEOWNERS protects them.
- No spend, no new services, no messages.
- Privacy: no employer, firm, client, family, child or school names anywhere. This is a private personal app; keep docs free of personal contact details.
- If auto mode or a deny rule blocks an action, record it in the build log, continue with other work, and do not work around it. If pushing the branch is blocked by the repo's deny rule, keep the commits local and say so in the final summary.

## 9. Definition Of Done For The Run

P, B, E, F and C each meet their detail above; D and G untouched; `npm test`, lint, typecheck and build pass; visual checks saved for desktop and phone per milestone; verifier findings tables show no high or medium finding open; privacy scan 0 hits; one commit per milestone; a pull request into `main` is open (or, if pushing is blocked, the branch is committed locally and the PR text is saved at `docs/build-plan-v1/pr-description.md`); `docs/build-plan-v1/build-log.md` ends with a final summary listing what Michael needs to do (review, apply migrations to preview, merge).
