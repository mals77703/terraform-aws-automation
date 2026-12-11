output "vpc_id" {
  description = "ID of the VPC"
  value       = module.networking.vpc_id
}

output "instance_id" {
  description = "ID of the EC2 instance"
  value       = module.compute.instance_id
}

output "elastic_ip" {
  description = "Elastic IP address of the web server"
  value       = module.compute.public_ip
}

output "application_url" {
  description = "URL of the web application"
  value       = "http://${module.compute.public_ip}"
}

output "s3_bucket_name" {
  description = "Name of the project S3 bucket"
  value       = aws_s3_bucket.assets.bucket
}
output "broken_test" {
  value = var.does_not_exist
}
