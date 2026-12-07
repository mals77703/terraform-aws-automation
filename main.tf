# Who am I? Used to make the S3 bucket name unique
data "aws_caller_identity" "current" {}

# Latest Amazon Linux 2023 image, looked up from AWS's public pointer
data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

locals {
  name_prefix = "${var.project}-${var.environment}"

  # Use the AMI you pass in; if none, use the latest Amazon Linux 2023
  ami_id = coalesce(var.ami_id, data.aws_ssm_parameter.al2023.value)
}

# --- Networking: VPC, subnets, internet gateway, routes ---
module "networking" {
  source = "./modules/networking"

  name_prefix         = local.name_prefix
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
}

# --- Compute: security group, IAM, EC2, Elastic IP ---
module "compute" {
  source = "./modules/compute"

  name_prefix   = local.name_prefix
  environment   = var.environment
  vpc_id        = module.networking.vpc_id
  subnet_id     = module.networking.public_subnet_ids[0]
  instance_type = var.instance_type
  ami_id        = local.ami_id
  bucket_arn    = aws_s3_bucket.assets.arn
}