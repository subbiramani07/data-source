cat variables.tf 
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "ami_id" {
  description = "Ubuntu EC2 AMI ID"
  type        = string
  default     = "ami-0fc046003f946a104"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "instance_name" {
  description = "EC2 instance name"
  type        = string
  default     = "Terraform-Input-Variables"
}
output "existing_ec2_instance_ids" {
  description = "All running EC2 instance IDs"
  value       = data.aws_instances.existing_ec2.ids
}

output "existing_ec2_count" {
  description = "Total running EC2 instances"
  value       = length(data.aws_instances.existing_ec2.ids)
}
