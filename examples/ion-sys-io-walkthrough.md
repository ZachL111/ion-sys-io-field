# Ion Sys IO Field Walkthrough

This note is the quickest way to read the extra review model in `ion-sys-io-field`.

| Case | Focus | Score | Lane |
| --- | --- | ---: | --- |
| baseline | allocation pressure | 211 | ship |
| stress | dirty state | 154 | ship |
| edge | guard slack | 146 | ship |
| recovery | layout drift | 210 | ship |
| stale | allocation pressure | 208 | ship |

Start with `baseline` and `edge`. They create the widest contrast in this repository's fixture set, which makes them better review anchors than the middle cases.

If `edge` becomes less cautious without a clear reason, I would inspect the drag input first.
