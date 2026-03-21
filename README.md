# Orchestrated Agentic Development (OAD) - Init Tool

`oad-init` は、AIエージェントによる開発を前提としたマルチプラットフォーム対応のプロジェクト初期化ツールです。

## 概要

このリポジトリは、Orchestrated Agentic Development (OAD) の標準的な開発環境を、Linux/macOS（WSL含む）および Windows 環境ですばやく構築するための初期化スクリプトを提供します。

AIエージェントはこのリポジトリの `AGENTS.md` を読み取ることで、自律的にプロジェクトの初期化（クローン、エージェント設定の最適化、Git初期化など）を行うことができます。

## 主な機能

- **マルチプラットフォーム対応**: Linux/macOS 用の `.sh` スクリプトと Windows 用の `.bat` スクリプトを提供。
- **エージェント指向**: 対話的なプロンプトを排除し、外部（AIエージェントや CI/CD）から引数で設定を注入可能。
- **エージェント最適化**: Cline, Continue, Antigravity, Codex などの主要なエージェント設定から、必要なものだけを選択して展開。

## 使い方（AIエージェント向け）

AIエージェントを利用している場合、エージェントに `AGENTS.md` を読み込ませて指示を出すだけで、セットアップが完了します。

詳細な指示内容は [AGENTS.md](AGENTS.md) を参照してください。

## 使い方（人間向け）

手動で初期化を行う場合は、ターミナルで以下のコマンドを実行してください。

### Linux / macOS / WSL

```bash
./init-oad.sh [プロジェクト名] [エージェント番号]
```

### Windows (Command Prompt)

```cmd
init-oad.bat [プロジェクト名] [エージェント番号]
```

**エージェント番号:**

1. Cline
2. Continue.dev
3. Antigravity
4. Codex
5. All (すべて残す)

## ライセンス

[MIT LICENSE](LICENSE)
