# Core — shared open-source foundation

[English](README.md) · [Türkçe](README.tr.md) · [Deutsch](README.de.md) · [العربية](README.ar.md) · [NextOpenSource](../README.md)

This directory is the shared catalog and source location for reusable open-source components acquired from third-party upstream projects for HCC. Each authorized component has its own stable directory under `Core/<ComponentID>/`.

```text
Core/
  README.md
  README.tr.md
  <ComponentID>/                 # one directory per upstream component
    README.md                    # origin, purpose, pinned version, use
    README.tr.md                 # equivalent Turkish documentation
    UPSTREAM.md                  # provenance and review record
    source/                      # authorized upstream source snapshot or Git submodule
    patches/                     # explicitly recorded HCC changes, if required
```

## Import and maintenance rules

- Before importing, record the upstream repository URL, exact commit/tag, license and required notices, maintenance status, dependencies, security review, intended HCC use and human approval. Use [the upstream record template](../templates/UPSTREAM.md).
- Preserve original license/notice files, attribution and upstream provenance with source. Prefer a verified, pinned upstream revision; use a separately maintained Core repository or a submodule reference where appropriate instead of duplicating an existing Core repository. Keep original source and HCC-specific changes traceable.
- Do not mix product-specific localized data, confidential information, presentation assets or proprietary source into the upstream baseline. Keep product adaptations in the relevant independent product repository; keep unavoidable Core patches separately documented and reviewed.
- Validate updates, license compatibility and security through the applicable review process; link test evidence from NextSecurity. Do not import code whose licensing or provenance is unresolved, and do not assume a license merely because a repository is private.
- Project-specific evaluation and integration plans belong in the relevant project directory in NextOpenSource and NextRoadmap; reuse this common component library rather than copying it into each project.

## Registered components

| Component | Upstream | Pinned revision | License | State |
|---|---|---|---|---|
| [NextID-Core](NextID-Core/README.md) | [Keycloak](https://github.com/keycloak/keycloak) | [`26.8.2`](https://github.com/keycloak/keycloak/commit/e514445f9dcdabc5bdcf67cab56c1e49655de067) | Apache-2.0 | Full unmodified source snapshot; security/build verification pending |
| [NextLedger-Core](NextLedger-Core/README.md) | [CometBFT](https://github.com/cometbft/cometbft) | [`v0.40.0`](https://github.com/cometbft/cometbft/commit/0880b4d378f347ab16e54ec677ff50d803f37d62) | Apache-2.0 | Pinned source submodule; security/build review pending |

Add further components after relevant review and authorization.

## NextCode-Core — Forgejo

[NextCode-Core](NextCode-Core/README.md) · `v17.0.2` · GPL-3.0-or-later.

## NextStorage-Core — SeaweedFS

[NextStorage-Core](NextStorage-Core/README.md) · [4.56 pilot candidate](https://github.com/seaweedfs/seaweedfs/releases/tag/4.56) · Apache-2.0. Provenance recorded; source import and production acceptance pending.

## NextData shared foundations

- [PostgreSQL-Core](PostgreSQL-Core/README.md) — 17.12, PostgreSQL License.
- [ClickHouse-Core](ClickHouse-Core/README.md) — 26.8.75.5 LTS, Apache-2.0.
- [Apache Parquet](Apache-Parquet-Format/README.md) — format reference / Apache-2.0.
