[English](README.md) · [Türkçe](README.tr.md) · [Deutsch](README.de.md) · [العربية](README.ar.md) · [Kurmancî](README.ku.md) · [Español](README.es.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md)

# NextOpenSource

## 概要

HCC の全プロジェクトに向けた、NextLife の独立したアップストリーム・オープンソース適応ワークスペースです。再利用可能なソフトウェア、Core リポジトリ、独自開発を比較し、来歴、ライセンス互換性、保守状況、セキュリティ、適応範囲を記録します。

公開の Core・文書ワークスペースです。稼働サービス、配備済みエージェント、権限、検証済み成果、自動適用を意味しません。

## 役割と作業基準

[NextDeveloper](https://github.com/human-centered-computing/nextdeveloper) の **オープンソース専門担当** は、承認された人、AI、または両者の組み合わせとして作業します。人の説明責任、独立審査、人による承認が必要です。

- アップストリーム URL、固定コミット／タグ、正確なライセンスと通知、保守状況、依存関係の根拠を記録します。
- 既存 Core、アップストリームの代替案、拡張・アダプター、独自開発を比較し、費用と人への便益を評価します。
- アップストリームの履歴、帰属、ライセンスを維持し、Core の変更とローカライズしたデータ、表示、製品固有の価値を区別します。
- パッチ一覧、更新戦略、契約、ライセンスとセキュリティの制約を記録し、独立した検証を NextSecurity に回します。

NextRoadmap は承認済みのプロジェクト分析、NextOpenSource は詳細なアップストリーム評価と来歴記録を担当します。[Core](Core/README.md) は許可されたアップストリームのソースを取り込む共有の場所で、コンポーネントごとにディレクトリを一つ設けます。独立した Core と製品のリポジトリが各適応済みソースを管理するので、競合するコピーを作らずに登録・リンクします。フォーク、リリース、ライセンス付与、統合は自動的に許可されません。

## プロジェクト作業領域と手順

- まず [NextRoadmap](https://github.com/human-centered-computing/nextroadmap) の承認済みプロジェクト分析と関連する HCC ポリシーを読み、[作業記録テンプレート](templates/WORKSPACE.md) を使用します。
- 範囲、役割、人の責任者、正確なソース改訂、根拠、意思決定、限界、計測可能な受入基準と人への便益、独立審査、必要な人の承認を記録します。範囲を限定した変更を審査可能な PR で提出します。
- 秘密、個人データ、機密性のある根拠は通常の Git 履歴に残さず、許可される場合はアクセス管理された根拠をリンクします。自己承認、無断での範囲拡大、根拠のないテスト結果の主張は行いません。

## Core ライブラリ

許可された取り込み後、[Core](Core/README.md) に再利用可能な第三者のオープンソースと来歴記録を保管します。アップストリームを HCC の適応、ローカルデータ、製品の表示から区別します。最初に登録した [NextID-Core](Core/NextID-Core/README.md) は Keycloak の元ソースの厳密な固定スナップショットです。

## プロジェクト

- [NextData](NextData/README.md) — PostgreSQL、ClickHouse、Apache Parquet。

## 共通ポリシー

[エンジニアリング基準](https://github.com/human-centered-computing/.github/blob/main/ENGINEERING-STANDARDS.md) · [AI ガバナンス](https://github.com/human-centered-computing/.github/blob/main/AI-GOVERNANCE.md) · [セキュリティ](https://github.com/human-centered-computing/.github/blob/main/SECURITY.md)

英語版を正本とします。今後の公開・ライセンス付与には審査が必要です。公開やライセンス付与を意味するものではありません。
