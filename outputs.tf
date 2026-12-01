cat outputs.tf 
output "instance_id" {
  description = "Created EC2 instance ID"
  value       = aws_instance.demo.id
}

output "public_ip" {
  description = "EC2 public IP address"
  value       = aws_instance.demo.public_ip
}

output "instance_type" {
  description = "Selected EC2 instance type"
  value       = aws_instance.demo.instance_type
}

output "ami_id" {
  description = "Selected AMI ID"
  value       = aws_instance.demo.ami
}
