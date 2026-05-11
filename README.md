# infra-terraform-learning

Terraform を使って AWS インフラをステップバイステップで構築する学習プロジェクト。

## 構成図

![インフラ構成図](infra-diagram.png)

## 作成するリソース

| リソース | 説明 |
|---|---|
| VPC | 10.0.0.0/16 のネットワーク |
| パブリックサブネット x2 | AZ-a (10.0.1.0/24), AZ-c (10.0.2.0/24) |
| プライベートサブネット x2 | AZ-a (10.0.10.0/24), AZ-c (10.0.20.0/24) |
| インターネットゲートウェイ | VPC をインターネットに接続 |
| ALB | 2つの AZ にまたがるロードバランサー |
| EC2 (t2.micro) | Apache Web サーバー |
| RDS MySQL (db.t3.micro) | プライベートサブネットに配置したデータベース |
| S3 | パブリックアクセスブロック付きバケット |
| IAM ロール | EC2 から S3 への読み取り権限 |
| CloudWatch アラーム | EC2 の CPU 使用率監視 (80% 超過) |
| セキュリティグループ | ALB用、Web用、DB用の3つ |

## ファイル構成

```
.
├── main.tf           # リソース定義
├── variables.tf      # 入力変数
├── outputs.tf        # 出力値
├── providers.tf      # プロバイダー設定
├── terraform.tfvars  # 変数の値（git管理外）
└── .gitignore
```

## 使い方

### 前提条件

- Terraform >= 1.0
- AWS CLI（認証済み）
- SSH キーペア (`~/.ssh/terraform-learning`, `~/.ssh/terraform-learning.pub`)

### セットアップ

```bash
# terraform.tfvars を作成して自分の値を設定
cat <<EOF > terraform.tfvars
my_ip       = "x.x.x.x/32"    # 自分の IP アドレス
db_password = "your-password"   # RDS パスワード
EOF

# 初期化
terraform init

# 実行計画を確認
terraform plan

# リソースを作成
terraform apply

# リソースを削除（料金停止）
terraform destroy
```

## 注意事項

- 学習用のため、最小構成のインスタンスタイプを使用しています
- 使わないときは `terraform destroy` で削除して料金を抑えてください
- `terraform.tfvars` には機密情報が含まれるため、git 管理外にしています
