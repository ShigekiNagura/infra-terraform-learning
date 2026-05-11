variable "aws_region" {
  description = "AWS リソースを作成するリージョン"
  type        = string
  default     = "ap-northeast-1"
}

variable "environment" {
  description = "環境名（例: dev, staging, prod）"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "プロジェクト名（リソースの命名に使用）"
  type        = string
  default     = "terraform-learning"
}

variable "vpc_cidr" {
  description = "VPC の CIDR ブロック（IP アドレス範囲）"
  type        = string
  default     = "10.0.0.0/16"
}

variable "my_ip" {
  description = "SSH 接続を許可する自分の IP アドレス（CIDR 形式: x.x.x.x/32）"
  type        = string
}

variable "db_password" {
  description = "RDS の管理者パスワード"
  type        = string
  sensitive   = true
}
