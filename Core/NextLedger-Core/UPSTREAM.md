# NextLedger-Core — upstream source record

- Source: https://github.com/cometbft/cometbft
- Release: v0.40.0, GitHub latest non-draft, non-prerelease endpoint checked on 2026-11-30; published 2026-07-27.
- Exact commit: 0880b4d378f347ab16e54ec677ff50d803f37d62; source tree: 083ecc3cf413b6333ffe47c2b0ce1d91ce84a259. Verified by a clean detached clone of the release tag.
- License: Apache-2.0. Upstream LICENSE, NOTICE and per-file attribution are retained through the unchanged pinned source tree. No HCC source license is granted by this import.
- Maintenance: upstream has published this release; monitor its security policy, changelog and future supported releases. Exact supported lifecycle and security status require review.
- Dependencies: Go 1.25.0 is declared in go.mod; exact dependencies and integrity hashes are provided by upstream go.mod/go.sum. No dependency audit or build has been completed.
- Intended reuse: NextLedger candidate consensus, P2P transport, replicated blocks and validator signatures. Reuse avoids writing new consensus and cryptography; independent verification strengthens record-integrity evidence, not the truth of real-world events.
- Import: Git submodule at Core/NextLedger-Core/source, fixed to the above commit. No source patches, release workflow, keys or institutional configuration added.
- Authorization: human maintainer requested the Core import in the NextOpenSource workspace. Independent PR review, NextSecurity assessment, test evidence and approval remain required before integration, release or operation.
- Validation plan: retrieve and verify pinned tree, audit license/dependencies, build reproducibly, test deterministic application behavior, repeated submissions, replay, signature and permission rules, four equal-weight independent validator consensus, unavailability of one validator, recovery and rejection of unauthorized transactions. No production or institutional participation claim.
