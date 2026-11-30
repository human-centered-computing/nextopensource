# NextLedger-Core

[English](README.md) · [Türkçe](README.tr.md) · [Deutsch](README.de.md) · [العربية](README.ar.md) · [Core](../README.tr.md)

[NextLedger](https://github.com/human-centered-computing/nextledger) için ortak açık kaynak uzlaşma, eşler arası iletişim ve doğrulayıcı imzası çekirdeği. CometBFT dört doğrulayıcılı sentetik pilot için üst kaynak adayıdır. Uygulama API'leri, kanıt şeması, kurum ayarları ve güvenlik politikaları ayrı kalır.

- Upstream: https://github.com/cometbft/cometbft
- Release: [v0.40.0](https://github.com/cometbft/cometbft/releases/tag/v0.40.0) (2026-07-27)
- Commit: [`0880b4d378f347ab16e54ec677ff50d803f37d62`](https://github.com/cometbft/cometbft/commit/0880b4d378f347ab16e54ec677ff50d803f37d62)
- License: Apache-2.0; [LICENSE](https://github.com/cometbft/cometbft/blob/0880b4d378f347ab16e54ec677ff50d803f37d62/LICENSE), [NOTICE](https://github.com/cometbft/cometbft/blob/0880b4d378f347ab16e54ec677ff50d803f37d62/NOTICE).
- Source: `source/` (pinned Git submodule).

Depo kökünden `git submodule update --init -- Core/NextLedger-Core/source` ile değiştirilmemiş kaynak kodunu alıp commit değerini doğrula.

Eşit oy ağırlıklı dört düğümde üç onay gerekir. Bağımsız yönetim esastır; gerçek kurum katılımı veya kurulum doğrulanmış değildir. Derleme, bağımlılık, güvenlik ve hata toleransı testleri bekliyor. [Kaynak kaydı](UPSTREAM.md).
