# Upgrading & Deprecation Policy

- Semantic Versioning (`VERSION`) governs `right2solve-adversarial-chain`.
- Theorem names exported in `lean/PalomarSolution.lean` and canonical digest schemas emitted by `oracles/` are frozen within major version `1.x`.
- Any breaking rename of a headline theorem or oracle JSON field increments the major version and documents exact migration steps here and in `CHANGELOG.md`.
