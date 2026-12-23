output "vpc_id" {
  description = "ID of the VPC."
  value       = aws_vpc.main.id
}

output "subnet_ids" {
  description = "IDs of the two public subnets, in subnet order."
  value       = aws_subnet.public[*].id
}

output "security_group_id" {
  description = "ID of the EC2 instance security group."
  value       = aws_security_group.instance.id
}

output "ec2_instance_id" {
  description = "ID of the EC2 instance."
  value       = aws_instance.main.id
}

output "ec2_public_ip" {
  description = "Public IPv4 address of the EC2 instance."
  value       = aws_instance.main.public_ip
}

output "amazon_linux_ami_id" {
  description = "ID of the latest matching Amazon Linux 2023 AMI selected for the instance."
  value       = data.aws_ami.amazon_linux_2023.id
}
