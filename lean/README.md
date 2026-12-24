<!-- LIVE-LINKS-START -->
**Checked by three separate proof checkers: Lean 4, nanoda and con-ron. Statements compared with Comparator. Registered on Palomar: [PALOMAR-2026-11-29-000017](https://palomar-registry.org/entry?id=PALOMAR-2026-11-29-000017&version=1).**

All main theorems of the paper are proved using only Lean's three standard axioms, with no external results assumed.

| Check | What it tells the reader | Result |
|---|---|---|
| Lean 4 | every step of the proofs is correct | passed |
| nanoda and con-ron | two other proof checkers, written independently, agree with Lean | passed |
| Comparator | the theorems that are proved are exactly the ones we state | passed |
| Palomar | a public registry of Lean proofs, which ran these checks again for the theorems in its entry | registered November 29, 2026 |

Blog & proof news: https://mathpreprints.org/u/davegoel/lean/repo/paper_cranston-li-su-wang-xu-2026-conjecture/
<!-- LIVE-LINKS-END -->

# The Cranston–Li–Su–Wang–Xu (2026) conjecture is true — Lean 4 proof

The paper's link is on the [front page of this repository](../README.md) (original printed release: [`cranston-li-su-wang-xu-2026-conjecture-v2.00`](https://github.com/david44hello/papers_supporting_materials/tree/cranston-li-su-wang-xu-2026-conjecture-v2.00/cranston-li-su-wang-xu-2026-conjecture)).

This folder is a Lean 4 proof of the paper's results.

## How to verify

Install Git, Lean (https://lean-lang.org/install/), Python 3 and ripgrep, then run:

```bash
git clone --branch v2.01 --single-branch https://github.com/david44hello/paper_cranston-li-su-wang-xu-2026-conjecture.git
cd paper_cranston-li-su-wang-xu-2026-conjecture/lean
./check.sh
```

Its last lines look like:

```
AUDIT: 114 claims. PROVED: 114. 114 statements = 81 of the short paper (version 2.00) + 32 of the expanded version only + 1 retired. Table: .../AUDIT.md
PASS: project builds; source policy passes; no forbidden assumptions in the paper audit.
```

The proof takes no result of another paper as given: every statement is proved from Lean's three standard axioms alone.

[AUDIT.md](AUDIT.md) lists every claim of the paper, as Lean sees it, and [AUDIT_NOTES.md](AUDIT_NOTES.md) explains the formalization.

Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0; see LICENSE.
