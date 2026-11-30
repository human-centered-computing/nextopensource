# NextLedger-Core

[English](README.md) · [Türkçe](README.tr.md) · [Deutsch](README.de.md) · [العربية](README.ar.md) · [Core](../README.md)

Shared open-source consensus, peer-to-peer networking and validator-signature foundation for [NextLedger](https://github.com/human-centered-computing/nextledger). CometBFT is registered as an upstream candidate for a four-validator synthetic pilot. The product's application APIs, evidence schema, institutional settings and security policy stay separate.

- Upstream: https://github.com/cometbft/cometbft
- Release: [v0.40.0](https://github.com/cometbft/cometbft/releases/tag/v0.40.0) (2026-07-27)
- Commit: [`0880b4d378f347ab16e54ec677ff50d803f37d62`](https://github.com/cometbft/cometbft/commit/0880b4d378f347ab16e54ec677ff50d803f37d62)
- License: Apache-2.0; [LICENSE](https://github.com/cometbft/cometbft/blob/0880b4d378f347ab16e54ec677ff50d803f37d62/LICENSE), [NOTICE](https://github.com/cometbft/cometbft/blob/0880b4d378f347ab16e54ec677ff50d803f37d62/NOTICE).
- Source: `source/` (pinned Git submodule).

Fetch the unchanged upstream source with `git submodule update --init -- Core/NextLedger-Core/source` from the repository root. Confirm the checked-out commit matches the above. The complete source and its original licensing notices remain in upstream Git history.

The proposed equal-weight four-node network commits with more than two-thirds voting power (three out of four). Independent administration is essential; no real institution participation or deployment is implied. Build, dependency, security and fault-injection validation remain pending; review version and compatibility before production. See [UPSTREAM.md](UPSTREAM.md).
