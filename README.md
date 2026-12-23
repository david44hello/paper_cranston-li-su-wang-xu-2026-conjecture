# The Cranston-Li-Su-Wang-Xu (2026) conjecture is true

**Author:** Dave Goel (ORCID: [0009-0008-7568-1943](https://orcid.org/0009-0008-7568-1943))  
**Version:** v4  
**Permanent record:** https://mathpreprints.org/AENNI.LFAFK  
**Preprint (Zenodo, v4):** https://doi.org/10.5281/zenodo.25551187  
**Hexagon Math:** https://hexagonmath.org/2611.00365  
**Preprint (Zenodo, all versions):** https://doi.org/10.5281/zenodo.23601786  
**Expanded Version (with further results):** https://doi.org/10.5281/zenodo.23605838  
**Cryptographic Timestamps:** https://github.com/david44hello/paper_cranston-li-su-wang-xu-2026-conjecture/tree/main/timestamps

## Summary

Let A be a finite abelian group. A nowhere-zero A-flow of a graph can be changed along a cycle by adding a fixed non-zero element of A on forward edges and subtracting it on backward edges. The Cranston-Li-Su-Wang-Xu (2026) conjecture states that if |A| >= 4, then in every graph in which all degrees are even, any two nowhere-zero A-flows are connected by a sequence of such cycle changes through nowhere-zero A-flows, and for every integer k >= 4 the same holds for nowhere-zero integer k-flows with values in {-(k-1), ..., -1, 1, ..., k-1}. We prove this conjecture by induction on the number of edges, reducing the group case to graphs of maximum degree at most 4 via vertex splitting and lifting step-restricted Z_k-flow reconfigurations to integer k-flows.

## Lean 4 Verification

Lean 4 source: https://github.com/david44hello/paper_cranston-li-su-wang-xu-2026-conjecture/tree/v2.01/lean (checked with `lake comparator` using `nanoda` 0.4.32; Palomar entry `PALOMAR-2026-11-29-000017` v1 at https://palomar-registry.org/entry?id=PALOMAR-2026-11-29-000017&version=1 registers 4 selected statements, covering Theorem 1.1(a) and (b), Theorem 2.2, and Theorem 2.4, on tag https://github.com/david44hello/paper_cranston-li-su-wang-xu-2026-conjecture/tree/v2.01/lean ). All 81 checked statements (the 81 Lean statements mapped to this focused paper: both parts of Theorem 1.1, Theorems 2.2–2.4, the integer-flow theorem, and the supporting propositions, corollary, lemmas, and in-text claims of Sections 2–7, among 114 total declarations in the repository) are proved unconditionally using only Lean's three standard axioms (the companion expanded paper lies outside this 81-statement focused map).

## Contents

- `paper/Goel_Cranston_Li_Su_Wang_Xu_2026_conjecture_is_true_v4.pdf` — Focused preprint (v4, 15 pages; mathematics unchanged from v2.00).
- `paper/Goel_Cranston_Li_Su_Wang_Xu_2026_conjecture_is_true_v4.tex` — Complete standalone LaTeX source.
- `lean/` — Unconditional Lean 4 formalization packaged for Palomar (unchanged from tag `v2.01`; see `lean/README.md` for verification instructions). The original v2.00 proof release cited in the paper is preserved unchanged in `david44hello/papers_supporting_materials` at tag `cranston-li-su-wang-xu-2026-conjecture-v2.00`.
- `SHA256SUMS` — SHA-256 checksums of all release files on this commit.

## Rights

- **Manuscript (`paper/`):** Copyright (C) Dave Goel 2026. All rights reserved.
- **Lean 4 formalization (`lean/`):** Copyright (C) Dave Goel 2026. Licensed under the Apache License 2.0; see [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE).

<!-- TIMESTAMP_PROOFS_START -->
## Cryptographic Timestamp Proofs

Independent RFC 3161 and OpenTimestamps (Bitcoin blockchain) cryptographic timestamp proofs for each public release:

- **`v3`** — [`timestamps/v3/TIMESTAMP_PROOF.md`](timestamps/v3/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v3/SHA256SUMS.txt`](timestamps/v3/SHA256SUMS.txt) (74 files: PDF, source archive, lean/) | RFC 3161 (DigiCert): `2026-12-20 21:07:29 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #980983** (`2026-12-20 21:32:39 UTC`)
- **`v4`** — [`timestamps/v4/TIMESTAMP_PROOF.md`](timestamps/v4/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v4/SHA256SUMS.txt`](timestamps/v4/SHA256SUMS.txt) (3 files: PDF, TeX source, source archive) | RFC 3161 (DigiCert): `2026-12-23 04:09:39 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #981274** (`2026-12-23 04:28:17 UTC`)

Each proof certifies its own signed `timestamps/<version>/SHA256SUMS.txt` manifest (distinct from any repository root `SHA256SUMS` file), listing the exact files covered by that release timestamp.

*Verify independently:* drag any `.ots` file together with its certified file onto [opentimestamps.org](https://opentimestamps.org), or verify any `.tsr` file with `openssl ts -verify`.
<!-- TIMESTAMP_PROOFS_END -->
