# Cryptographic Timestamp Proof — paper_cranston-li-su-wang-xu-2026-conjecture (v4)

This document certifies the exact cryptographic SHA-256 fingerprint(s) of the artifact(s) listed below
at the stated UTC time(s), using zero-trust, independently verifiable third-party timestamping protocols.
Only 32-byte SHA-256 hashes left the author's workstation to obtain these proofs.

## Timestamp Status at a Glance
- **Certified Artifact / Version:** `paper_cranston-li-su-wang-xu-2026-conjecture (v4)`
- **Proof Package Generated:** `2026-12-23 04:09:45 UTC`
- **Manifest (`SHA256SUMS.txt`) SHA-256:** `1a37f891093a4a71651d19ebe9fc316e71301f0fdc19b7b71a2a8e7271f106a4`
- **RFC 3161 Trusted Timestamp (Instant UTC):** **VERIFIED — 2026-12-23 04:09:39 UTC** (signed by DigiCert, serial `0x35F27718E6834AE619ECD4A54E5F43EF`; verified locally with OpenSSL against system CA root bundle)
- **OpenTimestamps (Bitcoin Blockchain):** **Pending Bitcoin confirmation — submitted 2026-12-23 04:09 UTC** (4 public Bitcoin calendar(s) committed; Bitcoin block inclusion typically completes in 1–2 hours; not yet Bitcoin-confirmed)

## Certified Files & Exact SHA-256 Fingerprints
| File | Size (bytes) | SHA-256 |
|---|---:|---|
| `Goel_Cranston_Li_Su_Wang_Xu_2026_conjecture_is_true_v4_frozen.pdf` | 636,707 | `700cb3bf8c14b9f362a805ca6334b0efdcd97db017a62ff284d6277c6d1ba7c5` |
| `Goel_Cranston_Li_Su_Wang_Xu_2026_conjecture_is_true_v4.tex` | 65,707 | `450b2245a08a0cade876b34ada54d591a970a9b771dcb2811b0c1bfff999c1aa` |
| `Goel_Cranston_Li_Su_Wang_Xu_2026_conjecture_is_true_v4_source.zip` | 20,217 | `9df569f4a1f63d4311d1409f67c650795824a1a1fde3ce6b3f9dd35bc610c779` |

## Cryptographic Proof Files in This Folder
- **RFC 3161 (`.tsr`):** `SHA256SUMS.txt.tsr` certifies `SHA256SUMS.txt` (SHA-256 `1a37f891093a4a71651d19ebe9fc316e71301f0fdc19b7b71a2a8e7271f106a4`) at **`2026-12-23 04:09:39 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **RFC 3161 (`.tsr`):** `Goel_Cranston_Li_Su_Wang_Xu_2026_conjecture_is_true_v4_frozen.pdf.tsr` certifies `Goel_Cranston_Li_Su_Wang_Xu_2026_conjecture_is_true_v4_frozen.pdf` (SHA-256 `700cb3bf8c14b9f362a805ca6334b0efdcd97db017a62ff284d6277c6d1ba7c5`) at **`2026-12-23 04:09:39 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **OpenTimestamps (`.ots`):** `SHA256SUMS.txt.ots` certifies `SHA256SUMS.txt` (SHA-256 `1a37f891093a4a71651d19ebe9fc316e71301f0fdc19b7b71a2a8e7271f106a4`) — **Pending Bitcoin confirmation — submitted 2026-12-23 04:09 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).
- **OpenTimestamps (`.ots`):** `Goel_Cranston_Li_Su_Wang_Xu_2026_conjecture_is_true_v4_frozen.pdf.ots` certifies `Goel_Cranston_Li_Su_Wang_Xu_2026_conjecture_is_true_v4_frozen.pdf` (SHA-256 `700cb3bf8c14b9f362a805ca6334b0efdcd97db017a62ff284d6277c6d1ba7c5`) — **Pending Bitcoin confirmation — submitted 2026-12-23 04:09 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).

## Public Links & Third-Party Web Archives
- **Zenodo:** https://doi.org/10.5281/zenodo.25551187
- **GitHub:** https://github.com/david44hello/paper_cranston-li-su-wang-xu-2026-conjecture/tree/v4
- **Wayback Machine** (`https://doi.org/10.5281/zenodo.25551187`): `unavailable` (Best-effort ping did not complete within 6s (TimeoutError: The read operation timed out))
- **Wayback Machine** (`https://github.com/david44hello/paper_cranston-li-su-wang-xu-2026-conjecture/tree/v4`): `unavailable` (Best-effort ping did not complete within 6s (TimeoutError: The read operation timed out))
- **Software Heritage** (`https://github.com/david44hello/paper_cranston-li-su-wang-xu-2026-conjecture`): `accepted` -> https://archive.softwareheritage.org/browse/origin/directory/?origin_url=https%3A%2F%2Fgithub.com%2Fdavid44hello%2Fpaper_cranston-li-su-wang-xu-2026-conjecture (Save request status: accepted)

## How Anyone Can Independently Verify This Proof

1. **Check that the artifact files match the signed manifest:**
   ```bash
   sha256sum -c SHA256SUMS.txt
   ```
2. **Verify the OpenTimestamps Bitcoin proof (no installation required):**
   - Drag and drop `SHA256SUMS.txt` and `SHA256SUMS.txt.ots` onto **https://opentimestamps.org**
   - Or drag and drop `Goel_Cranston_Li_Su_Wang_Xu_2026_conjecture_is_true_v4_frozen.pdf` and `Goel_Cranston_Li_Su_Wang_Xu_2026_conjecture_is_true_v4_frozen.pdf.ots` directly onto **https://opentimestamps.org**
   - Or from the command line (`opentimestamps-client`):
     ```bash
     ots verify SHA256SUMS.txt.ots
     ```
3. **Verify the instant RFC 3161 UTC timestamp with standard OpenSSL:**
   ```bash
   openssl ts -verify -in SHA256SUMS.txt.tsr -data SHA256SUMS.txt -CAfile /etc/ssl/certs/ca-certificates.crt
   openssl ts -reply -in SHA256SUMS.txt.tsr -text
   ```
