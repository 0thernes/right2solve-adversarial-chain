# Operations, Backups & Offsite Mirroring (`docs/operations.md`)

## Local & Offsite Mirror Topology
- **Canonical Working Tree:** `Z:\[Vibe Coded (AI)]\ANTIGRAVITY\FUCK LTS WE RIDE OR DIE BRO\right2solve-adversarial-chain` (dedicated ReFS Dev Drive `Z:\`).
- **Master Research Archive Registration:** Register the frozen PDF, `CHECKSUMS.sha256`, and commit SHA in `Z:\[Vibe Coded (AI)]\ANTIGRAVITY\0thernes-research-archive` (`https://github.com/0thernes/0thernes-research-archive`).
- **Offsite Cold-Storage Mirror & Git Bundle:**
  Create a self-contained verifiable git bundle for multi-jurisdiction cold archival (external SSD, Zenodo CERN deposit, Software Heritage SWHID snapshot):
  ```bash
  git bundle create right2solve-adversarial-chain-v1.0.0.bundle --all
  git bundle verify right2solve-adversarial-chain-v1.0.0.bundle
  ```
- **Dataset & Artifact Integrity:** Every raw snapshot under `data/` is hash-pinned in `data/MANIFEST.sha256`, and every release artifact is hash-pinned in `CHECKSUMS.sha256` == `MANIFEST.sha256` with an RFC 3161 TSA receipt (`MANIFEST.sha256.tsr`) when online.
- **No Database Migrations:** All datasets are immutable append-only JSON/SHA-256 snapshots; schema evolution uses dated filenames (`lts_snapshot_YYYY_MM_DD.json`).
