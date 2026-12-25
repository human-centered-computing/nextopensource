# ClickHouse-Core provenance

- Upstream: [ClickHouse/ClickHouse](https://github.com/ClickHouse/ClickHouse); verified public tag `v26.8.75.5-lts`, commit `8a35a39cd3d10ff911d36d1c6d17fad258ef011e`, 2026-12-25.
- License: [Apache-2.0, exact upstream LICENSE](https://github.com/ClickHouse/ClickHouse/blob/8a35a39cd3d10ff911d36d1c6d17fad258ef011e/LICENSE). Preserve upstream copyright, licenses and required notices; transitive licensing/SBOM and independent review pending.
- Acquisition: pinned Git submodule reference at `source/`; no copied source or HCC patches. Do not update to a floating branch or recursive submodules without scoped review.
- Artifact: `clickhouse/clickhouse-server:26.8.75.5@sha256:2f548b4632e55e93297649ce2f2a0ce3074b75cace2a8e160dc44d42674634e2`; observed engine version `26.8.75.5`. This records a separately verified public OCI artifact, not a claim it was built locally from the pinned Git commit.
- Intended HCC reuse: Column-oriented analytical/time-series storage; built-in Parquet codec. NextData owns domain code, NextSetup deployment and NextOpenSource source/artifact pins.
- Status: authorized catalog/source-reference registration for isolated synthetic pilot; no production release, redistribution of a newly built binary, full dependency or security approval. Before production, verify publisher, SBOM/transitive notices, build provenance, backups, rollback and independent acceptance.
