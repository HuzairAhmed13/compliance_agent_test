# main.tf - Sample file with intentional compliance gaps

provider "aws" {
  region = "us-east-1"
}

# S3 Bucket - missing encryption
resource "aws_s3_bucket" "data" {
  bucket = "my-company-data"
}

resource "aws_s3_bucket_versioning" "data" {
  bucket = aws_s3_bucket.data.id
  versioning_configuration {
    status = "Enabled"
  }
}

# RDS - missing backup retention
resource "aws_db_instance" "main" {
  identifier        = "main-db"
  engine            = "mysql"
  instance_class    = "db.t3.micro"
  username          = "admin"
  password          = "plaintext123"
  backup_retention_period = 0
  storage_encrypted = false
}

# VPC with flow logs missing
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
}

# ALB with HTTP only - no HTTPS redirect
resource "aws_lb_listener" "http" {
  load_balancer_arn = "arn:aws:elasticloadbalancing:us-east-1:123456789"
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type = "forward"
  }
}

# IAM - no password policy defined
# CloudTrail - not configured
# GuardDuty - not configured