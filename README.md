# The Cranston-Li-Su-Wang-Xu (2026) conjecture is true

**Author:** Dave Goel (ORCID: [0009-0008-7568-1943](https://orcid.org/0009-0008-7568-1943))  
**Current Version (Focused Preprint):** v3 (December 20, 2026; Lean wording standardized, mathematics and cited `v2.00` supporting-materials proof unchanged; Lean files on `main` unchanged from `v2.01`)  
**First Version:** October 23, 2026 (v0.20, October 23, 2026, 20:13 UTC; v1.59, October 28, 2026, 22:05 UTC; v2.00, November 12, 2026, 04:51 UTC)  
**Preprint (Zenodo, latest version):** [https://doi.org/10.5281/zenodo.23601786](https://doi.org/10.5281/zenodo.23601786)  
**Preprint (Zenodo, v3):** [https://doi.org/10.5281/zenodo.25463259](https://doi.org/10.5281/zenodo.25463259)  
**Prior Editions:** [v2.00](https://doi.org/10.5281/zenodo.24151637) · [v1.59](https://doi.org/10.5281/zenodo.23729901) · [v0.20](https://doi.org/10.5281/zenodo.23601787) · **arXiv:** [https://arxiv.org/abs/2610.40863v2](https://arxiv.org/abs/2610.40863v2) · **Hexagon:** [https://hexagonmath.org/2611.00365](https://hexagonmath.org/2611.00365)  
**Expanded Version (with further results):** [https://doi.org/10.5281/zenodo.23605838](https://doi.org/10.5281/zenodo.23605838)  
**Lean 4 Formalization (81 focused statements among 114 declarations, tag `cranston-li-su-wang-xu-2026-conjecture-v2.00`):** [https://github.com/david44hello/papers_supporting_materials/tree/cranston-li-su-wang-xu-2026-conjecture-v2.00/cranston-li-su-wang-xu-2026-conjecture/lean](https://github.com/david44hello/papers_supporting_materials/tree/cranston-li-su-wang-xu-2026-conjecture-v2.00/cranston-li-su-wang-xu-2026-conjecture/lean)  
**Registered Lean 4 Snapshot (tag `v2.01`, 4 selected statements):** [https://github.com/david44hello/paper_cranston-li-su-wang-xu-2026-conjecture/tree/v2.01/lean](https://github.com/david44hello/paper_cranston-li-su-wang-xu-2026-conjecture/tree/v2.01/lean)  
**Palomar Registration (4 selected statements on tag `v2.01`):** [https://palomar-registry.org/entry?id=PALOMAR-2026-11-29-000017&version=1](https://palomar-registry.org/entry?id=PALOMAR-2026-11-29-000017&version=1)  
**Cryptographic Timestamps:** [https://github.com/david44hello/paper_cranston-li-su-wang-xu-2026-conjecture/tree/main/timestamps](https://github.com/david44hello/paper_cranston-li-su-wang-xu-2026-conjecture/tree/main/timestamps)

## Summary

Let A be a finite abelian group. A nowhere-zero A-flow of a graph can be changed along a cycle by adding a fixed non-zero element of A on forward edges and subtracting it on backward edges. The Cranston-Li-Su-Wang-Xu (2026) conjecture states that if |A| >= 4, then in every graph in which all degrees are even, any two nowhere-zero A-flows are connected by a sequence of such cycle changes through nowhere-zero A-flows, and for every integer k >= 4 the same holds for nowhere-zero integer k-flows with values in {-(k-1), ..., -1, 1, ..., k-1}. We prove this conjecture by induction on the number of edges, reducing the group case to graphs of maximum degree at most 4 via vertex splitting and lifting step-restricted Z_k-flow reconfigurations to integer k-flows.

## Lean 4 Formalization

These results are verified in Lean 4 using only Lean's three standard axioms, checked with `lake comparator` using `nanoda 0.4.32`, and registered on Palomar at [PALOMAR-2026-11-29-000017 (v1)](https://palomar-registry.org/entry?id=PALOMAR-2026-11-29-000017&version=1) for four selected statements.

- **Full focused comparison (tag `cranston-li-su-wang-xu-2026-conjecture-v2.00` in `david44hello/papers_supporting_materials`):** [cranston-li-su-wang-xu-2026-conjecture/lean](https://github.com/david44hello/papers_supporting_materials/tree/cranston-li-su-wang-xu-2026-conjecture-v2.00/cranston-li-su-wang-xu-2026-conjecture/lean) — the standalone `lake comparator` comparison using `nanoda 0.4.32` covers all 81 statements of this focused paper among 114 declarations, proved unconditionally from Lean's three standard axioms with zero custom axioms.
- **Registered 4-statement snapshot (tag `v2.01` in this repository):** [tree/v2.01/lean](https://github.com/david44hello/paper_cranston-li-su-wang-xu-2026-conjecture/tree/v2.01/lean) — the four statements registered on Palomar cover Theorem 1.1(a) and (b), Theorem 2.2, and Theorem 2.4.

## Contents

- `paper/Goel_Cranston_Li_Su_Wang_Xu_2026_conjecture_is_true_v3.pdf` — Focused preprint (v3, 15 pages; mathematics unchanged from v2.00).
- `paper/Goel_Cranston_Li_Su_Wang_Xu_2026_conjecture_is_true_v3.tex` — Complete standalone LaTeX source.
- `lean/` — Unconditional Lean 4 formalization packaged for Palomar (unchanged from tag `v2.01`; see `lean/README.md` for verification instructions). The original v2.00 proof release cited in the paper is preserved unchanged in `david44hello/papers_supporting_materials` at tag `cranston-li-su-wang-xu-2026-conjecture-v2.00`.
- `SHA256SUMS` — SHA-256 checksums of all release files on this commit.

## Rights

- **Manuscript (`paper/`):** Copyright (C) Dave Goel 2026. All rights reserved.
- **Lean 4 formalization (`lean/`):** Copyright (C) Dave Goel 2026. Licensed under the Apache License 2.0; see [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE).

<!-- TIMESTAMP_PROOFS_START -->
## Cryptographic Timestamp Proofs

Independent RFC 3161 and OpenTimestamps (Bitcoin blockchain) cryptographic timestamp proofs for each public release:

- **`v3`** — [`timestamps/v3/TIMESTAMP_PROOF.md`](timestamps/v3/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v3/SHA256SUMS.txt`](timestamps/v3/SHA256SUMS.txt) (74 files: PDF, source archive, lean/) | RFC 3161 (DigiCert): `2026-12-20 21:07:29 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #980983** (`2026-12-20 21:32:39 UTC`)

Each proof certifies its own signed `timestamps/<version>/SHA256SUMS.txt` manifest (distinct from any repository root `SHA256SUMS` file), listing the exact files covered by that release timestamp.

*Verify independently:* drag any `.ots` file together with its certified file onto [opentimestamps.org](https://opentimestamps.org), or verify any `.tsr` file with `openssl ts -verify`.
<!-- TIMESTAMP_PROOFS_END -->
