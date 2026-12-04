variable "name_prefix" {
  description = "Prefix for resource names, for example p03-dev"
  type        = string
}

variable "vpc_cidr" {
  description = "IP address range for the VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "IP ranges for the public subnets, one per availability zone"
  type        = list(string)
}
