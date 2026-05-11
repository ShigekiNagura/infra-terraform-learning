output "bucket_id" {
  description = "S3 バケットの名前（ID）"
  value       = aws_s3_bucket.main.id
}

output "bucket_arn" {
  description = "S3 バケットの ARN"
  value       = aws_s3_bucket.main.arn
}

output "bucket_region" {
  description = "S3 バケットのリージョン"
  value       = aws_s3_bucket.main.region
}

# --------------------------------------------------
# VPC
# --------------------------------------------------
output "vpc_id" {
  description = "VPC の ID"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "VPC の CIDR ブロック"
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_ids" {
  description = "パブリックサブネットの ID リスト"
  value       = [aws_subnet.public_1a.id, aws_subnet.public_1c.id]
}

output "private_subnet_ids" {
  description = "プライベートサブネットの ID リスト"
  value       = [aws_subnet.private_1a.id, aws_subnet.private_1c.id]
}

# --------------------------------------------------
# EC2
# --------------------------------------------------
output "ec2_public_ip" {
  description = "EC2 インスタンスのパブリック IP アドレス"
  value       = aws_instance.web.public_ip
}

output "ec2_instance_id" {
  description = "EC2 インスタンスの ID"
  value       = aws_instance.web.id
}

output "ssh_command" {
  description = "EC2 に SSH 接続するコマンド"
  value       = "ssh -i ~/.ssh/terraform-learning ec2-user@${aws_instance.web.public_ip}"
}

# --------------------------------------------------
# RDS
# --------------------------------------------------
output "rds_endpoint" {
  description = "RDS のエンドポイント（接続先アドレス）"
  value       = aws_db_instance.main.endpoint
}

output "rds_db_name" {
  description = "RDS のデータベース名"
  value       = aws_db_instance.main.db_name
}

# --------------------------------------------------
# ALB
# --------------------------------------------------
output "alb_dns_name" {
  description = "ALB の DNS 名（ブラウザでアクセスする URL）"
  value       = "http://${aws_lb.main.dns_name}"
}
