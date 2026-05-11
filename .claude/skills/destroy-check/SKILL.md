---
name: destroy-check
description: terraform destroy 前に削除対象を一覧表示し安全確認を行う
user_invocable: true
arguments: []
---

# Terraform Destroy 事前確認スキル

`terraform destroy` を実行する前に、削除対象のリソースを確認し安全性をチェックする。

## 手順

1. `terraform state list` で現在管理されているリソースを一覧取得する
2. `terraform plan -destroy` で削除計画を確認する
3. 以下の構成で確認結果を出力する
4. AskUserQuestion でユーザーに最終確認を行う

## 出力の構成

### 削除対象リソース一覧
各リソースについて以下を表示する:
- リソースの種類と名前
- そのリソースが何をしているかの簡単な説明
- 削除による影響

### 依存関係の確認
- 他のリソースから参照されているリソースがあれば警告する
- 削除順序に注意が必要な場合は説明する

### 注意事項
以下に該当する場合は警告を出す:
- データを保持するリソース（S3 バケット、RDS、EBS 等）が含まれる場合
- 削除後に再作成が困難なリソース（Elastic IP 等）が含まれる場合
- 他のサービスから利用されている可能性があるリソースの場合

### 最終確認
- AskUserQuestion を使って「本当に削除しますか?」の確認を行う
- 全削除と個別削除の選択肢を提示する
- 削除を進める場合は `terraform destroy` を実行する（-auto-approve は使わない）
