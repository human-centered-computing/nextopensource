# NextLedger-Core

[English](README.md) · [Türkçe](README.tr.md) · [Deutsch](README.de.md) · [العربية](README.ar.md) · [Core](../README.de.md)

> KI-unterstützter Entwurf; menschliche Sprachprüfung ausstehend.

Gemeinsame Open-Source-Grundlage für Konsens, Peer-to-Peer-Kommunikation und Validator-Signaturen von [NextLedger](https://github.com/human-centered-computing/nextledger). CometBFT ist ein Kandidat für einen synthetischen Pilot mit vier Validatoren. Produkt-APIs, Evidenzschema, institutionelle Einstellungen und Sicherheitsrichtlinien bleiben getrennt.

- Upstream: https://github.com/cometbft/cometbft
- Release: [v0.40.0](https://github.com/cometbft/cometbft/releases/tag/v0.40.0) (2026-07-27)
- Commit: [`0880b4d378f347ab16e54ec677ff50d803f37d62`](https://github.com/cometbft/cometbft/commit/0880b4d378f347ab16e54ec677ff50d803f37d62)
- License: Apache-2.0; [LICENSE](https://github.com/cometbft/cometbft/blob/0880b4d378f347ab16e54ec677ff50d803f37d62/LICENSE), [NOTICE](https://github.com/cometbft/cometbft/blob/0880b4d378f347ab16e54ec677ff50d803f37d62/NOTICE).
- Source: `source/` (pinned Git submodule).

Quellcode mit `git submodule update --init -- Core/NextLedger-Core/source` abrufen und Commit prüfen. Bei vier gleich gewichteten Validatoren sind drei Stimmen erforderlich. Keine institutionelle Teilnahme oder Bereitstellung nachgewiesen; Build-, Sicherheits- und Fehlertoleranztests stehen aus. [Herkunft](UPSTREAM.md).
