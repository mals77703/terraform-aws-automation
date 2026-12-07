variable "name_prefix" {
  description = "Prefix for resource names, for example p03-dev"
  type        = string
}

variable "environment" {
  description = "Environment name, shown on the landing page"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC for the security group"
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet the instance launches in"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the instance"
  type        = string
}

variable "bucket_arn" {
  description = "ARN of the S3 bucket the instance is allowed to use"
  type        = string
}
