---
name: scaffold
description: 新しい AWS リソースの Terraform ファイル雛形を生成する
user_invocable: true
arguments:
  - name: resource
    description: 作成したい AWS リソースの種類（例: s3, ec2, vpc, rds, lambda）
    required: true
---

# Terraform リソース雛形生成スキル

指定された AWS リソースに対して、ベストプラクティスに沿った `.tf` ファイルの雛形を生成する。

## 手順

1. `resource` 引数で指定されたリソースの種類を確認する
2. プロジェクトの CLAUDE.md のコード規約に従い、以下のファイルを生成する

## 生成するファイル

### main.tf
- リソース定義本体
- 必須の引数をすべて含める
- セキュリティのベストプラクティスに沿った初期設定を適用する
- 共通タグ（Name, Environment）を付与する

### variables.tf
- リソースに必要な変数を定義する
- すべての variable に `description` と `type` を記述する
- 適切なデフォルト値を設定する
- 機密情報には `sensitive = true` を付与する

### outputs.tf
- よく参照される属性（ID、ARN 等）を出力として定義する
- すべての output に `description` を記述する

### providers.tf（未作成の場合のみ）
- AWS プロバイダーの設定
- `required_providers` と `required_version` を含める

## 生成後の対応

- 生成したコードの各ブロックについて簡潔に説明する
- `terraform init` と `terraform validate` の実行を案内する
- そのリソース固有の注意点（料金、セキュリティ等）があれば補足する
