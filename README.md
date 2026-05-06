# ion-sys-io-field

`ion-sys-io-field` is a compact R repository for systems programming, centered on this goal: Build an R toolkit that studies io behavior through log and snapshot fixtures, with replay consistency checks and single-node deterministic mode.

## Why This Exists

The point is to make a small domain rule concrete enough that a reader can change it and immediately see what broke.

## Ion Sys IO Field Review Notes

The first comparison I would make is `allocation pressure` against `guard slack` because it shows where the rule is most opinionated.

## Capabilities

- `fixtures/domain_review.csv` adds cases for allocation pressure and dirty state.
- `metadata/domain-review.json` records the same cases in structured form.
- `config/review-profile.json` captures the read order and the two review questions.
- `examples/ion-sys-io-walkthrough.md` walks through the case spread.
- The R code includes a review path for `allocation pressure` and `guard slack`.
- `docs/field-notes.md` explains the strongest and weakest cases.

## Implementation Shape

The implementation keeps the scoring rule plain: reward signal and confidence, preserve slack, penalize drag, then classify the result into a review lane.

The R code keeps the review rule close to the tests.

## Local Usage

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/verify.ps1
```

## Verification

The verifier is intentionally local. It should fail if the fixture score math, lane assignment, or language-specific test drifts.

## Roadmap

This remains a local project with deterministic fixtures. It does not depend on credentials, hosted services, or live data. Future work should add richer malformed inputs before widening the public API.
