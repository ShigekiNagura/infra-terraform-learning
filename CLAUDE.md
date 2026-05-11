# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## プロジェクト概要

Terraform を利用して、ステップバイステップで AWS リソースを作成することを学習するためのプロジェクト。

スキルは .claude/skills/{スキル名}/SKILL.md に記載すること
サブエージェントは .claude/agents/{エージェント名}.md に記載すること

## ユーザーの前提知識

- Terraform、AWS ともに初学者
- ローカル環境のセットアップも未完了の状態から開始

## 学習の進め方

- ハンズオン形式で、ローカル環境構築から一つずつ進める
- AWS リソースは一度に一つずつ追加する
- よく利用されるリソースかつ簡単なものから順に取り組む
- 各ステップで AskUserQuestion を使い選択形式で進行する
- Terraform の記述については毎回丁寧にわかりやすく説明する
- 不明点があればユーザーに質問する

## よく使うコマンド

```bash
terraform init       # 初期化（プロバイダーのダウンロード等）
terraform fmt        # フォーマット
terraform validate   # 構文チェック
terraform plan       # 実行計画の確認
terraform apply      # リソースの作成・変更を適用
terraform destroy    # リソースの削除
```

## コード規約

### ファイル構成

- `main.tf` -- メインのリソース定義
- `variables.tf` -- 入力変数の定義
- `outputs.tf` -- 出力値の定義
- `providers.tf` -- プロバイダーとバージョン制約の設定
- `terraform.tfvars` -- 変数の値（git 管理対象外にする場合あり）
- `locals.tf` -- ローカル値の定義（必要に応じて）
- `data.tf` -- データソースの定義（必要に応じて）

### 命名規則

- リソース名・変数名・出力名はすべてスネークケース（`my_resource_name`）を使用する
- リソース名にプロバイダー名を繰り返さない（`aws_instance.aws_web` ではなく `aws_instance.web`）
- boolean 変数には `is_`、`has_`、`enable_` のプレフィックスを使う
- リソースが単一の場合は `this` または `main` を名前にする

### 変数とハードコード防止

- AWS プロバイダーの `region` はハードコードせず変数化する
- 繰り返し使う値は `locals` ブロックにまとめる
- すべての `variable` に `description` と `type` を必ず記述する
- デフォルト値が適切な場合は `default` を設定する
- 機密情報を含む変数には `sensitive = true` を付与する

### バージョン管理

- `required_providers` でプロバイダーのバージョン制約を明示する（例: `~> 5.0`）
- `required_version` で Terraform 本体のバージョン制約を明示する
- `.terraform.lock.hcl` は git にコミットしてプロバイダーバージョンを固定する
- `.terraform/` ディレクトリは `.gitignore` に追加する

### フォーマットとスタイル

- `terraform fmt` のフォーマットに従う
- `terraform validate` をコード変更後に必ず実行する
- リソースブロック内の引数は論理的にグルーピングし、グループ間に空行を入れる
- `tags` は全リソースに共通タグ（`Name`、`Environment` 等）を付与する

### セキュリティ

- セキュリティグループのインバウンドルールで `0.0.0.0/0` の使用は最小限にする
- IAM ポリシーは最小権限の原則に従い、`"Action": "*"` や `"Resource": "*"` を避ける
- S3 バケットはパブリックアクセスをデフォルトでブロックする
- RDS 等のパスワードは Terraform コードに直書きせず、変数または AWS Secrets Manager を使う

### ステート管理

- 学習初期はローカルステート（`terraform.tfstate`）で進める
- `terraform.tfstate` と `terraform.tfstate.backup` は `.gitignore` に追加する
- 本格運用時は S3 + DynamoDB による remote backend への移行を検討する

