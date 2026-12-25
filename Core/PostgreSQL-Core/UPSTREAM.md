# PostgreSQL-Core provenance

- Upstream: [postgres/postgres](https://github.com/postgres/postgres); verified public tag `REL_17_12`, commit `702b3dc86d35bcc08c8e23cffa3c4d9fe9d32c85`, 2026-12-25.
- License: [PostgreSQL, exact upstream COPYRIGHT](https://github.com/postgres/postgres/blob/702b3dc86d35bcc08c8e23cffa3c4d9fe9d32c85/COPYRIGHT). Preserve upstream copyright, licenses and required notices; transitive licensing/SBOM and independent review pending.
- Acquisition: pinned Git submodule reference at `source/`; no copied source or HCC patches. Do not update to a floating branch or recursive submodules without scoped review.
- Artifact: `postgres:17@sha256:2c8b5bd9fc09bfde001dd6a6f7cd19294a20be098d555b64c945a1de8a233a49`; observed engine version `17.12`. This records a separately verified public OCI artifact, not a claim it was built locally from the pinned Git commit.
- Intended HCC reuse: Relational catalog and durable receipt storage. NextData owns domain code, NextSetup deployment and NextOpenSource source/artifact pins.
- Status: authorized catalog/source-reference registration for isolated synthetic pilot; no production release, redistribution of a newly built binary, full dependency or security approval. Before production, verify publisher, SBOM/transitive notices, build provenance, backups, rollback and independent acceptance.
